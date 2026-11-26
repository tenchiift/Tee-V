package com.unity3d.services.ads.gmascar.handlers;

import com.unity3d.scar.adapter.common.c;
import com.unity3d.services.ads.gmascar.utils.GMAEventSender;
import com.unity3d.services.core.misc.EventSubject;
import com.unity3d.services.core.misc.IEventListener;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ScarAdHandlerBase {
    protected final EventSubject<c> _eventSubject;
    protected final GMAEventSender _gmaEventSender;
    protected final kb.c _scarAdMetadata;

    public ScarAdHandlerBase(kb.c cVar, EventSubject<c> eventSubject, GMAEventSender gMAEventSender) {
        this._scarAdMetadata = cVar;
        this._eventSubject = eventSubject;
        this._gmaEventSender = gMAEventSender;
    }

    public void onAdClicked() {
        this._gmaEventSender.send(c.A, new Object[0]);
    }

    public void onAdClosed() {
        this._gmaEventSender.send(c.D, new Object[0]);
        this._eventSubject.unsubscribe();
    }

    public void onAdFailedToLoad(int i10, String str) {
        GMAEventSender gMAEventSender = this._gmaEventSender;
        kb.c cVar = this._scarAdMetadata;
        gMAEventSender.send(c.f21190o, cVar.f26432a, cVar.f26433b, str, Integer.valueOf(i10));
    }

    public void onAdLoaded() {
        GMAEventSender gMAEventSender = this._gmaEventSender;
        kb.c cVar = this._scarAdMetadata;
        gMAEventSender.send(c.f21186k, cVar.f26432a, cVar.f26433b);
    }

    public void onAdOpened() {
        this._gmaEventSender.send(c.f21192q, new Object[0]);
        this._eventSubject.subscribe(new IEventListener<c>() { // from class: com.unity3d.services.ads.gmascar.handlers.ScarAdHandlerBase.1
            public void onNextEvent(c cVar) {
                ScarAdHandlerBase.this._gmaEventSender.send(cVar, new Object[0]);
            }

            @Override // com.unity3d.services.core.misc.IEventListener
            public /* bridge */ /* synthetic */ void onNextEvent(Object obj) {
            }
        });
    }
}
