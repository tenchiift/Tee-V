package com.unity3d.services.core.extensions;

/* JADX INFO: loaded from: classes3.dex */
public final class AbortRetryException extends Exception {
    private final String reason;

    public AbortRetryException(String str) {
        super(str);
        this.reason = str;
    }
}
