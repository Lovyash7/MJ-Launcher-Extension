package git.artdeell.mojo.ext.browser;

import android.app.Activity;
import android.content.Intent;

/* loaded from: classes3.dex */
public final class ContentBrowserEntry {
    private ContentBrowserEntry() {
    }

    public static void open(Activity activity, int i) {
        Intent intent = new Intent(activity, (Class<?>) ContentBrowserActivity.class);
        intent.putExtra("startType", i);
        activity.startActivity(intent);
    }

    /*  JADX ERROR: JadxRuntimeException in pass: ConstructorVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r0v4 ??, still in use, count: 2, list:
          (r0v4 ?? I:??[int, boolean, OBJECT, ARRAY, byte, short, char]) from 0x0027: IF  (r0v4 ?? I:??[int, boolean, OBJECT, ARRAY, byte, short, char]) == (0 ??[int, boolean, OBJECT, ARRAY, byte, short, char])  -> B:13:? (LINE:30)
          (r0v4 ?? I:android.view.View) from 0x002e: INVOKE (r0v4 ?? I:android.view.View), (r1v1 ?? I:android.view.View$OnClickListener) VIRTUAL call: android.view.View.setOnClickListener(android.view.View$OnClickListener):void A[Catch: Throwable -> 0x0032, MD:(android.view.View$OnClickListener):void (c), TRY_LEAVE]
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:162)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:127)
        	at jadx.core.utils.InsnRemover.unbindInsn(InsnRemover.java:91)
        	at jadx.core.utils.BlockUtils.replaceInsn(BlockUtils.java:1120)
        	at jadx.core.dex.visitors.ConstructorVisitor.processInvoke(ConstructorVisitor.java:110)
        	at jadx.core.dex.visitors.ConstructorVisitor.replaceInvoke(ConstructorVisitor.java:56)
        	at jadx.core.dex.visitors.ConstructorVisitor.visit(ConstructorVisitor.java:42)
        */
    public static void attach(android.app.Activity r4) {
        /*
            android.content.res.Resources r0 = r4.getResources()     // Catch: java.lang.Throwable -> L32
            java.lang.String r1 = "content_browser_button"
            java.lang.String r2 = "id"
            java.lang.String r3 = r4.getPackageName()     // Catch: java.lang.Throwable -> L32
            int r0 = r0.getIdentifier(r1, r2, r3)     // Catch: java.lang.Throwable -> L32
            if (r0 != 0) goto L20
            android.content.res.Resources r0 = r4.getResources()     // Catch: java.lang.Throwable -> L32
            java.lang.String r1 = "content_browser_button"
            java.lang.String r2 = "id"
            java.lang.String r3 = "git.artdeell.mjlaunch.ext"
            int r0 = r0.getIdentifier(r1, r2, r3)     // Catch: java.lang.Throwable -> L32
        L20:
            if (r0 != 0) goto L23
        L22:
            return
        L23:
            void r0 = r4.<init>()     // Catch: java.lang.Throwable -> L32
            if (r0 == 0) goto L22
            git.artdeell.mojo.ext.browser.ContentBrowserEntry$1 r1 = new git.artdeell.mojo.ext.browser.ContentBrowserEntry$1     // Catch: java.lang.Throwable -> L32
            r1.<init>()     // Catch: java.lang.Throwable -> L32
            r0.setOnClickListener(r1)     // Catch: java.lang.Throwable -> L32
            goto L22
        L32:
            r0 = move-exception
            goto L22
        */
        throw new UnsupportedOperationException("Method not decompiled: git.artdeell.mojo.ext.browser.ContentBrowserEntry.attach(android.app.Activity):void");
    }
}
