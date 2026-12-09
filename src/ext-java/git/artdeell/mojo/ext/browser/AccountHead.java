package git.artdeell.mojo.ext.browser;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.BaseAdapter;
import android.widget.Toast;
import git.artdeell.mojo.authenticator.accounts.Account;
import git.artdeell.mojo.ext.ExtRenderers;
import git.artdeell.mojo.ext.OfflineSkin;
import git.artdeell.mojo.ext.OfflineSkinPreference;
import java.io.File;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;

/* loaded from: classes3.dex */
public final class AccountHead {
    private static WeakReference<BaseAdapter> adapterRef = new WeakReference<>(null);
    private static final Handler UI = new Handler(Looper.getMainLooper());

    private AccountHead() {
    }

    private static File skinOf(Account account) {
        try {
            Context app = ExtRenderers.app();
            if (app == null || account.username == null) {
                return null;
            }
            return OfflineSkin.skinFile(app, account.username);
        } catch (Throwable th) {
            return null;
        }
    }

    public static int key(Object obj) {
        int identityHashCode = System.identityHashCode(obj);
        try {
            if ((obj instanceof Account) && ((Account) obj).isLocal()) {
                File skinOf = skinOf((Account) obj);
                if (skinOf != null && skinOf.exists()) {
                    return ((int) skinOf.length()) + (identityHashCode * 31) + ((int) (skinOf.lastModified() ^ (skinOf.lastModified() >>> 32)));
                }
                return (identityHashCode * 31) + 7;
            }
        } catch (Throwable th) {
        }
        return identityHashCode;
    }

    public static Bitmap face(Account account) {
        Bitmap decodeFile;
        try {
            File skinOf = skinOf(account);
            if (skinOf == null || !skinOf.exists() || (decodeFile = BitmapFactory.decodeFile(skinOf.getAbsolutePath())) == null || decodeFile.getWidth() < 64) {
                return null;
            }
            int max = Math.max(1, decodeFile.getWidth() / 64);
            Bitmap createBitmap = Bitmap.createBitmap(max * 8, max * 8, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(createBitmap);
            Rect rect = new Rect(0, 0, max * 8, max * 8);
            canvas.drawBitmap(decodeFile, new Rect(max * 8, max * 8, max * 16, max * 16), rect, (Paint) null);
            canvas.drawBitmap(decodeFile, new Rect(max * 40, max * 8, max * 48, max * 16), rect, (Paint) null);
            decodeFile.recycle();
            return Bitmap.createScaledBitmap(createBitmap, 64, 64, false);
        } catch (Throwable th) {
            return null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:24:0x004b  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0051 A[Catch: Throwable -> 0x005c, TryCatch #0 {Throwable -> 0x005c, blocks: (B:3:0x0002, B:7:0x0019, B:9:0x001f, B:11:0x0028, B:13:0x002c, B:15:0x0036, B:18:0x003d, B:20:0x0043, B:25:0x004c, B:27:0x0051, B:29:0x0063), top: B:2:0x0002 }] */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0063 A[Catch: Throwable -> 0x005c, TRY_LEAVE, TryCatch #0 {Throwable -> 0x005c, blocks: (B:3:0x0002, B:7:0x0019, B:9:0x001f, B:11:0x0028, B:13:0x002c, B:15:0x0036, B:18:0x003d, B:20:0x0043, B:25:0x004c, B:27:0x0051, B:29:0x0063), top: B:2:0x0002 }] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0060  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void bind(View view, BaseAdapter baseAdapter, int i, boolean z) {
        View findViewById;
        Account account;
        boolean z2;
        try {
            Context context = view.getContext();
            int identifier = context.getResources().getIdentifier("skin_account_button", "id", context.getPackageName());
            if (identifier != 0 && (findViewById = view.findViewById(identifier)) != null) {
                adapterRef = new WeakReference<>(baseAdapter);
                if (i > 0 && (baseAdapter instanceof ArrayAdapter)) {
                    Object item = ((ArrayAdapter) baseAdapter).getItem(i);
                    if (item instanceof Account) {
                        account = (Account) item;
                        z2 = (z || account == null || !account.isLocal() || account.username == null) ? false : true;
                        findViewById.setVisibility(!z2 ? 0 : 8);
                        if (!z2) {
                            final String str = account.username;
                            findViewById.setOnClickListener(new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.AccountHead.1
                                @Override // android.view.View.OnClickListener
                                public void onClick(View view2) {
                                    try {
                                        Method declaredMethod = OfflineSkinPreference.class.getDeclaredMethod("detail", Context.class, String.class);
                                        declaredMethod.setAccessible(true);
                                        declaredMethod.invoke(null, view2.getContext(), str);
                                    } catch (Throwable th) {
                                        Toast.makeText(view2.getContext(), Tr.t("Tidak bisa membuka pengaturan skin"), 0).show();
                                    }
                                }
                            });
                            return;
                        } else {
                            findViewById.setOnClickListener(null);
                            findViewById.setClickable(false);
                            return;
                        }
                    }
                }
                account = null;
                if (z) {
                }
                findViewById.setVisibility(!z2 ? 0 : 8);
                if (!z2) {
                }
            }
        } catch (Throwable th) {
        }
    }

    public static void refresh() {
        UI.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.AccountHead.2
            @Override // java.lang.Runnable
            public void run() {
                BaseAdapter baseAdapter = (BaseAdapter) AccountHead.adapterRef.get();
                if (baseAdapter != null) {
                    baseAdapter.notifyDataSetChanged();
                }
            }
        });
    }
                    }
                                                            
