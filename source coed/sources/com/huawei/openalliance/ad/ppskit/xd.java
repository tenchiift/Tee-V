package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class xd {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static volatile xc f20136a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f20137b = new byte[0];

    public static xc a() {
        xc xcVar;
        if (f20136a != null) {
            return f20136a;
        }
        synchronized (f20137b) {
            try {
                if (f20136a == null) {
                    f20136a = new xa();
                }
                xcVar = f20136a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return xcVar;
    }

    public static void a(xc xcVar) {
        synchronized (f20137b) {
            f20136a = xcVar;
        }
    }
}
