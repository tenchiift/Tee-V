package com.unity3d.services;

import com.unity3d.ads.core.configuration.ForceAlternativeFlow;
import com.unity3d.services.core.di.IServiceComponent;
import kotlin.jvm.internal.b0;
import kotlin.jvm.internal.m;
import pc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class UnityAdsSDK$initialize$lambda$9$lambda$2$$inlined$inject$default$1 extends m implements a<ForceAlternativeFlow> {
    final /* synthetic */ String $named;
    final /* synthetic */ IServiceComponent $this_inject;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public UnityAdsSDK$initialize$lambda$9$lambda$2$$inlined$inject$default$1(IServiceComponent iServiceComponent, String str) {
        super(0);
        this.$this_inject = iServiceComponent;
        this.$named = str;
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [com.unity3d.ads.core.configuration.ForceAlternativeFlow, java.lang.Object] */
    @Override // pc.a
    public final ForceAlternativeFlow invoke() {
        IServiceComponent iServiceComponent = this.$this_inject;
        return iServiceComponent.getServiceProvider().getRegistry().getService(this.$named, b0.a(ForceAlternativeFlow.class));
    }
}
