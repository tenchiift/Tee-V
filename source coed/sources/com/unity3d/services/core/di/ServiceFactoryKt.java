package com.unity3d.services.core.di;

import cc.e;
import pc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class ServiceFactoryKt {
    public static final <T> e<T> factoryOf(a<? extends T> aVar) {
        return new Factory(aVar);
    }
}
