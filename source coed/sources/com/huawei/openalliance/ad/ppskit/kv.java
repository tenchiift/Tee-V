package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.ads.adsrec.bean.RelationScore;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class kv extends kt {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16457a = "FatCodeInjector";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f16458b;

    public kv(Context context) {
        this.f16458b = context;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kt
    public List<RelationScore> a(Context context, String str) {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kt
    public void a() {
    }

    @Override // com.huawei.openalliance.ad.ppskit.kt
    public void a(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.kv.1
            @Override // java.lang.Runnable
            public void run() {
                if (com.huawei.openalliance.ad.ppskit.handlers.af.a(kv.this.f16458b).ce(str)) {
                    kr krVarA = com.huawei.openalliance.ad.ppskit.handlers.an.a(kv.this.f16458b);
                    if (com.huawei.openalliance.ad.ppskit.utils.ay.d() - krVarA.a() <= com.huawei.openalliance.ad.ppskit.constant.aw.bv) {
                        return;
                    }
                    krVarA.a(com.huawei.openalliance.ad.ppskit.utils.ay.d());
                    lw.a(kv.f16457a, "asyn query user tag");
                    try {
                        lc.a(kv.this.f16458b).a(fc.L, null, new lf<String>() { // from class: com.huawei.openalliance.ad.ppskit.kv.1.1
                            @Override // com.huawei.openalliance.ad.ppskit.lf
                            public void a(String str2, lb<String> lbVar) {
                                if (lbVar == null || lbVar.b() != 200) {
                                    return;
                                }
                                lw.a(kv.f16457a, "asyn query user tag success");
                                com.huawei.openalliance.ad.ppskit.handlers.an.a(kv.this.f16458b).a((String) lbVar.a());
                            }
                        }, String.class);
                    } catch (Throwable th2) {
                        lw.c(kv.f16457a, "asyn query user tag failed: %s", th2.getClass().getSimpleName());
                    }
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.kt
    public boolean a(long j) {
        return com.huawei.openalliance.ad.ppskit.utils.ah.q(this.f16458b, j);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kt
    public void b() {
    }

    @Override // com.huawei.openalliance.ad.ppskit.kt
    public void b(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.kv.2
            @Override // java.lang.Runnable
            public void run() {
                if (com.huawei.openalliance.ad.ppskit.handlers.af.a(kv.this.f16458b).cf(str)) {
                    ju juVarA = com.huawei.openalliance.ad.ppskit.handlers.g.a(kv.this.f16458b);
                    if (com.huawei.openalliance.ad.ppskit.utils.ay.d() - juVarA.a() <= com.huawei.openalliance.ad.ppskit.constant.aw.bv) {
                        return;
                    }
                    juVarA.a(com.huawei.openalliance.ad.ppskit.utils.ay.d());
                    lw.a(kv.f16457a, "asyn query aud id");
                    try {
                        lc.a(kv.this.f16458b).a(fc.M, null, new lf<String>() { // from class: com.huawei.openalliance.ad.ppskit.kv.2.1
                            @Override // com.huawei.openalliance.ad.ppskit.lf
                            public void a(String str2, lb<String> lbVar) {
                                if (lbVar == null || lbVar.b() != 200) {
                                    return;
                                }
                                lw.a(kv.f16457a, "asyn query aud id success");
                                com.huawei.openalliance.ad.ppskit.handlers.g.a(kv.this.f16458b).a((String) lbVar.a());
                            }
                        }, String.class);
                    } catch (Throwable th2) {
                        lw.c(kv.f16457a, "asyn query aud id failed: %s", th2.getClass().getSimpleName());
                    }
                }
            }
        });
    }
}
