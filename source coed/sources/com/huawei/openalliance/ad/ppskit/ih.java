package com.huawei.openalliance.ad.ppskit;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public final class ih extends Cif {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16131b = "AdsCore.DbHelper";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static ih f16132c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f16133d = new byte[0];

    private ih(Context context) {
        super(context, ii.f16134a, null, 75);
    }

    public static ih a(Context context) {
        ih ihVar;
        synchronized (f16133d) {
            try {
                if (f16132c == null) {
                    new com.huawei.openalliance.ad.ppskit.handlers.q(context).b(ii.f16134a);
                    f16132c = new ih(com.huawei.openalliance.ad.ppskit.utils.ah.f(context.getApplicationContext()));
                }
                Cif.f16125a.incrementAndGet();
                ihVar = f16132c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ihVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.Cif
    public String a() {
        return f16131b;
    }

    @Override // com.huawei.openalliance.ad.ppskit.Cif
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public il c() {
        return new il(this);
    }
}
