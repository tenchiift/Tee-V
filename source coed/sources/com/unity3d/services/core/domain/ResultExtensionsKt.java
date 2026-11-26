package com.unity3d.services.core.domain;

import cc.k;
import com.unity3d.services.core.domain.task.InitializationException;

/* JADX INFO: loaded from: classes3.dex */
public final class ResultExtensionsKt {
    public static final /* synthetic */ <E extends Exception> E getCustomExceptionOrNull(Object obj) {
        Throwable thA = k.a(obj);
        if (thA instanceof Exception) {
            return (E) thA;
        }
        return null;
    }

    public static final /* synthetic */ <E extends Exception> E getCustomExceptionOrThrow(Object obj) {
        Throwable thA = k.a(obj);
        if (thA instanceof Exception) {
            return (E) thA;
        }
        throw new IllegalArgumentException("Wrong Exception type found");
    }

    public static final InitializationException getInitializationExceptionOrNull(Object obj) {
        Throwable thA = k.a(obj);
        if (thA instanceof InitializationException) {
            return (InitializationException) thA;
        }
        return null;
    }

    public static final InitializationException getInitializationExceptionOrThrow(Object obj) {
        Throwable thA = k.a(obj);
        if (thA instanceof InitializationException) {
            return (InitializationException) thA;
        }
        throw new IllegalArgumentException("Wrong Exception type found");
    }
}
