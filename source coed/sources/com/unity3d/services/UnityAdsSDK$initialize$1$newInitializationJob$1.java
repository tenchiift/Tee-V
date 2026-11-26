package com.unity3d.services;

import cc.r;
import com.unity3d.ads.core.configuration.AlternativeFlowReader;
import com.unity3d.ads.core.domain.InitializeBoldSDK;
import com.unity3d.services.core.domain.task.InitializeSDK;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.UnityAdsSDK$initialize$1$newInitializationJob$1", f = "UnityAdsSDK.kt", l = {128, 134}, m = "invokeSuspend")
public final class UnityAdsSDK$initialize$1$newInitializationJob$1 extends i implements p<c0, d<? super r>, Object> {
    final /* synthetic */ cc.e<AlternativeFlowReader> $alternativeFlowReader$delegate;
    final /* synthetic */ String $gameId;
    final /* synthetic */ c0 $initScope;
    final /* synthetic */ cc.e<InitializeBoldSDK> $initializeBoldSDK$delegate;
    final /* synthetic */ cc.e<InitializeSDK> $initializeSDK$delegate;
    final /* synthetic */ String $source;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public UnityAdsSDK$initialize$1$newInitializationJob$1(String str, String str2, c0 c0Var, cc.e<? extends AlternativeFlowReader> eVar, cc.e<? extends InitializeBoldSDK> eVar2, cc.e<InitializeSDK> eVar3, d<? super UnityAdsSDK$initialize$1$newInitializationJob$1> dVar) {
        super(2, dVar);
        this.$source = str;
        this.$gameId = str2;
        this.$initScope = c0Var;
        this.$alternativeFlowReader$delegate = eVar;
        this.$initializeBoldSDK$delegate = eVar2;
        this.$initializeSDK$delegate = eVar3;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new UnityAdsSDK$initialize$1$newInitializationJob$1(this.$source, this.$gameId, this.$initScope, this.$alternativeFlowReader$delegate, this.$initializeBoldSDK$delegate, this.$initializeSDK$delegate, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super r> dVar) {
        return ((UnityAdsSDK$initialize$1$newInitializationJob$1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    /* JADX WARN: Code restructure failed: missing block: B:13:0x0040, code lost:
    
        if (r7.invoke(r1, r6) == r0) goto L21;
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0094, code lost:
    
        if (r7.mo231invokegIAlus(r2, r6) == r0) goto L21;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0096, code lost:
    
        return r0;
     */
    @Override // ic.a
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r7) {
        /*
            r6 = this;
            int r0 = r6.label
            r1 = 2
            r2 = 1
            if (r0 == 0) goto L21
            if (r0 == r2) goto L1c
            if (r0 != r1) goto L14
            cc.l.a(r7)
            cc.k r7 = (cc.k) r7
            r7.getClass()
            goto L97
        L14:
            java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r7.<init>(r0)
            throw r7
        L1c:
            cc.l.a(r7)
            goto L97
        L21:
            cc.l.a(r7)
            cc.e<com.unity3d.ads.core.configuration.AlternativeFlowReader> r7 = r6.$alternativeFlowReader$delegate
            com.unity3d.ads.core.configuration.AlternativeFlowReader r7 = com.unity3d.services.UnityAdsSDK.access$initialize$lambda$9$lambda$6(r7)
            boolean r7 = r7.invoke()
            hc.a r0 = hc.a.f23978a
            if (r7 == 0) goto L43
            cc.e<com.unity3d.ads.core.domain.InitializeBoldSDK> r7 = r6.$initializeBoldSDK$delegate
            com.unity3d.ads.core.domain.InitializeBoldSDK r7 = com.unity3d.services.UnityAdsSDK.access$initialize$lambda$9$lambda$8(r7)
            java.lang.String r1 = r6.$source
            r6.label = r2
            java.lang.Object r7 = r7.invoke(r1, r6)
            if (r7 != r0) goto L97
            goto L96
        L43:
            boolean r7 = com.unity3d.services.core.properties.SdkProperties.isTestMode()
            if (r7 == 0) goto L4c
            java.lang.String r7 = "test mode"
            goto L4e
        L4c:
            java.lang.String r7 = "production mode"
        L4e:
            java.lang.StringBuilder r2 = new java.lang.StringBuilder
            java.lang.String r3 = "Initializing Unity Services "
            r2.<init>(r3)
            java.lang.String r3 = com.unity3d.services.core.properties.SdkProperties.getVersionName()
            r2.append(r3)
            java.lang.String r3 = " ("
            r2.append(r3)
            int r3 = com.unity3d.services.core.properties.SdkProperties.getVersionCode()
            r2.append(r3)
            java.lang.String r3 = ") with game id "
            r2.append(r3)
            java.lang.String r3 = r6.$gameId
            java.lang.String r4 = " in "
            java.lang.String r5 = ", session "
            a0.f.d(r2, r3, r4, r7, r5)
            com.unity3d.services.core.properties.Session$Default r7 = com.unity3d.services.core.properties.Session.Default
            java.lang.String r7 = r7.getId()
            r2.append(r7)
            java.lang.String r7 = r2.toString()
            com.unity3d.services.core.log.DeviceLog.info(r7)
            cc.e<com.unity3d.services.core.domain.task.InitializeSDK> r7 = r6.$initializeSDK$delegate
            com.unity3d.services.core.domain.task.InitializeSDK r7 = com.unity3d.services.UnityAdsSDK.access$initialize$lambda$9$lambda$7(r7)
            com.unity3d.services.core.domain.task.EmptyParams r2 = com.unity3d.services.core.domain.task.EmptyParams.INSTANCE
            r6.label = r1
            java.lang.Object r7 = r7.mo231invokegIAlus(r2, r6)
            if (r7 != r0) goto L97
        L96:
            return r0
        L97:
            zc.c0 r7 = r6.$initScope
            zc.d0.c(r7)
            cc.r r7 = cc.r.f5602a
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.services.UnityAdsSDK$initialize$1$newInitializationJob$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
