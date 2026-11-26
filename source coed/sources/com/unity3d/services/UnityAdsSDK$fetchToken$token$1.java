package com.unity3d.services;

import cc.l;
import cc.r;
import com.unity3d.ads.core.domain.GetHeaderBiddingToken;
import com.unity3d.ads.core.domain.TokenNumberProvider;
import gc.d;
import hc.a;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.UnityAdsSDK$fetchToken$token$1", f = "UnityAdsSDK.kt", l = {220}, m = "invokeSuspend")
public final class UnityAdsSDK$fetchToken$token$1 extends i implements p<c0, d<? super String>, Object> {
    final /* synthetic */ cc.e<GetHeaderBiddingToken> $getHeaderBiddingToken$delegate;
    final /* synthetic */ cc.e<TokenNumberProvider> $tokenNumberProvider$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public UnityAdsSDK$fetchToken$token$1(cc.e<? extends GetHeaderBiddingToken> eVar, cc.e<? extends TokenNumberProvider> eVar2, d<? super UnityAdsSDK$fetchToken$token$1> dVar) {
        super(2, dVar);
        this.$getHeaderBiddingToken$delegate = eVar;
        this.$tokenNumberProvider$delegate = eVar2;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new UnityAdsSDK$fetchToken$token$1(this.$getHeaderBiddingToken$delegate, this.$tokenNumberProvider$delegate, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super String> dVar) {
        return ((UnityAdsSDK$fetchToken$token$1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.label;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            return obj;
        }
        l.a(obj);
        GetHeaderBiddingToken getHeaderBiddingTokenFetchToken$lambda$16 = UnityAdsSDK.fetchToken$lambda$16(this.$getHeaderBiddingToken$delegate);
        int iInvoke = UnityAdsSDK.fetchToken$lambda$15(this.$tokenNumberProvider$delegate).invoke();
        this.label = 1;
        Object objInvoke$default = GetHeaderBiddingToken.DefaultImpls.invoke$default(getHeaderBiddingTokenFetchToken$lambda$16, iInvoke, null, this, 2, null);
        a aVar = a.f23978a;
        return objInvoke$default == aVar ? aVar : objInvoke$default;
    }
}
