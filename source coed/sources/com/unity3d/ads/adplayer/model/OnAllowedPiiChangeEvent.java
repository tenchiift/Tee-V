package com.unity3d.ads.adplayer.model;

/* JADX INFO: loaded from: classes3.dex */
public final class OnAllowedPiiChangeEvent implements WebViewEvent {
    private final String category = "ADVIEWER";
    private final String name = "ON_ALLOWED_PII_CHANGE";
    private final Object[] parameters;

    public OnAllowedPiiChangeEvent(String str) {
        this.parameters = new Object[]{str};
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
