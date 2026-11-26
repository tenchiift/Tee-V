package com.unity3d.ads.gl;

/* JADX INFO: loaded from: classes3.dex */
public final class OffscreenSurface extends EglSurfaceBase {
    public OffscreenSurface(EglCore eglCore, int i10, int i11) {
        super(eglCore);
        createOffscreenSurface(i10, i11);
    }

    public final void release() {
        releaseEglSurface();
    }
}
