package com.unity3d.ads.core.data.model.exception;

/* JADX INFO: loaded from: classes3.dex */
public final class LoadException extends Exception {
    private final int errorCode;

    public LoadException(int i10, String str) {
        super(str);
        this.errorCode = i10;
    }

    public final int getErrorCode() {
        return this.errorCode;
    }
}
