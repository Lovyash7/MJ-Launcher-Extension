package git.artdeell.mojo.ext;

import android.app.ActivityManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import java.io.File;
import java.io.FileWriter;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Locale;

/** Tells the user why the previous run died (Android keeps the exit reason of every process). */
public final class ExitReport {
    private ExitReport() {}

    private static String reasonName(Context c, int r) {
        String k = reasonKey(r);
        return k.startsWith("@") ? L.s(c, k.substring(1)) : k;
    }

    private static String reasonKey(int r) {
        switch (r) {
            case 1: return "EXIT_SELF";
            case 2: return "@ext_r_signaled";
            case 3: return "@ext_r_lowmem";
            case 4: return "@ext_r_crash";
            case 5: return "@ext_r_native";
            case 6: return "@ext_r_anr";
            case 7: return "INITIALIZATION_FAILURE";
            case 9: return "@ext_r_excessive";
            case 10: return "USER_REQUESTED";
            case 13: return "OTHER";
            case 14: return "FREEZER";
            default: return "KODE_" + r;
        }
    }

    public static void check(final Context app) {
        if (Build.VERSION.SDK_INT < 30) return;
        try {
            ActivityManager am = (ActivityManager) app.getSystemService(Context.ACTIVITY_SERVICE);
            Method m = ActivityManager.class.getMethod("getHistoricalProcessExitReasons", String.class, int.class, int.class);
            List<?> list = (List<?>) m.invoke(am, app.getPackageName(), 0, 5);
            if (list == null || list.isEmpty()) return;
            SharedPreferences sp = ExtRenderers.prefs();
            long lastShown = sp.getLong("exit_last_ts", 0);
            long newest = lastShown;
            StringBuilder file = new StringBuilder();
            String toast = null;
            for (Object o : list) {
                Class<?> c = o.getClass();
                long ts = (Long) c.getMethod("getTimestamp").invoke(o);
                int reason = (Integer) c.getMethod("getReason").invoke(o);
                int status = (Integer) c.getMethod("getStatus").invoke(o);
                String proc = String.valueOf(c.getMethod("getProcessName").invoke(o));
                long rss = (Long) c.getMethod("getRss").invoke(o);
                long pss = (Long) c.getMethod("getPss").invoke(o);
                String desc = String.valueOf(c.getMethod("getDescription").invoke(o));
                file.append(new java.util.Date(ts)).append(" | proses=").append(proc)
                        .append(" | alasan=").append(reasonName(app, reason)).append(" | status=").append(status)
                        .append(String.format(Locale.US, " | RSS=%d MB PSS=%d MB", rss / 1024, pss / 1024))
                        .append(" | ").append(desc).append('\n');
                boolean abnormal = reason == 2 || reason == 3 || reason == 4 || reason == 5 || reason == 6
                        || reason == 9 || reason == 14;
                if (ts > lastShown && abnormal && toast == null) {
                    toast = L.s(app, "ext_exit_toast", proc, reasonName(app, reason), rss / 1024);
                }
                if (ts > newest) newest = ts;
            }
            try {
                File dir = app.getExternalFilesDir(null);
                if (dir != null) {
                    FileWriter w = new FileWriter(new File(dir, "last_exit_reason.txt"));
                    w.write(file.toString());
                    w.close();
                }
            } catch (Throwable ignored) {
            }
            sp.edit().putLong("exit_last_ts", newest).apply();
            if (toast != null) {
                final String msg = toast;
                new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                    public void run() { Toast.makeText(app, msg, Toast.LENGTH_LONG).show(); }
                }, 2500);
            }
        } catch (Throwable t) {
            android.util.Log.w("ExitReport", "cannot read exit reasons", t);
        }
    }
                            }
