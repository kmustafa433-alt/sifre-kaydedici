package com.sifrekaydedici.app;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.hardware.biometrics.BiometricManager;
import android.hardware.biometrics.BiometricPrompt;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.PersistableBundle;
import android.provider.MediaStore;
import android.security.keystore.KeyGenParameterSpec;
import android.security.keystore.KeyPermanentlyInvalidatedException;
import android.security.keystore.KeyProperties;
import android.util.Base64;
import android.view.Window;
import android.webkit.JavascriptInterface;
import android.webkit.WebSettings;
import android.webkit.WebView;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.KeyStore;

import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;

public class MainActivity extends Activity {
    static final int NATIVE_VERSION = 5;
    static final String KEY_ALIAS = "sk_bio_key";
    static final int REQ_PICK = 41;
    static final String[] ALLOWED = {
        "https://raw.githubusercontent.com/kmustafa433-alt/sifre-kaydedici/",
        "https://cdn.jsdelivr.net/gh/kmustafa433-alt/sifre-kaydedici"
    };

    WebView web;
    Handler ui;
    SharedPreferences prefs;
    CancellationSignal bioCancel;
    Runnable clipClear;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        ui = new Handler(Looper.getMainLooper());
        prefs = getSharedPreferences("sk", Context.MODE_PRIVATE);
        Window w = getWindow();
        w.setFlags(0x2000, 0x2000); // FLAG_SECURE
        int bg = 0xff0f1115;
        w.setStatusBarColor(bg);
        w.setNavigationBarColor(bg);
        web = new WebView(this);
        web.setBackgroundColor(bg);
        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setAllowFileAccess(true);
        s.setTextZoom(100);
        web.addJavascriptInterface(new Bridge(), "Native");
        web.loadUrl("file:///android_asset/index.html");
        setContentView(web);
    }

    @Override
    public void onBackPressed() {
        if (web != null && web.canGoBack()) web.goBack();
        else super.onBackPressed();
    }

    @Override
    protected void onStop() {
        super.onStop();
        if (web != null) web.evaluateJavascript("window.onAppHide&&onAppHide()", null);
    }

    @Override
    protected void onStart() {
        super.onStart();
        if (web != null) web.evaluateJavascript("window.onAppShow&&onAppShow()", null);
    }

    void cb(final String id, final String data) {
        final String code = "window.__nativeCb&&__nativeCb(" + JSONObject.quote(id) + "," + JSONObject.quote(data) + ")";
        ui.post(new Runnable() {
            public void run() {
                if (web != null) web.evaluateJavascript(code, null);
            }
        });
    }

    /* ---------- biyometrik ---------- */
    boolean bioSupported() {
        if (Build.VERSION.SDK_INT < 29) return false;
        BiometricManager bm = (BiometricManager) getSystemService(Context.BIOMETRIC_SERVICE);
        if (bm == null) return false;
        if (Build.VERSION.SDK_INT >= 30)
            return bm.canAuthenticate(BiometricManager.Authenticators.BIOMETRIC_STRONG) == BiometricManager.BIOMETRIC_SUCCESS;
        return bm.canAuthenticate() == BiometricManager.BIOMETRIC_SUCCESS;
    }

    SecretKey getKey(boolean create) throws Exception {
        KeyStore ks = KeyStore.getInstance("AndroidKeyStore");
        ks.load(null);
        if (ks.containsAlias(KEY_ALIAS)) {
            if (!create) return (SecretKey) ks.getKey(KEY_ALIAS, null);
            ks.deleteEntry(KEY_ALIAS);
        } else if (!create) return null;
        KeyGenParameterSpec.Builder kb = new KeyGenParameterSpec.Builder(KEY_ALIAS,
                KeyProperties.PURPOSE_ENCRYPT | KeyProperties.PURPOSE_DECRYPT)
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                .setKeySize(256)
                .setUserAuthenticationRequired(true)
                .setInvalidatedByBiometricEnrollment(true);
        if (Build.VERSION.SDK_INT >= 30)
            kb.setUserAuthenticationParameters(0, KeyProperties.AUTH_BIOMETRIC_STRONG);
        KeyGenerator kg = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore");
        kg.init(kb.build());
        return kg.generateKey();
    }

    void clearBio() {
        prefs.edit().remove("bio_ct").remove("bio_iv").apply();
        try {
            KeyStore ks = KeyStore.getInstance("AndroidKeyStore");
            ks.load(null);
            if (ks.containsAlias(KEY_ALIAS)) ks.deleteEntry(KEY_ALIAS);
        } catch (Exception e) { /* yok say */ }
    }

    void prompt(final Cipher cipher, final String subtitle, final BioDone done) {
        BiometricPrompt bp = new BiometricPrompt.Builder(this)
                .setTitle("Şifre Kaydedici")
                .setSubtitle(subtitle)
                .setNegativeButton("Ana şifreyi kullan", getMainExecutor(), new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int which) {
                        done.fail("cancel");
                    }
                })
                .build();
        bioCancel = new CancellationSignal();
        bp.authenticate(new BiometricPrompt.CryptoObject(cipher), bioCancel, getMainExecutor(),
                new BiometricPrompt.AuthenticationCallback() {
                    @Override
                    public void onAuthenticationSucceeded(BiometricPrompt.AuthenticationResult r) {
                        try {
                            done.ok(r.getCryptoObject().getCipher());
                        } catch (Exception e) {
                            done.fail(String.valueOf(e.getMessage()));
                        }
                    }

                    @Override
                    public void onAuthenticationError(int code, CharSequence msg) {
                        done.fail(code == BiometricPrompt.BIOMETRIC_ERROR_USER_CANCELED || code == BiometricPrompt.BIOMETRIC_ERROR_CANCELED ? "cancel" : String.valueOf(msg));
                    }
                });
    }

    interface BioDone {
        void ok(Cipher c) throws Exception;
        void fail(String why);
    }

    /* ---------- dosya ---------- */
    boolean writeDownload(String name, String content) throws Exception {
        byte[] data = content.getBytes("UTF-8");
        if (Build.VERSION.SDK_INT >= 29) {
            ContentResolver cr = getContentResolver();
            Uri coll = MediaStore.Downloads.EXTERNAL_CONTENT_URI;
            String rel = Environment.DIRECTORY_DOWNLOADS + "/SifreKaydedici/";
            Uri target = null;
            Cursor c = cr.query(coll, new String[]{MediaStore.MediaColumns._ID},
                    MediaStore.MediaColumns.DISPLAY_NAME + "=? AND " + MediaStore.MediaColumns.RELATIVE_PATH + "=?",
                    new String[]{name, rel}, null);
            if (c != null) {
                if (c.moveToFirst()) target = Uri.withAppendedPath(coll, String.valueOf(c.getLong(0)));
                c.close();
            }
            if (target == null) {
                ContentValues v = new ContentValues();
                v.put(MediaStore.MediaColumns.DISPLAY_NAME, name);
                v.put(MediaStore.MediaColumns.MIME_TYPE, "text/plain");
                v.put(MediaStore.MediaColumns.RELATIVE_PATH, rel);
                target = cr.insert(coll, v);
            }
            if (target == null) return false;
            OutputStream os = cr.openOutputStream(target, "wt");
            if (os == null) return false;
            os.write(data);
            os.close();
            return true;
        } else {
            File dir = new File(getExternalFilesDir(null), "SifreKaydedici");
            dir.mkdirs();
            FileOutputStream fo = new FileOutputStream(new File(dir, name));
            fo.write(data);
            fo.close();
            return true;
        }
    }

    static String readAll(InputStream in) throws Exception {
        ByteArrayOutputStream bo = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) > 0) bo.write(buf, 0, n);
        in.close();
        return new String(bo.toByteArray(), "UTF-8");
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        super.onActivityResult(req, res, data);
        if (req != REQ_PICK) return;
        if (res != RESULT_OK || data == null || data.getData() == null) {
            cb("pickFile", "err:cancel");
            return;
        }
        try {
            InputStream in = getContentResolver().openInputStream(data.getData());
            String t = readAll(in);
            if (t.length() > 20000000) throw new Exception("Dosya çok büyük");
            cb("pickFile", "ok:" + t);
        } catch (Exception e) {
            cb("pickFile", "err:" + e.getMessage());
        }
    }

    /* ---------- JS köprüsü ---------- */
    public class Bridge {
        @JavascriptInterface
        public int version() { return NATIVE_VERSION; }

        @JavascriptInterface
        public void setBars(final String hex, final boolean light) {
            ui.post(new Runnable() {
                public void run() {
                    try {
                        int c = android.graphics.Color.parseColor(hex);
                        Window w = getWindow();
                        w.setStatusBarColor(c);
                        w.setNavigationBarColor(c);
                        if (web != null) web.setBackgroundColor(c);
                        int f = 0;
                        if (light) {
                            f |= 0x2000;
                            if (Build.VERSION.SDK_INT >= 26) f |= 0x10;
                        }
                        w.getDecorView().setSystemUiVisibility(f);
                    } catch (Exception e) { /* yok say */ }
                }
            });
        }

        @JavascriptInterface
        public boolean bioAvailable() {
            try { return bioSupported(); } catch (Exception e) { return false; }
        }

        @JavascriptInterface
        public boolean bioEnrolled() { return prefs.contains("bio_ct"); }

        @JavascriptInterface
        public void bioClear() { clearBio(); }

        @JavascriptInterface
        public void bioEnroll(final String pw) {
            ui.post(new Runnable() {
                public void run() {
                    try {
                        SecretKey k = getKey(true);
                        Cipher c = Cipher.getInstance("AES/GCM/NoPadding");
                        c.init(Cipher.ENCRYPT_MODE, k);
                        prompt(c, "Parmak iziyle açmayı etkinleştir", new BioDone() {
                            public void ok(Cipher ci) throws Exception {
                                byte[] ct = ci.doFinal(pw.getBytes("UTF-8"));
                                prefs.edit()
                                        .putString("bio_ct", Base64.encodeToString(ct, Base64.NO_WRAP))
                                        .putString("bio_iv", Base64.encodeToString(ci.getIV(), Base64.NO_WRAP))
                                        .apply();
                                cb("bioEnroll", "ok");
                            }
                            public void fail(String why) {
                                clearBio();
                                cb("bioEnroll", "err:" + why);
                            }
                        });
                    } catch (Exception e) {
                        clearBio();
                        cb("bioEnroll", "err:" + e.getMessage());
                    }
                }
            });
        }

        @JavascriptInterface
        public void bioUnlock() {
            ui.post(new Runnable() {
                public void run() {
                    try {
                        SecretKey k = getKey(false);
                        String ct = prefs.getString("bio_ct", null), iv = prefs.getString("bio_iv", null);
                        if (k == null || ct == null || iv == null) {
                            clearBio();
                            cb("bioUnlock", "err:invalid");
                            return;
                        }
                        final byte[] ctb = Base64.decode(ct, Base64.NO_WRAP);
                        Cipher c = Cipher.getInstance("AES/GCM/NoPadding");
                        try {
                            c.init(Cipher.DECRYPT_MODE, k, new GCMParameterSpec(128, Base64.decode(iv, Base64.NO_WRAP)));
                        } catch (KeyPermanentlyInvalidatedException ex) {
                            clearBio();
                            cb("bioUnlock", "err:invalid");
                            return;
                        }
                        prompt(c, "Kasayı açmak için parmak izini okut", new BioDone() {
                            public void ok(Cipher ci) throws Exception {
                                cb("bioUnlock", "ok:" + new String(ci.doFinal(ctb), "UTF-8"));
                            }
                            public void fail(String why) {
                                cb("bioUnlock", "err:" + why);
                            }
                        });
                    } catch (Exception e) {
                        cb("bioUnlock", "err:" + e.getMessage());
                    }
                }
            });
        }

        @JavascriptInterface
        public void copySecret(final String text, final int clearSec) {
            ui.post(new Runnable() {
                public void run() {
                    final ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
                    if (cm == null) return;
                    ClipData cd = ClipData.newPlainText("Şifre Kaydedici", text);
                    PersistableBundle ex = new PersistableBundle();
                    ex.putBoolean("android.content.extra.IS_SENSITIVE", true);
                    cd.getDescription().setExtras(ex);
                    cm.setPrimaryClip(cd);
                    if (clipClear != null) ui.removeCallbacks(clipClear);
                    if (clearSec > 0) {
                        clipClear = new Runnable() {
                            public void run() {
                                try {
                                    ClipData cur = cm.getPrimaryClip();
                                    if (cur == null || cur.getItemCount() == 0 || cur.getItemAt(0).getText() == null
                                            || text.equals(cur.getItemAt(0).getText().toString())) {
                                        if (Build.VERSION.SDK_INT >= 28) cm.clearPrimaryClip();
                                        else cm.setPrimaryClip(ClipData.newPlainText("", ""));
                                    }
                                } catch (Exception e) {
                                    if (Build.VERSION.SDK_INT >= 28) cm.clearPrimaryClip();
                                }
                            }
                        };
                        ui.postDelayed(clipClear, clearSec * 1000L);
                    }
                }
            });
        }

        @JavascriptInterface
        public boolean saveFile(String name, String content) {
            try {
                name = name.replaceAll("[^A-Za-z0-9._-]", "_");
                return writeDownload(name, content);
            } catch (Exception e) {
                return false;
            }
        }

        @JavascriptInterface
        public void pickFile() {
            ui.post(new Runnable() {
                public void run() {
                    try {
                        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
                        i.addCategory(Intent.CATEGORY_OPENABLE);
                        i.setType("*/*");
                        startActivityForResult(i, REQ_PICK);
                    } catch (Exception e) {
                        cb("pickFile", "err:" + e.getMessage());
                    }
                }
            });
        }

        @JavascriptInterface
        public void httpGet(final String url, final String id) {
            boolean ok = false;
            for (String a : ALLOWED) if (url.startsWith(a)) ok = true;
            if (!ok) {
                cb(id, "err:forbidden");
                return;
            }
            new Thread(new Runnable() {
                public void run() {
                    try {
                        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
                        c.setConnectTimeout(15000);
                        c.setReadTimeout(30000);
                        c.setUseCaches(false);
                        int code = c.getResponseCode();
                        if (code != 200) throw new Exception("HTTP " + code);
                        cb(id, "ok:" + readAll(c.getInputStream()));
                    } catch (Exception e) {
                        cb(id, "err:" + e.getMessage());
                    }
                }
            }).start();
        }
    }
}
