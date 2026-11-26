package com.unity3d.ads;

/* JADX INFO: loaded from: classes3.dex */
public final class UnityAdsError {
    private final int code;
    private final String message;

    public UnityAdsError(int i10, String str) {
        this.code = i10;
        this.message = str;
    }

    public final int getCode() {
        return this.code;
    }

    public final String getMessage() {
        return this.message;
    }
}
