package git.artdeell.mojo.ext;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.preference.Preference;
import git.artdeell.mojo.authenticator.AuthType;
import git.artdeell.mojo.authenticator.accounts.Account;
import git.artdeell.mojo.authenticator.accounts.Accounts;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

/** Settings entry "Skin dan Cape Akun Offline". */
public class OfflineSkinPreference extends Preference {
    private static final int WHITE = 0xFFFFFFFF, GRAY = 0xFFB3B3B3;

    public OfflineSkinPreference(Context c) { super(c); }
    public OfflineSkinPreference(Context c, AttributeSet a) { super(c, a); }
    public OfflineSkinPreference(Context c, AttributeSet a, int d) { super(c, a, d); }
    public OfflineSkinPreference(Context c, AttributeSet a, int d, int e) { super(c, a, d, e); }

    @Override
    protected void onClick() {
        final Context ctx = getContext();
        final List<String> names = new ArrayList<String>();
        try {
            Accounts all = Accounts.load();
            for (Account a : all.accounts) {
                if (a.authType == AuthType.LOCAL && a.username != null && !names.contains(a.username)) names.add(a.username);
            }
        } catch (Throwable t) {
            android.util.Log.w("OfflineSkin", "cannot list accounts", t);
        }
        if (names.isEmpty()) {
            Toast.makeText(ctx, L.s(ctx, "ext_no_accounts"), Toast.LENGTH_LONG).show();
            return;
        }
        if (names.size() == 1) {
            detail(ctx, names.get(0));
            return;
        }
        final String[] arr = names.toArray(new String[0]);
        new AlertDialog.Builder(ctx).setTitle(L.s(ctx, "ext_pick_account"))
                .setSingleChoiceItems(arr, -1, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        d.dismiss();
                        detail(ctx, arr[w]);
                    }
                }).setNegativeButton(L.s(ctx, "ext_cancel"), null).show();
    }

    private static int dp(Context c, int v) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, c.getResources().getDisplayMetrics());
    }

    private static TextView text(Context c, String s, int sp, int color) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        return t;
    }

    private static String describe(Context c, File f) {
        if (!f.exists()) return L.s(c, "ext_not_set");
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(f.getAbsolutePath(), o);
        return o.outWidth + "x" + o.outHeight;
    }

    private static Bitmap head(Context c, String user) {
        File f = OfflineSkin.skinFile(c, user);
        if (!f.exists()) return null;
        Bitmap skin = BitmapFactory.decodeFile(f.getAbsolutePath());
        if (skin == null) return null;
        int k = Math.max(1, skin.getWidth() / 64);
        Bitmap out = Bitmap.createBitmap(8 * k, 8 * k, Bitmap.Config.ARGB_8888);
        Canvas cv = new Canvas(out);
        Rect dst = new Rect(0, 0, 8 * k, 8 * k);
        cv.drawBitmap(skin, new Rect(8 * k, 8 * k, 16 * k, 16 * k), dst, null);
        cv.drawBitmap(skin, new Rect(40 * k, 8 * k, 48 * k, 16 * k), dst, null);
        return out;
    }

    private static void detail(final Context ctx, final String user) {
        final LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(ctx, 24), dp(ctx, 4), dp(ctx, 24), dp(ctx, 4));
        ScrollView sv = new ScrollView(ctx);
        sv.addView(root);

        final AlertDialog.Builder b = new AlertDialog.Builder(ctx).setTitle(L.s(ctx, "ext_skin_cape_title", user)).setView(sv)
                .setPositiveButton(L.s(ctx, "ext_close"), null)
                .setNeutralButton(L.s(ctx, "ext_delete_all"), new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        OfflineSkin.skinFile(ctx, user).delete();
                        OfflineSkin.capeFile(ctx, user).delete();
                        OfflineSkin.setSlim(ctx, user, false);
                        Toast.makeText(ctx, L.s(ctx, "ext_deleted_all"), Toast.LENGTH_SHORT).show();
                    }
                });
        final Runnable[] fill = new Runnable[1];
        fill[0] = new Runnable() {
            public void run() {
                root.removeAllViews();
                Bitmap h = head(ctx, user);
                if (h != null) {
                    ImageView iv = new ImageView(ctx);
                    BitmapDrawable bd = new BitmapDrawable(ctx.getResources(), h);
                    bd.setFilterBitmap(false);
                    iv.setImageDrawable(bd);
                    iv.setAdjustViewBounds(true);
                    LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(ctx, 72), dp(ctx, 72));
                    lp.gravity = Gravity.CENTER_HORIZONTAL;
                    lp.setMargins(0, dp(ctx, 8), 0, dp(ctx, 8));
                    root.addView(iv, lp);
                }
                root.addView(row(ctx, L.s(ctx, "ext_skin"), describe(ctx, OfflineSkin.skinFile(ctx, user)), new View.OnClickListener() {
                    public void onClick(View v) { pick(ctx, user, false, fill[0]); }
                }));
                root.addView(row(ctx, L.s(ctx, "ext_skin_model"), L.s(ctx, OfflineSkin.slim(ctx, user) ? "ext_model_slim" : "ext_model_classic"),
                        new View.OnClickListener() {
                            public void onClick(View v) {
                                new AlertDialog.Builder(ctx).setTitle(L.s(ctx, "ext_skin_model"))
                                        .setSingleChoiceItems(new String[]{L.s(ctx, "ext_model_classic"), L.s(ctx, "ext_model_slim")},
                                                OfflineSkin.slim(ctx, user) ? 1 : 0,
                                                new DialogInterface.OnClickListener() {
                                                    public void onClick(DialogInterface d, int w) {
                                                        OfflineSkin.setSlim(ctx, user, w == 1);
                                                        d.dismiss();
                                                        fill[0].run();
                                                    }
                                                }).setNegativeButton(L.s(ctx, "ext_cancel"), null).show();
                            }
                        }));
                root.addView(row(ctx, L.s(ctx, "ext_cape"), describe(ctx, OfflineSkin.capeFile(ctx, user)), new View.OnClickListener() {
                    public void onClick(View v) { pick(ctx, user, true, fill[0]); }
                }));
                root.addView(row(ctx, L.s(ctx, "ext_rules_title"),
                        L.s(ctx, "ext_rules_body"),
                        null));
            }
        };
        fill[0].run();
        b.show();
    }

    private static void pick(Context ctx, String user, boolean cape, Runnable refresh) {
        SkinPickActivity.onDone = refresh;
        Intent i = new Intent(ctx, SkinPickActivity.class);
        i.putExtra("user", user);
        i.putExtra("cape", cape);
        ctx.startActivity(i);
    }

    private static View row(Context c, String title, String summary, View.OnClickListener click) {
        LinearLayout col = new LinearLayout(c);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(0, dp(c, 12), 0, dp(c, 12));
        col.addView(text(c, title, 16, WHITE));
        col.addView(text(c, summary, 14, GRAY));
        if (click != null) {
            TypedValue tv = new TypedValue();
            if (c.getTheme().resolveAttribute(android.R.attr.selectableItemBackground, tv, true)) {
                col.setBackgroundResource(tv.resourceId);
            }
            col.setOnClickListener(click);
        }
        return col;
    }
}
