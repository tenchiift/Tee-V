package com.unity3d.ads.injection;

import cc.e;
import pc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class Factory implements e {
    private final a<T> initializer;

    /* JADX WARN: Multi-variable type inference failed */
    public Factory(a<? extends T> aVar) {
        this.initializer = aVar;
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [T, java.lang.Object] */
    @Override // cc.e
    public T getValue() {
        return this.initializer.invoke();
    }

    public boolean isInitialized() {
        return false;
    }
}
