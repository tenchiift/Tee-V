package com.unity3d.ads.adplayer;

import gc.f;
import zc.c0;
import zc.d0;
import zc.y;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class AdPlayerScope implements c0 {
    private final /* synthetic */ c0 $$delegate_0;
    private final y defaultDispatcher;
    private final z sdkErrorHandler;

    public AdPlayerScope(y yVar, z zVar) {
        this.defaultDispatcher = yVar;
        this.sdkErrorHandler = zVar;
        this.$$delegate_0 = d0.a(yVar.plus(zVar));
    }

    @Override // zc.c0
    public f getCoroutineContext() {
        return this.$$delegate_0.getCoroutineContext();
    }
}
