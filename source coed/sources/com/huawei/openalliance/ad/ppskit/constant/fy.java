package com.huawei.openalliance.ad.ppskit.constant;

/* JADX INFO: loaded from: classes3.dex */
public enum fy {
    VAST_20("2.0"),
    VAST_30("3.0");


    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f15091c;

    fy(String str) {
        this.f15091c = str;
    }

    public static fy a(String str) {
        for (fy fyVar : values()) {
            if (fyVar.a().equals(str)) {
                return fyVar;
            }
        }
        return VAST_30;
    }

    public String a() {
        return this.f15091c;
    }
}
