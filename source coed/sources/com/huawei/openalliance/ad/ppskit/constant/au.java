package com.huawei.openalliance.ad.ppskit.constant;

import com.huawei.openalliance.ad.ppskit.jc;

/* JADX INFO: loaded from: classes3.dex */
public enum au {
    PERSONALIZED(0),
    NON_PERSONALIZED(1),
    UNKNOWN(2);


    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f14224d;

    au(int i10) {
        this.f14224d = i10;
    }

    public static au a(int i10) {
        if (i10 == 0) {
            return PERSONALIZED;
        }
        if (i10 == 1) {
            return NON_PERSONALIZED;
        }
        if (i10 == 2) {
            return UNKNOWN;
        }
        throw new jc(androidx.appcompat.view.menu.r.f(i10, "invalid ConsentStatus value: "));
    }

    public int a() {
        return this.f14224d;
    }
}
