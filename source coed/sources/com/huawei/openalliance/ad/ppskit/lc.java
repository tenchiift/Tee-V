package com.huawei.openalliance.ad.ppskit;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public class lc extends le {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f16513d = "HmsApiServiceManager";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static lc f16514e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f16515f = new byte[0];

    private lc(Context context) {
        super(context);
    }

    public static lc a(Context context) {
        lc lcVar;
        synchronized (f16515f) {
            try {
                if (f16514e == null) {
                    f16514e = new lc(context);
                }
                lcVar = f16514e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return lcVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.le, com.huawei.openalliance.ad.ppskit.la
    public String a() {
        return f16513d;
    }

    @Override // com.huawei.openalliance.ad.ppskit.le, com.huawei.openalliance.ad.ppskit.la
    public String c() {
        return com.huawei.openalliance.ad.ppskit.utils.n.c(this.f16493b);
    }
}
