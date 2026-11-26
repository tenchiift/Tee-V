package com.unity3d.ads.adplayer;

import cc.k;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.extensions.ProtobufExtensionsKt;
import java.util.UUID;
import kotlin.jvm.internal.m;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidFullscreenWebViewAdPlayer$adObject$2 extends m implements pc.a<AdObject> {
    final /* synthetic */ AndroidFullscreenWebViewAdPlayer this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AndroidFullscreenWebViewAdPlayer$adObject$2(AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer) {
        super(0);
        this.this$0 = androidFullscreenWebViewAdPlayer;
    }

    @Override // pc.a
    public final AdObject invoke() {
        Object aVar;
        AndroidFullscreenWebViewAdPlayer androidFullscreenWebViewAdPlayer = this.this$0;
        try {
            aVar = androidFullscreenWebViewAdPlayer.adRepository.getAd(ProtobufExtensionsKt.toByteString(UUID.fromString(androidFullscreenWebViewAdPlayer.opportunityId)));
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        if (aVar instanceof k.a) {
            aVar = null;
        }
        return (AdObject) aVar;
    }
}
