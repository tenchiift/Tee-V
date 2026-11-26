package com.unity3d.ads.adplayer.model;

import com.unity3d.scar.adapter.common.c;

/* JADX INFO: loaded from: classes3.dex */
public final class OnGmaEvent implements WebViewEvent {
    private final String name;
    private final String category = "GMA";
    private final Object[] parameters = new Object[0];

    public OnGmaEvent(c cVar) {
        this.name = cVar.name();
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
