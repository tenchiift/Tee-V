package com.applovin.impl;

import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public abstract class m2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static boolean f7134a;

    public static void a() {
        f7134a = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(com.applovin.impl.sdk.l lVar) {
        if (f7134a) {
            return;
        }
        lVar.E().a(f2.f6567b1, "no_ads_loaded");
    }

    public static void b(com.applovin.impl.sdk.l lVar) {
        Long l10 = (Long) lVar.a(t3.f8655z8);
        if (l10.longValue() <= 0) {
            return;
        }
        lVar.s0().a(new u6(lVar, true, "submitIntegrationErrorReport", new androidx.mediarouter.media.b0(lVar, 1)), f6.b.OTHER, TimeUnit.SECONDS.toMillis(l10.longValue()));
    }
}
