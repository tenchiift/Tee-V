package com.huawei.openalliance.ad.ppskit.constant;

/* JADX INFO: loaded from: classes3.dex */
public enum dp {
    NEED_CONSENT(1),
    NOT_NEED_CONSENT(2);


    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f14763c;

    dp(int i10) {
        this.f14763c = i10;
    }

    public static dp a(int i10) {
        return i10 != 2 ? NEED_CONSENT : NOT_NEED_CONSENT;
    }

    public int a() {
        return this.f14763c;
    }
}
