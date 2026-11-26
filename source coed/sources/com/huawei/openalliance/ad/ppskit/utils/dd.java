package com.huawei.openalliance.ad.ppskit.utils;

import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;

/* JADX INFO: loaded from: classes3.dex */
public abstract class dd {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f18604a = "StreamUtil";

    public static String a() {
        return "2595416ae5a59e7c7c1ff6dc4f42f4865be7133d82facbb82283010de705308b";
    }

    public static String a(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[2048];
        while (true) {
            int i10 = inputStream.read(bArr);
            if (-1 == i10) {
                return byteArrayOutputStream.toString("UTF-8");
            }
            byteArrayOutputStream.write(bArr, 0, i10);
        }
    }

    public static void a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (Throwable th2) {
                Log.w(f18604a, "close Throwable:".concat(th2.getClass().getSimpleName()));
            }
        }
    }

    public static void a(HttpURLConnection httpURLConnection) {
        if (httpURLConnection != null) {
            try {
                httpURLConnection.disconnect();
            } catch (Throwable th2) {
                Log.w(f18604a, "close HttpURLConnection Exception:".concat(th2.getClass().getSimpleName()));
            }
        }
    }
}
