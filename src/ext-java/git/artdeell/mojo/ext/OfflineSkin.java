package git.artdeell.mojo.ext;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Base64;
import git.artdeell.mojo.authenticator.AuthType;
import git.artdeell.mojo.authenticator.accounts.Account;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.security.KeyFactory;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.MessageDigest;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.Signature;
import java.security.spec.PKCS8EncodedKeySpec;
import java.security.spec.X509EncodedKeySpec;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Skins and capes for offline accounts. The files are served by a tiny local Yggdrasil-compatible server that the
 * already bundled authlib-injector is pointed at when the game starts.
 */
public final class OfflineSkin {
    private static final String TAG = "OfflineSkin";
    public static final int MAX_FILE_BYTES = 1024 * 1024;

    private OfflineSkin() {}

    // ---------------- storage ----------------
    public static File dir(Context c, String user) {
        String safe = user == null ? "unknown" : user.replaceAll("[^A-Za-z0-9_]", "_");
        File d = new File(new File(c.getFilesDir(), "offline_skin"), safe);
        d.mkdirs();
        return d;
    }

    public static File skinFile(Context c, String user) { return new File(dir(c, user), "skin.png"); }
    public static File capeFile(Context c, String user) { return new File(dir(c, user), "cape.png"); }

    public static boolean slim(Context c, String user) {
        return new File(dir(c, user), "slim").exists();
    }

    public static void setSlim(Context c, String user, boolean slim) {
        File f = new File(dir(c, user), "slim");
        if (slim) {
            try { f.createNewFile(); } catch (IOException ignored) { }
        } else {
            f.delete();
        }
    }

    /** Returns null when the PNG is acceptable, otherwise a message describing the problem. */
    public static String validate(Context c, boolean cape, int w, int h, String mime, long bytes) {
        if (!"image/png".equals(mime)) return L.s(c, "ext_err_png");
        if (bytes > MAX_FILE_BYTES) return L.s(c, "ext_err_size");
        if (cape) {
            boolean legacy = w == 22 && h == 17;
            boolean std = w >= 64 && w <= 1024 && w % 64 == 0 && h == w / 2;
            if (!legacy && !std) return L.s(c, "ext_err_cape", w, h);
        } else {
            boolean ok = w >= 64 && w <= 512 && w % 64 == 0 && (h == w || h == w / 2);
            if (!ok) return L.s(c, "ext_err_skin", w, h);
        }
        return null;
    }

    // ---------------- hook used by GameRunner ----------------
    /** Returns the authlib-injector URL for an offline account that has a skin or cape, otherwise null. */
    public static String urlFor(Account a) {
        try {
            if (a == null || a.authType != AuthType.LOCAL || a.username == null) return null;
            Context c = ExtRenderers.app();
            if (c == null) return null;
            File skin = skinFile(c, a.username), cape = capeFile(c, a.username);
            if (!skin.exists() && !cape.exists()) return null;
            Server s = Server.get(c);
            s.setProfile(a.username, a.profileId, skin.exists() ? skin : null, cape.exists() ? cape : null,
                    slim(c, a.username));
            return "http://127.0.0.1:" + s.port;
        } catch (Throwable t) {
            android.util.Log.e(TAG, "cannot start offline skin server", t);
            return null;
        }
    }

    // ---------------- local server ----------------
    static final class Server {
        private static Server inst;
        final int port;
        private final ServerSocket socket;
        private final PrivateKey priv;
        private final PublicKey pub;
        private volatile String name = "Steve", uuid = "00000000000000000000000000000000";
        private volatile File skin, cape;
        private volatile boolean slim;

        static synchronized Server get(Context c) throws Exception {
            if (inst == null) inst = new Server(c);
            return inst;
        }

        private Server(Context c) throws Exception {
            SharedPreferences sp = ExtRenderers.prefs();
            PrivateKey pr = null;
            PublicKey pu = null;
            String p1 = sp.getString("skin_key_priv", null), p2 = sp.getString("skin_key_pub", null);
            try {
                if (p1 != null && p2 != null) {
                    KeyFactory kf = KeyFactory.getInstance("RSA");
                    pr = kf.generatePrivate(new PKCS8EncodedKeySpec(Base64.decode(p1, Base64.NO_WRAP)));
                    pu = kf.generatePublic(new X509EncodedKeySpec(Base64.decode(p2, Base64.NO_WRAP)));
                }
            } catch (Throwable ignored) {
                pr = null;
                pu = null;
            }
            if (pr == null) {
                KeyPairGenerator g = KeyPairGenerator.getInstance("RSA");
                g.initialize(2048);
                KeyPair kp = g.generateKeyPair();
                pr = kp.getPrivate();
                pu = kp.getPublic();
                sp.edit().putString("skin_key_priv", Base64.encodeToString(pr.getEncoded(), Base64.NO_WRAP))
                        .putString("skin_key_pub", Base64.encodeToString(pu.getEncoded(), Base64.NO_WRAP)).apply();
            }
            priv = pr;
            pub = pu;
            socket = new ServerSocket(0, 16, InetAddress.getByName("127.0.0.1"));
            port = socket.getLocalPort();
            Thread t = new Thread(new Runnable() {
                public void run() { acceptLoop(); }
            }, "mj-offline-skin-server");
            t.setDaemon(true);
            t.start();
        }

        void setProfile(String n, String id, File s, File c, boolean sl) {
            name = n;
            String u = id == null ? "" : id.replace("-", "");
            if (u.length() != 32) u = offlineUuid(n);
            uuid = u;
            skin = s;
            cape = c;
            slim = sl;
        }

        private static String offlineUuid(String n) {
            try {
                byte[] d = MessageDigest.getInstance("MD5").digest(("OfflinePlayer:" + n).getBytes("UTF-8"));
                d[6] = (byte) ((d[6] & 0x0f) | 0x30);
                d[8] = (byte) ((d[8] & 0x3f) | 0x80);
                StringBuilder sb = new StringBuilder();
                for (byte b : d) sb.append(String.format("%02x", b));
                return sb.toString();
            } catch (Exception e) {
                return "00000000000000000000000000000000";
            }
        }

        private void acceptLoop() {
            while (!socket.isClosed()) {
                try {
                    final Socket s = socket.accept();
                    Thread t = new Thread(new Runnable() {
                        public void run() { handle(s); }
                    }, "mj-offline-skin-conn");
                    t.setDaemon(true);
                    t.start();
                } catch (IOException e) {
                    return;
                }
            }
        }

        private void handle(Socket s) {
            try {
                s.setSoTimeout(15000);
                InputStream in = s.getInputStream();
                String line = readLine(in);
                if (line == null) return;
                String[] rl = line.split(" ");
                String method = rl[0], target = rl.length > 1 ? rl[1] : "/";
                int len = 0;
                String h;
                while ((h = readLine(in)) != null && h.length() > 0) {
                    if (h.toLowerCase(Locale.ROOT).startsWith("content-length:")) {
                        len = Integer.parseInt(h.substring(15).trim());
                    }
                }
                byte[] body = new byte[Math.min(len, 1 << 20)];
                int off = 0;
                while (off < body.length) {
                    int r = in.read(body, off, body.length - off);
                    if (r < 0) break;
                    off += r;
                }
                String path = target.contains("?") ? target.substring(0, target.indexOf('?')) : target;
                respond(s.getOutputStream(), method, path, new String(body, 0, off, "UTF-8"));
            } catch (Throwable t) {
                android.util.Log.w(TAG, "request failed", t);
            } finally {
                try { s.close(); } catch (IOException ignored) { }
            }
        }

        private String readLine(InputStream in) throws IOException {
            StringBuilder sb = new StringBuilder();
            int c;
            while ((c = in.read()) >= 0) {
                if (c == '\n') break;
                if (c != '\r') sb.append((char) c);
            }
            if (c < 0 && sb.length() == 0) return null;
            return sb.toString();
        }

        private void send(OutputStream o, int code, String type, byte[] data, boolean head) throws IOException {
            String status = code == 200 ? "OK" : code == 204 ? "No Content" : "Not Found";
            String hdr = "HTTP/1.1 " + code + " " + status + "\r\nContent-Type: " + type
                    + "\r\nContent-Length: " + (data == null ? 0 : data.length)
                    + "\r\nConnection: close\r\n\r\n";
            o.write(hdr.getBytes("UTF-8"));
            if (data != null && !head) o.write(data);
            o.flush();
        }

        private void json(OutputStream o, String method, Object j) throws IOException {
            send(o, 200, "application/json; charset=utf-8", j.toString().getBytes("UTF-8"), "HEAD".equals(method));
        }

        private void respond(OutputStream o, String method, String path, String body) throws Exception {
            boolean head = "HEAD".equals(method);
            if (path.equals("/") || path.isEmpty()) {
                JSONObject meta = new JSONObject();
                meta.put("serverName", "MJ Launcher Offline");
                meta.put("implementationName", "mj-offline-skin");
                meta.put("implementationVersion", "1.0");
                JSONObject r = new JSONObject();
                r.put("meta", meta);
                r.put("skinDomains", new JSONArray().put("127.0.0.1").put("localhost"));
                r.put("signaturePublickey", pem());
                json(o, method, r);
            } else if (path.startsWith("/textures/")) {
                File f = findTexture(path.substring(10));
                if (f == null) {
                    send(o, 404, "text/plain", "not found".getBytes("UTF-8"), head);
                } else {
                    send(o, 200, "image/png", readAll(f), head);
                }
            } else if (path.startsWith("/sessionserver/session/minecraft/profile/")
                    || path.equals("/sessionserver/session/minecraft/hasJoined")) {
                json(o, method, profile());
            } else if (path.equals("/sessionserver/session/minecraft/join")) {
                send(o, 204, "text/plain", null, head);
            } else if (path.equals("/api/profiles/minecraft")) {
                JSONArray out = new JSONArray();
                try {
                    JSONArray names = new JSONArray(body);
                    for (int i = 0; i < names.length(); i++) {
                        if (name.equalsIgnoreCase(names.getString(i))) {
                            out.put(new JSONObject().put("id", uuid).put("name", name));
                        }
                    }
                } catch (Throwable ignored) {
                }
                json(o, method, out);
            } else if (path.equals("/minecraftservices/publickeys")) {
                JSONObject r = new JSONObject();
                r.put("profilePropertyKeys", new JSONArray().put(new JSONObject()
                        .put("publicKey", Base64.encodeToString(pub.getEncoded(), Base64.NO_WRAP))));
                r.put("playerCertificateKeys", new JSONArray());
                json(o, method, r);
            } else if (path.equals("/minecraftservices/player/attributes")) {
                JSONObject p = new JSONObject();
                p.put("onlineChat", new JSONObject().put("enabled", true));
                p.put("multiplayerServer", new JSONObject().put("enabled", true));
                p.put("multiplayerRealms", new JSONObject().put("enabled", false));
                p.put("telemetry", new JSONObject().put("enabled", false));
                JSONObject r = new JSONObject();
                r.put("privileges", p);
                r.put("profanityFilterPreferences", new JSONObject().put("profanityFilterOn", false));
                r.put("banStatus", new JSONObject().put("bannedScopes", new JSONObject()));
                json(o, method, r);
            } else {
                send(o, 404, "application/json", "{\"error\":\"NotFound\"}".getBytes("UTF-8"), head);
            }
        }

        private String pem() {
            String b = Base64.encodeToString(pub.getEncoded(), Base64.NO_WRAP);
            StringBuilder sb = new StringBuilder("-----BEGIN PUBLIC KEY-----\n");
            for (int i = 0; i < b.length(); i += 64) sb.append(b, i, Math.min(b.length(), i + 64)).append('\n');
            return sb.append("-----END PUBLIC KEY-----\n").toString();
        }

        private File findTexture(String hash) {
            try {
                File s = skin, c = cape;
                if (s != null && sha(s).equals(hash)) return s;
                if (c != null && sha(c).equals(hash)) return c;
            } catch (Exception ignored) {
            }
            return null;
        }

        private JSONObject profile() throws Exception {
            JSONObject textures = new JSONObject();
            File s = skin, c = cape;
            String base = "http://127.0.0.1:" + port + "/textures/";
            if (s != null) {
                JSONObject t = new JSONObject().put("url", base + sha(s));
                if (slim) t.put("metadata", new JSONObject().put("model", "slim"));
                textures.put("SKIN", t);
            }
            if (c != null) textures.put("CAPE", new JSONObject().put("url", base + sha(c)));
            JSONObject payload = new JSONObject();
            payload.put("timestamp", System.currentTimeMillis());
            payload.put("profileId", uuid);
            payload.put("profileName", name);
            payload.put("textures", textures);
            String value = Base64.encodeToString(payload.toString().getBytes("UTF-8"), Base64.NO_WRAP);
            Signature sig = Signature.getInstance("SHA1withRSA");
            sig.initSign(priv);
            sig.update(value.getBytes("UTF-8"));
            JSONObject prop = new JSONObject().put("name", "textures").put("value", value)
                    .put("signature", Base64.encodeToString(sig.sign(), Base64.NO_WRAP));
            return new JSONObject().put("id", uuid).put("name", name).put("properties", new JSONArray().put(prop));
        }

        private static String sha(File f) throws Exception {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] d = md.digest(readAll(f));
            StringBuilder sb = new StringBuilder();
            for (byte b : d) sb.append(String.format("%02x", b));
            return sb.toString();
        }

        private static byte[] readAll(File f) throws IOException {
            FileInputStream in = new FileInputStream(f);
            try {
                ByteArrayOutputStream out = new ByteArrayOutputStream();
                byte[] buf = new byte[8192];
                int r;
                while ((r = in.read(buf)) > 0) out.write(buf, 0, r);
                return out.toByteArray();
            } finally {
                in.close();
            }
        }
    }

    static void copy(InputStream in, File dst) throws IOException {
        FileOutputStream out = new FileOutputStream(dst);
        try {
            byte[] buf = new byte[8192];
            int r;
            while ((r = in.read(buf)) > 0) out.write(buf, 0, r);
        } finally {
            out.close();
        }
    }
}
