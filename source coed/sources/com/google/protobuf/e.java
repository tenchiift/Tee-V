package com.google.protobuf;

import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import java.lang.ref.SoftReference;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ThreadLocal<SoftReference<byte[]>> f12482a = new ThreadLocal<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Class<?> f12483b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final long f12484c;

    /* JADX WARN: Code duplicated, block: B:12:0x0024  */
    static {
        Class<?> cls;
        long jN;
        try {
            cls = Class.forName("java.io.FileOutputStream");
        } catch (ClassNotFoundException unused) {
            cls = null;
        }
        f12483b = cls;
        if (cls != null) {
            try {
                if (x0.f12608e) {
                    jN = x0.f12606c.n(cls.getDeclaredField(LocalChannelInfo.KEY_CHANNEL));
                } else {
                    jN = -1;
                }
            } catch (Throwable unused2) {
            }
        } else {
            jN = -1;
        }
        f12484c = jN;
    }
}
