package com.huawei.openalliance.ad.constant;

import com.huawei.openalliance.ad.ppskit.constant.et;

/* JADX INFO: loaded from: classes3.dex */
public enum bx {
    HTTP(et.f14871a),
    HTTPS(et.f14872b),
    FILE(et.f14873c),
    CONTENT("content://"),
    ASSET(et.f14875e),
    RES(et.f14876f);

    String S;

    bx(String str) {
        this.S = str;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.S;
    }
}
