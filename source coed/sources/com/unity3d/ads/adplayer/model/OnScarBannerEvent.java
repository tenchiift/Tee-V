package com.unity3d.ads.adplayer.model;

import com.unity3d.services.banners.bridge.BannerBridge;

/* JADX INFO: loaded from: classes3.dex */
public final class OnScarBannerEvent implements WebViewEvent {
    private final String name;
    private final String category = "BANNER";
    private final Object[] parameters = new Object[0];

    public OnScarBannerEvent(BannerBridge.BannerEvent bannerEvent) {
        this.name = bannerEvent.name();
    }

    @Override // com.unity3d.ads.adplayer.model.WebViewEvent
    public String getCategory() {
        return this.category;
    }

    @Override // com.unity3d.ads.adplayer.model.WebViewEvent
    public String getName() {
        return this.name;
    }

    @Override // com.unity3d.ads.adplayer.model.WebViewEvent
    public Object[] getParameters() {
        return this.parameters;
    }
}
