package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.AdSessionConfiguration;

/* JADX INFO: loaded from: classes3.dex */
public class qj implements qq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static boolean f17384a = qf.a("com.iab.omid.library.huawei.adsession.AdSessionConfiguration");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17385b = "AdSessionConfiguration";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private AdSessionConfiguration f17386c;

    private qj(qm qmVar, qr qrVar, qs qsVar, qs qsVar2, boolean z10) {
        this.f17386c = null;
        if (qm.a() && qr.a() && qs.a()) {
            this.f17386c = AdSessionConfiguration.createAdSessionConfiguration(qm.a(qmVar), qr.a(qrVar), qs.a(qsVar), qs.a(qsVar2), z10);
        }
    }

    public static qj a(qm qmVar, qr qrVar, qs qsVar, qs qsVar2, boolean z10) {
        if (f17384a) {
            return new qj(qmVar, qrVar, qsVar, qsVar2, z10);
        }
        return null;
    }

    public static boolean a() {
        return f17384a;
    }

    public AdSessionConfiguration b() {
        return this.f17386c;
    }
}
