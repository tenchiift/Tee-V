package com.huawei.openalliance.ad.ppskit.download;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.io.Closeable;
import java.io.InputStream;

/* JADX INFO: loaded from: classes3.dex */
public abstract class f implements Closeable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected static final int f15404a = 10000;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15405b = "DownloadNetworkConnection";

    public static f a(Context context, String str, long j) {
        if (dh.o(context)) {
            throw new IllegalStateException("cannot connect network in oobe");
        }
        try {
            lw.b(f15405b, "create OkHttpNetworkConnection");
            return new r(str, j);
        } catch (Throwable unused) {
            lw.b(f15405b, "create HttpUrlNetworkConnection");
            return new m(str, j);
        }
    }

    public abstract InputStream a();

    public abstract String a(String str);

    public abstract int b();

    public abstract int c();
}
