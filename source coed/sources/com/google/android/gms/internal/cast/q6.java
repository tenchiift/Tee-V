package com.google.android.gms.internal.cast;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public enum q6 {
    VOID(Void.class, null),
    INT(Integer.class, 0),
    LONG(Long.class, 0L),
    FLOAT(Float.class, Float.valueOf(0.0f)),
    DOUBLE(Double.class, Double.valueOf(0.0d)),
    BOOLEAN(Boolean.class, Boolean.FALSE),
    STRING(String.class, ""),
    BYTE_STRING(u5.class, u5.f11199b),
    ENUM(Integer.class, null),
    MESSAGE(Object.class, null);


    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f11138a;

    q6(Class cls, Serializable serializable) {
        this.f11138a = serializable;
    }
}
