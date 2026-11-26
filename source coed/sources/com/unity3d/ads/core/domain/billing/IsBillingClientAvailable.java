package com.unity3d.ads.core.domain.billing;

import cc.k;

/* JADX INFO: loaded from: classes3.dex */
public final class IsBillingClientAvailable {
    public final boolean invoke() {
        Object aVar;
        try {
            aVar = Class.forName("com.android.billingclient.api.BillingClient");
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        return !(aVar instanceof k.a);
    }
}
