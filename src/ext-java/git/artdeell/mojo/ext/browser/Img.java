package git.artdeell.mojo.ext.browser;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.util.LruCache;
import android.widget.ImageView;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import net.objecthunter.exp4j.operator.Operator;

/* loaded from: classes3.dex */
final class Img {
    private static final LruCache<String, Bitmap> CACHE = new LruCache<>(80);
    private static final ExecutorService IO = Executors.newFixedThreadPool(3);
    private static final Handler UI = new Handler(Looper.getMainLooper());

    private Img() {
    }

    static void load(final ImageView imageView, final String str) {
        imageView.setImageBitmap(null);
        imageView.setTag(str);
        if (str != null && str.length() != 0) {
            Bitmap bitmap = CACHE.get(str);
            if (bitmap != null) {
                imageView.setImageBitmap(bitmap);
            } else {
                IO.execute(new Runnable() { // from class: git.artdeell.mojo.ext.browser.Img.1
                    @Override // java.lang.Runnable
                    public void run() {
                        final Bitmap bitmap2 = null;
                        try {
                            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
                            httpURLConnection.setConnectTimeout(Operator.PRECEDENCE_POWER);
                            httpURLConnection.setReadTimeout(15000);
                            httpURLConnection.setRequestProperty("User-Agent", "MJLauncherExtension/1.0 (content browser)");
                            try {
                                if (httpURLConnection.getResponseCode() == 200) {
                                    InputStream inputStream = httpURLConnection.getInputStream();
                                    try {
                                        bitmap2 = BitmapFactory.decodeStream(inputStream);
                                    } finally {
                                        inputStream.close();
                                    }
                                }
                            } finally {
                                httpURLConnection.disconnect();
                            }
                        } catch (Throwable th) {
                        }
                        if (bitmap2 != null) {
                            Img.CACHE.put(str, bitmap2);
                            Img.UI.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.Img.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    if (str.equals(imageView.getTag())) {
                                        imageView.setImageBitmap(bitmap2);
                                    }
                                }
                            });
                        }
                    }
                });
            }
        }
    }
}
