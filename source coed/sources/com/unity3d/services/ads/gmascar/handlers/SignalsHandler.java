package com.unity3d.services.ads.gmascar.handlers;

import com.unity3d.scar.adapter.common.c;
import com.unity3d.services.ads.gmascar.utils.GMAEventSender;
import lb.a;

/* JADX INFO: loaded from: classes3.dex */
public class SignalsHandler implements a {
    private GMAEventSender _gmaEventSender;

    public SignalsHandler(GMAEventSender gMAEventSender) {
        this._gmaEventSender = gMAEventSender;
    }

    @Override // lb.a
    public void onSignalsCollected(String str) {
        this._gmaEventSender.send(c.f21184h, str);
    }

    public void onSignalsCollectionFailed(String str) {
        this._gmaEventSender.send(c.f21185i, str);
    }
}
