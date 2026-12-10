package git.artdeell.mojo.ext.browser;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.content.ContextCompat;
import androidx.core.content.res.ResourcesCompat;
import com.kdt.mcgui.MineButton;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* loaded from: classes3.dex */
final class Ui {
    static final int FALLBACK_BG = -15198184;
    static final int FALLBACK_PANEL = -12171706;
    static final int FALLBACK_ROW = -14408668;
    static final int HEART_PINK = -36955;

    static void backArrow(ImageView imageView) {
        imageView.clearColorFilter();
        imageView.setPadding(0, 0, 0, 0);
        Context context = imageView.getContext();
        int dp = dp(context, 48.0f);
        int dp2 = dp(context, 8.0f);
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) imageView.getLayoutParams();
        layoutParams.width = dp;
        layoutParams.height = dp;
        layoutParams.rightMargin = dp2;
        imageView.setLayoutParams(layoutParams);
    }

    static void click(View view, View.OnClickListener onClickListener) {
        view.setOnClickListener(onClickListener);
        if (onClickListener != null) {
            ripple(view);
        }
    }

    static void ripple(View view) {
        if (Build.VERSION.SDK_INT >= 23) {
            view.setForeground(new RippleDrawable(ColorStateList.valueOf(872415231), null, new ColorDrawable(-1)));
        }
    }

    private Ui() {
    }

    static int dp(Context context, float f) {
        return (int) ((context.getResources().getDisplayMetrics().density * f) + 0.5f);
    }

    static int color(Context context, String str, int i) {
        try {
            int identifier = context.getResources().getIdentifier(str, TypedValues.Custom.S_COLOR, context.getPackageName());
            if (identifier != 0) {
                return ContextCompat.getColor(context, identifier);
            }
            return i;
        } catch (Throwable th) {
            return i;
        }
    }

    static Typeface font(Context context, String str) {
        try {
            int identifier = context.getResources().getIdentifier(str, "font", context.getPackageName());
            if (identifier != 0) {
                Typeface font = ResourcesCompat.getFont(context, identifier);
                if (font != null) {
                    return font;
                }
            }
        } catch (Throwable th) {
        }
        return Typeface.DEFAULT_BOLD;
    }

    static int bg(Context context) {
        return color(context, "background_app", FALLBACK_BG);
    }

    static int panel(Context context) {
        return color(context, "background_overlay", FALLBACK_PANEL);
    }

    static int row(Context context) {
        return color(context, "background_status_bar", FALLBACK_ROW);
    }

    static int textPrimary(Context context) {
        return color(context, "primary_text", -1);
    }

    static int textSecondary(Context context) {
        return color(context, "secondary_text", -5066062);
    }

    static int accent(Context context) {
        return color(context, "minebutton_color", -7217157);
    }

    static GradientDrawable flat(int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        return gradientDrawable;
    }

    static GradientDrawable flatBorder(int i, int i2, int i3) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setStroke(i3, i2);
        return gradientDrawable;
    }

    static TextView text(Context context, String str, float f, int i, boolean z) {
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(2, f);
        textView.setTextColor(i);
        if (z) {
            textView.setTypeface(font(context, "noto_sans_bold"));
        }
        return textView;
    }

    static MineButton button(Context context, String str) {
        MineButton mineButton = new MineButton(context);
        mineButton.setText(str);
        return mineButton;
    }

    static TextView chip(Context context, String str, boolean z) {
        TextView text = text(context, str, 13.0f, z ? accent(context) : textSecondary(context), true);
        text.setGravity(17);
        text.setPadding(dp(context, 12.0f), dp(context, 8.0f), dp(context, 12.0f), dp(context, 8.0f));
        styleChip(context, text, z);
        return text;
    }

    static void styleChip(Context context, TextView textView, boolean z) {
        textView.setBackground(flatBorder(row(context), z ? accent(context) : row(context), dp(context, 2.0f)));
        textView.setTextColor(z ? accent(context) : textSecondary(context));
    }

    static Drawable icon(Context context, String str, int i, int i2) {
        Drawable drawable;
        try {
            int identifier = context.getResources().getIdentifier(str, "drawable", context.getPackageName());
            if (identifier == 0 || (drawable = ContextCompat.getDrawable(context, identifier)) == null) {
                return null;
            }
            Drawable mutate = drawable.mutate();
            mutate.setBounds(0, 0, i, i);
            mutate.setTint(i2);
            return mutate;
        } catch (Throwable th) {
            return null;
        }
    }

    static ImageView iconView(Context context, String str, float f, int i) {
        ImageView imageView = new ImageView(context);
        int identifier = context.getResources().getIdentifier(str, "drawable", context.getPackageName());
        if (identifier != 0) {
            imageView.setImageResource(identifier);
            imageView.setColorFilter(i);
        }
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        imageView.setMinimumWidth(dp(context, f));
        imageView.setMinimumHeight(dp(context, f));
        return imageView;
    }

    static TextView iconText(Context context, String str, String str2, float f, int i, boolean z, float f2) {
        TextView text = text(context, str2, f, i, z);
        text.setGravity(16);
        text.setCompoundDrawablesRelative(icon(context, str, dp(context, f2), i), null, null, null);
        text.setCompoundDrawablePadding(dp(context, 8.0f));
        return text;
    }

    static void setChipIcon(Context context, TextView textView, String str, boolean z, int i) {
        if (!z) {
            textView.setCompoundDrawablesRelative(null, null, null, null);
        } else {
            textView.setCompoundDrawablesRelative(icon(context, str, dp(context, 24.0f), i), null, null, null);
            textView.setCompoundDrawablePadding(dp(context, 6.0f));
        }
    }

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("mj_content_browser", 0);
    }

    static String favKey(int i, String str, String str2) {
        return i + "|" + str + "|" + str2;
    }

    static boolean isFav(Context context, String str) {
        return prefs(context).contains("fav:" + str);
    }

    static void setFav(Context context, String str, String str2, boolean z) {
        SharedPreferences.Editor edit = prefs(context).edit();
        if (z) {
            edit.putString("fav:" + str, str2);
        } else {
            edit.remove("fav:" + str);
        }
        edit.apply();
    }

    static List<String> favJsonForType(Context context, int i) {
        ArrayList arrayList = new ArrayList();
        for (Map.Entry<String, ?> entry : prefs(context).getAll().entrySet()) {
            if (entry.getKey().startsWith("fav:" + i + "|") && (entry.getValue() instanceof String)) {
                arrayList.add((String) entry.getValue());
            }
        }
        return arrayList;
    }
}
