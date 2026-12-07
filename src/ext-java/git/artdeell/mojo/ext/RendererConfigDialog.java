package git.artdeell.mojo.ext;

import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import android.text.InputType;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.widget.AppCompatCheckBox;
import androidx.appcompat.widget.SwitchCompat;

/** "Renderer Configuration": same dialog style and rows as the rest of the launcher's settings. */
public final class RendererConfigDialog {
    private static final int WHITE = 0xFFFFFFFF, GRAY = 0xFFB3B3B3;

    private RendererConfigDialog() {}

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

    public static void show(final Context ctx) {
        final String id = PreferenceManager.getDefaultSharedPreferences(ctx).getString("renderer", "");
        final ExtRenderers.Info info = ExtRenderers.find(id);
        if (info == null || info.defs.isEmpty()) return;
        final SharedPreferences cfg = ExtRenderers.prefs();

        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(ctx, 24), dp(ctx, 4), dp(ctx, 24), dp(ctx, 4));
        for (ExtRenderers.Def d : info.defs) root.addView(row(ctx, cfg, id, d));
        ScrollView sv = new ScrollView(ctx);
        sv.addView(root);

        new AlertDialog.Builder(ctx)
                .setTitle(L.s(ctx, "ext_cfg_title"))
                .setView(sv)
                .setPositiveButton(L.s(ctx, "ext_close"), null)
                .setNeutralButton(L.s(ctx, "ext_reset"), new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        ExtRenderers.clearDefs(info);
                        Toast.makeText(ctx, L.s(ctx, "ext_reset_done"), Toast.LENGTH_SHORT).show();
                    }
                }).show();
    }

    private static View row(final Context c, final SharedPreferences cfg, final String id, final ExtRenderers.Def o) {
        final String kTg = ExtRenderers.k("tg2_", id, o.key), kCk = ExtRenderers.k("ck_", id, o.key),
                kSv = ExtRenderers.k("sv_", id, o.key), kCu = ExtRenderers.k("cu_", id, o.key);
        LinearLayout row = new LinearLayout(c);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, dp(c, 12), 0, dp(c, 12));
        TypedValue tv = new TypedValue();
        if (c.getTheme().resolveAttribute(android.R.attr.selectableItemBackground, tv, true)) {
            row.setBackgroundResource(tv.resourceId);
        }
        LinearLayout col = new LinearLayout(c);
        col.setOrientation(LinearLayout.VERTICAL);
        col.addView(text(c, o.title, 16, WHITE));
        final TextView sub = text(c, "", 14, GRAY);
        col.addView(sub);
        row.addView(col, new LinearLayout.LayoutParams(0, -2, 1f));

        if ("Toggleable".equals(o.type)) {
            final SwitchCompat sw = new SwitchCompat(c);
            // same setup as the launcher's own switch preference (no on/off text, row handles the click)
            sw.setTextOn(null);
            sw.setTextOff(null);
            sw.setBackground(null);
            sw.setClickable(false);
            sw.setFocusable(false);
            sw.setChecked(cfg.getBoolean(kTg, o.toggle));
            sub.setVisibility(View.GONE);
            sw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(CompoundButton b, boolean on) {
                    cfg.edit().putBoolean(kTg, on).apply();
                }
            });
            row.addView(sw);
            row.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) { sw.toggle(); }
            });
            return row;
        }

        final boolean custom = "Customizable".equals(o.type);
        final AppCompatCheckBox cb = new AppCompatCheckBox(c);
        if (!custom && o.check != null) {
            cb.setChecked(cfg.getBoolean(kCk, o.check.booleanValue()));
            cb.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(CompoundButton b, boolean on) {
                    cfg.edit().putBoolean(kCk, on).apply();
                }
            });
            row.addView(cb);
        }
        sub.setText(custom ? valueOrNone(c, cfg.getString(kCu, o.defaultValue))
                : cfg.getString(kSv, o.defaultValue));
        row.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (custom) {
                    final EditText et = new EditText(c);
                    et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
                    et.setText(cfg.getString(kCu, o.defaultValue));
                    et.setSelection(et.getText().length());
                    LinearLayout box = new LinearLayout(c);
                    box.setPadding(dp(c, 24), dp(c, 8), dp(c, 24), 0);
                    box.addView(et, new LinearLayout.LayoutParams(-1, -2));
                    new AlertDialog.Builder(c).setTitle(o.title).setView(box)
                            .setPositiveButton(L.s(c, "ext_save"), new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface d, int w) {
                                    cfg.edit().putString(kCu, et.getText().toString()).apply();
                                    sub.setText(valueOrNone(c, et.getText().toString()));
                                }
                            }).setNegativeButton(L.s(c, "ext_cancel"), null).show();
                    return;
                }
                final String[] names = o.values.toArray(new String[0]);
                String cur = cfg.getString(kSv, o.defaultValue);
                int ci = 0;
                for (int i = 0; i < names.length; i++) if (names[i].equals(cur)) ci = i;
                new AlertDialog.Builder(c).setTitle(o.title)
                        .setSingleChoiceItems(names, ci, new DialogInterface.OnClickListener() {
                            public void onClick(DialogInterface d, int w) {
                                SharedPreferences.Editor e = cfg.edit().putString(kSv, names[w]);
                                if (o.check != null) {
                                    e.putBoolean(kCk, true);
                                    cb.setChecked(true);
                                }
                                e.apply();
                                sub.setText(names[w]);
                                d.dismiss();
                            }
                        }).setNegativeButton(L.s(c, "ext_cancel"), null).show();
            }
        });
        return row;
    }

    private static String valueOrNone(Context c, String v) {
        return v == null || v.trim().length() == 0 ? L.s(c, "ext_empty_value") : v.trim();
    }
}
