package com.google.android.gms.internal.cast;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public enum t8 {
    INT(0),
    LONG(0L),
    FLOAT(Float.valueOf(0.0f)),
    DOUBLE(Double.valueOf(0.0d)),
    BOOLEAN(Boolean.FALSE),
    STRING(""),
    BYTE_STRING(u5.f11199b),
    ENUM(null),
    MESSAGE(null);


    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f11192a;

    t8(Serializable serializable) {
        this.f11192a = serializable;
    }
}
