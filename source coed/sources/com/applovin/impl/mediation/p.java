package com.applovin.impl.mediation;

import com.applovin.impl.a3;
import com.applovin.impl.n8;
import com.applovin.impl.u4;
import com.applovin.sdk.AppLovinPostbackListener;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p implements u4.a, u4.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f7582a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7583b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7584c;

    public /* synthetic */ p(Object obj, Object obj2, Object obj3) {
        this.f7582a = obj;
        this.f7583b = obj2;
        this.f7584c = obj3;
    }

    @Override // com.applovin.impl.u4.a
    public void a(Object obj) {
        ((MediationServiceImpl) this.f7582a).a((a3) this.f7583b, (com.applovin.impl.mediation.ads.a.InterfaceC0070a) this.f7584c, (String) obj);
    }

    @Override // com.applovin.impl.u4.b
    public void a(boolean z10, Object obj, Object obj2) {
        ((n8) this.f7582a).a((AppLovinPostbackListener) this.f7583b, (String) this.f7584c, z10, (String) obj, (String) obj2);
    }
}
