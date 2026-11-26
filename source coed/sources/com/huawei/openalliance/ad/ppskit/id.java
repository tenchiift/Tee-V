package com.huawei.openalliance.ad.ppskit;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public final class id extends Cif {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16121b = "BFE.DbHelper";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static id f16122c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f16123d = new byte[0];

    private id(Context context) {
        super(context, ii.f16136c, null, 1);
    }

    public static id a(Context context) {
        id idVar;
        synchronized (f16123d) {
            try {
                if (f16122c == null) {
                    f16122c = new id(com.huawei.openalliance.ad.ppskit.utils.ah.f(context.getApplicationContext()));
                }
                Cif.f16125a.incrementAndGet();
                idVar = f16122c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return idVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.Cif
    public String a() {
        return f16121b;
    }

    @Override // com.huawei.openalliance.ad.ppskit.Cif
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public ie c() {
        return new ie(this);
    }
}
