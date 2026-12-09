package git.artdeell.mojo.ext.browser;

import android.app.Activity;
import android.app.Dialog;
import android.graphics.drawable.ColorDrawable;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.view.GravityCompat;
import com.kdt.mcgui.MineButton;

/* loaded from: classes3.dex */
final class PxDialog {
    private PxDialog() {
    }

    static final class Progress {
        private final View barFill;
        private final View barRest;
        private final Dialog dialog;
        private boolean indeterminate = true;
        private final TextView msgTv;
        private final TextView titleTv;

        Progress(Dialog dialog, TextView textView, TextView textView2, View view, View view2) {
            this.dialog = dialog;
            this.titleTv = textView;
            this.msgTv = textView2;
            this.barFill = view;
            this.barRest = view2;
        }

        void setTitle(String str) {
            this.titleTv.setText(str);
        }

        void setMessage(String str) {
            this.msgTv.setText(str);
        }

        void setIndeterminate(boolean z) {
            this.indeterminate = z;
            if (z) {
                setWeights(0.35f, 0.65f);
            }
        }

        void setPercent(int i) {
            if (this.indeterminate) {
                this.indeterminate = false;
            }
            setWeights(Math.max(0, Math.min(100, i)), 100 - r0);
        }

        private void setWeights(float f, float f2) {
            ((LinearLayout.LayoutParams) this.barFill.getLayoutParams()).weight = f;
            ((LinearLayout.LayoutParams) this.barRest.getLayoutParams()).weight = f2;
            this.barFill.requestLayout();
            this.barRest.requestLayout();
        }

        /* JADX WARN: Type inference failed for: r0v0, types: [android.app.Dialog, com.github.caciocavallosilano.cacio.action.GetPropertyAction$1] */
        /* JADX WARN: Type inference failed for: r0v1, types: [boolean, java.util.Properties] */
        boolean isShowing() {
            return this.dialog.run();
        }

        void dismiss() {
            this.dialog.dismiss();
        }
    }

    private static boolean dead(Activity activity) {
        return activity.isFinishing() || activity.isDestroyed();
    }

    private static int dialogBg(Activity activity) {
        return Ui.color(activity, "background_material_dark", -13619152);
    }

    static Dialog base(Activity activity, LinearLayout linearLayout) {
        Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(1);
        dialog.setContentView(linearLayout);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
        }
        return dialog;
    }

    static void sizeWindow(Activity activity, Dialog dialog) {
        sizeWindow(activity, dialog, false);
    }

    static void sizeWindow(Activity activity, Dialog dialog, boolean z) {
        Window window = dialog.getWindow();
        if (window != null) {
            DisplayMetrics displayMetrics = activity.getResources().getDisplayMetrics();
            if (z) {
                window.setLayout((int) (displayMetrics.widthPixels * 0.94f), (int) (displayMetrics.heightPixels * 0.88f));
            } else {
                window.setLayout(Math.min((int) (displayMetrics.widthPixels * 0.92f), Ui.dp(activity, 460.0f)), -2);
            }
        }
    }

    private static LinearLayout box(Activity activity, String str, CharSequence charSequence) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(Ui.flatBorder(dialogBg(activity), Ui.panel(activity), Ui.dp(activity, 2.0f)));
        linearLayout.setPadding(Ui.dp(activity, 18.0f), Ui.dp(activity, 16.0f), Ui.dp(activity, 18.0f), Ui.dp(activity, 14.0f));
        linearLayout.addView(Ui.text(activity, str, 20.0f, Ui.textPrimary(activity), true));
        if (charSequence != null) {
            TextView text = Ui.text(activity, "", 14.0f, Ui.textSecondary(activity), false);
            text.setText(charSequence);
            text.setPadding(0, Ui.dp(activity, 12.0f), 0, 0);
            text.setLineSpacing(0.0f, 1.1f);
            linearLayout.addView(text);
        }
        return linearLayout;
    }

    private static LinearLayout buttons(Activity activity, LinearLayout linearLayout) {
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(GravityCompat.END);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = Ui.dp(activity, 16.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        return linearLayout2;
    }

    private static void addButton(Activity activity, LinearLayout linearLayout, String str, View.OnClickListener onClickListener) {
        MineButton button = Ui.button(activity, str);
        button.setOnClickListener(onClickListener);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = Ui.dp(activity, 6.0f);
        linearLayout.addView(button, layoutParams);
    }

    static void info(Activity activity, String str, CharSequence charSequence) {
        if (!dead(activity)) {
            LinearLayout box = box(activity, str, charSequence);
            final Dialog base = base(activity, box);
            addButton(activity, buttons(activity, box), "OK", new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.PxDialog.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    base.dismiss();
                }
            });
            base.show();
            sizeWindow(activity, base);
        }
    }

    static void confirm(Activity activity, String str, CharSequence charSequence, String str2, String str3, final Runnable runnable) {
        if (!dead(activity)) {
            LinearLayout box = box(activity, str, charSequence);
            final Dialog base = base(activity, box);
            LinearLayout buttons = buttons(activity, box);
            addButton(activity, buttons, str2, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.PxDialog.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    base.dismiss();
                }
            });
            addButton(activity, buttons, str3, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.PxDialog.3
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    base.dismiss();
                    if (runnable != null) {
                        runnable.run();
                    }
                }
            });
            base.show();
            sizeWindow(activity, base);
        }
    }

    static Progress progress(Activity activity, String str, String str2, String str3, final Runnable runnable) {
        LinearLayout box = box(activity, str, "");
        TextView textView = (TextView) box.getChildAt(1);
        textView.setText(str2);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setBackgroundColor(Ui.bg(activity));
        View view = new View(activity);
        view.setBackgroundColor(Ui.accent(activity));
        View view2 = new View(activity);
        linearLayout.addView(view, new LinearLayout.LayoutParams(0, -1, 0.35f));
        linearLayout.addView(view2, new LinearLayout.LayoutParams(0, -1, 0.65f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, Ui.dp(activity, 14.0f));
        layoutParams.topMargin = Ui.dp(activity, 14.0f);
        box.addView(linearLayout, layoutParams);
        Dialog base = base(activity, box);
        base.setCancelable(false);
        if (str3 != null) {
            addButton(activity, buttons(activity, box), str3, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.PxDialog.4
                @Override // android.view.View.OnClickListener
                public void onClick(View view3) {
                    if (runnable != null) {
                        runnable.run();
                    }
                }
            });
        }
        Progress progress = new Progress(base, (TextView) box.getChildAt(0), textView, view, view2);
        if (!dead(activity)) {
            base.show();
            sizeWindow(activity, base);
        }
        return progress;
    }
}
