package com.unity3d.ads.adplayer;

import cc.e;
import cc.f;
import cc.g;
import cc.k;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.repository.AdRepository;
import com.unity3d.ads.core.extensions.ProtobufExtensionsKt;
import java.util.UUID;
import kotlin.jvm.internal.m;

/* JADX INFO: loaded from: classes3.dex */
public final class FullScreenWebViewDisplay$adObject$2 extends m implements pc.a<AdObject> {
    final /* synthetic */ FullScreenWebViewDisplay this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FullScreenWebViewDisplay$adObject$2(FullScreenWebViewDisplay fullScreenWebViewDisplay) {
        super(0);
        this.this$0 = fullScreenWebViewDisplay;
    }

    private static final AdRepository invoke$lambda$0(e<? extends AdRepository> eVar) {
        return (AdRepository) eVar.getValue();
    }

    @Override // pc.a
    public final AdObject invoke() {
        Object aVar;
        try {
            aVar = invoke$lambda$0(f.h(g.f5586a, new FullScreenWebViewDisplay$adObject$2$invoke$$inlined$inject$default$1(this.this$0, ""))).getAd(ProtobufExtensionsKt.toByteString(UUID.fromString(this.this$0.opportunityId)));
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        if (aVar instanceof k.a) {
            aVar = null;
        }
        return (AdObject) aVar;
    }
}
