package com.unity3d.ads.core.data.repository;

import gatewayprotocol.v1.ClientInfoOuterClass;
import kotlin.jvm.internal.m;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidMediationRepository$mediationProvider$1 extends m implements pc.a<ClientInfoOuterClass.MediationProvider> {
    final /* synthetic */ AndroidMediationRepository this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AndroidMediationRepository$mediationProvider$1(AndroidMediationRepository androidMediationRepository) {
        super(0);
        this.this$0 = androidMediationRepository;
    }

    @Override // pc.a
    public final ClientInfoOuterClass.MediationProvider invoke() {
        return this.this$0.mediationProviderParser.invoke(this.this$0.getName());
    }
}
