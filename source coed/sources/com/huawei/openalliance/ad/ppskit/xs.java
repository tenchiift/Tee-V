package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class xs {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static volatile com.huawei.openalliance.ad.ppskit.utils.be f20211a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f20212b = new byte[0];

    public static com.huawei.openalliance.ad.ppskit.utils.be a() {
        com.huawei.openalliance.ad.ppskit.utils.be beVar;
        if (f20211a != null) {
            return f20211a;
        }
        synchronized (f20212b) {
            try {
                if (f20211a == null) {
                    f20211a = new xq();
                }
                beVar = f20211a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return beVar;
    }

    public static void a(com.huawei.openalliance.ad.ppskit.utils.be beVar) {
        synchronized (f20212b) {
            f20211a = beVar;
        }
    }
}
