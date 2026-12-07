package git.artdeell.mojo.ext;

import android.app.Activity;
import android.app.Application;
import android.app.Dialog;
import android.view.Window;
import android.widget.PopupWindow;
import java.util.HashMap;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.preference.PreferenceManager;
import android.view.animation.Animation;
import java.lang.reflect.Method;

/**
 * Global speed (25%..100%). 100% = normal, 25% = 0.25 (tick rate 5).
 * Slows every animation in the launcher: ValueAnimator/ObjectAnimator duration scale (re-applied
 * continuously so the system cannot reset it) and every fragment transition animation.
 */
public final class SpeedController implements SharedPreferences.OnSharedPreferenceChangeListener {
    public static final String KEY = "ui_speed_pct";
    private static final String TAG = "SpeedController";
    private static SpeedController inst;
    private static boolean exempted;
    private static volatile float scale = 1f; // duration multiplier (4.0 at 25%)
    private static volatile boolean scaleWorks;
    private static SharedPreferences sp;

    public static synchronized void init(Context c) {
        if (inst != null) return;
        inst = new SpeedController();
        sp = PreferenceManager.getDefaultSharedPreferences(c);
        ExitReport.check(c.getApplicationContext() == null ? c : c.getApplicationContext());
        // One-time: the old built-in default (2048 MB) is too small for big modpacks and causes lag/crashes;
        // drop it so the new, larger default takes effect.
        if (!sp.getBoolean("ext_ram_migrated", false)) {
            SharedPreferences.Editor e = sp.edit().putBoolean("ext_ram_migrated", true);
            if (sp.contains("allocation") && sp.getInt("allocation", -1) == 2048) e.remove("allocation");
            e.apply();
        }
        sp.registerOnSharedPreferenceChangeListener(inst);
        refresh();
        final Handler h = new Handler(Looper.getMainLooper());
        h.postDelayed(new Runnable() {
            public void run() {
                if (scale != 1f) refresh(); // only needed while slowed: keeps the system from resetting it
                h.postDelayed(this, 1000);
            }
        }, 1000);
        Context app = c.getApplicationContext();
        if (app instanceof Application) {
            ((Application) app).registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                public void onActivityCreated(Activity a, Bundle b) { refresh(); transition(a); }
                public void onActivityStarted(Activity a) { refresh(); }
                public void onActivityResumed(Activity a) { refresh(); transition(a); }
                public void onActivityPaused(Activity a) { }
                public void onActivityStopped(Activity a) { }
                public void onActivitySaveInstanceState(Activity a, Bundle b) { }
                public void onActivityDestroyed(Activity a) { }
            });
        }
    }

    public void onSharedPreferenceChanged(SharedPreferences s, String key) {
        if (KEY.equals(key)) refresh();
    }

    private static void refresh() {
        try {
            int pct = sp.getInt(KEY, 100);
            if (pct < 25) pct = 25;
            if (pct > 100) pct = 100;
            scale = 100f / pct; // slower speed => longer animations
            applyAnimatorScale(scale);
        } catch (Throwable t) {
            android.util.Log.w(TAG, "refresh failed", t);
        }
    }

    private static void exemptHiddenApis() {
        if (exempted) return;
        exempted = true;
        try {
            Method forName = Class.class.getDeclaredMethod("forName", String.class);
            Method getDeclaredMethod = Class.class.getDeclaredMethod("getDeclaredMethod", String.class, Class[].class);
            Class<?> vm = (Class<?>) forName.invoke(null, "dalvik.system.VMRuntime");
            Method getRuntime = (Method) getDeclaredMethod.invoke(vm, "getRuntime", null);
            Method set = (Method) getDeclaredMethod.invoke(vm, "setHiddenApiExemptions", new Class[]{String[].class});
            set.invoke(getRuntime.invoke(null), new Object[]{new String[]{"L"}});
        } catch (Throwable t) {
            android.util.Log.w(TAG, "hidden api exemption failed", t);
        }
    }

    private static void applyAnimatorScale(float s) {
        try {
            setDurationScale(s);
            scaleWorks = true;
        } catch (Throwable t) {
            exemptHiddenApis();
            try {
                setDurationScale(s);
                scaleWorks = true;
            } catch (Throwable t2) {
                scaleWorks = false;
            }
        }
    }

    private static void setDurationScale(float s) throws Exception {
        Method m = android.animation.ValueAnimator.class.getDeclaredMethod("setDurationScale", float.class);
        m.setAccessible(true);
        m.invoke(null, s);
    }

    /** Called from the patched fragment transition code: classic view animations. */
    public static void scaleAnimation(Animation a) {
        if (a == null || scale == 1f) return;
        a.setDuration((long) (a.getDuration() * scale));
        a.setStartOffset((long) (a.getStartOffset() * scale));
    }

    /** Called from the patched fragment transition code: animators (only when the global scale is unavailable). */
    public static void scaleAnimator(android.animation.Animator a) {
        if (a == null || scale == 1f || scaleWorks) return;
        long d = a.getDuration();
        if (d > 0) a.setDuration((long) (d * scale));
    }

    // ---- window-level animations (dialogs, popups, activity transitions) run in the system process,
    // so they are replaced by pre-built copies whose durations are already stretched. ----
    private static final HashMap<String, Integer> ids = new HashMap<String, Integer>();

    private static int step() {
        int pct = sp == null ? 100 : sp.getInt(KEY, 100);
        pct = Math.round(pct / 5f) * 5;
        return Math.max(25, Math.min(100, pct));
    }

    private static int resId(String type, String name) {
        String key = type + "/" + name;
        Integer cached = ids.get(key);
        if (cached != null) return cached;
        int id = 0;
        Context c = ExtRenderers.app();
        if (c != null) {
            id = c.getResources().getIdentifier(name, type, c.getPackageName());
            if (id == 0) id = c.getResources().getIdentifier(name, type, "git.artdeell.mjlaunch");
        }
        ids.put(key, id);
        return id;
    }

    public static int dialogStyle() {
        int p = step();
        return p >= 100 ? 0 : resId("style", "ExtAnimDialog_" + p);
    }

    public static void applyDialog(Window w) {
        try {
            int id = dialogStyle();
            if (w != null && id != 0) w.setWindowAnimations(id);
        } catch (Throwable ignored) {
        }
    }

    /** Called from the patched AppCompatDialog constructors. */
    public static void dialogCreated(Dialog d) {
        applyDialog(d.getWindow());
    }

    /** Called from the patched AppCompatPopupWindow before it is shown. */
    public static void popup(PopupWindow p) {
        try {
            int pct = step();
            if (pct >= 100) return;
            int id = resId("style", "ExtAnimDrop_" + pct);
            if (id != 0) p.setAnimationStyle(id);
        } catch (Throwable ignored) {
        }
    }

    private static void transition(Activity a) {
        if (android.os.Build.VERSION.SDK_INT < 34) return;
        try {
            int pct = step();
            Method over = Activity.class.getMethod("overrideActivityTransition", int.class, int.class, int.class);
            Method clear = Activity.class.getMethod("clearOverrideActivityTransition", int.class);
            if (pct >= 100) {
                clear.invoke(a, 0);
                clear.invoke(a, 1);
                return;
            }
            int in = resId("anim", "ext_fade_in_" + pct), out = resId("anim", "ext_fade_out_" + pct);
            if (in == 0 || out == 0) return;
            over.invoke(a, 0, in, out); // OVERRIDE_TRANSITION_OPEN
            over.invoke(a, 1, in, out); // OVERRIDE_TRANSITION_CLOSE
        } catch (Throwable t) {
            android.util.Log.w(TAG, "activity transition override failed", t);
        }
    }

    /** Scroll/fling velocity: slower speed => slower fling. */
    public static int vel(int v) {
        float k = 1f / Math.max(1f, scale);
        return (int) (v * k);
    }

    /** Scroll duration in ms: slower speed => longer scroll. */
    public static int dur(int d) {
        return (int) (d * Math.max(1f, scale));
    }

    /** Same as dur() but keeps RecyclerView's "undefined duration" marker untouched. */
    public static int durKeep(int d) {
        return d == Integer.MIN_VALUE ? d : dur(d);
    }
}
