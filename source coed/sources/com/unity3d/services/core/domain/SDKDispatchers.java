package com.unity3d.services.core.domain;

import ed.r;
import zc.r0;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class SDKDispatchers implements ISDKDispatchers {
    private final y io = r0.f37555b;

    /* JADX INFO: renamed from: default, reason: not valid java name */
    private final y f5default = r0.f37554a;
    private final y main = r.f22573a;

    @Override // com.unity3d.services.core.domain.ISDKDispatchers
    public y getDefault() {
        return this.f5default;
    }

    @Override // com.unity3d.services.core.domain.ISDKDispatchers
    public y getIo() {
        return this.io;
    }

    @Override // com.unity3d.services.core.domain.ISDKDispatchers
    public y getMain() {
        return this.main;
    }
}
