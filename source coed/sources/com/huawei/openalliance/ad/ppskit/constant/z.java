package com.huawei.openalliance.ad.ppskit.constant;

import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public enum z {
    AR_GLB(".glb"),
    AR_GLTF(".gltf");


    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f15231c;

    z(String str) {
        this.f15231c = str;
    }

    public static boolean a(String str) {
        if (com.huawei.openalliance.ad.ppskit.utils.de.a(str)) {
            return false;
        }
        String lowerCase = str.toLowerCase(Locale.getDefault());
        return lowerCase.endsWith(AR_GLB.a()) || lowerCase.endsWith(AR_GLTF.a());
    }

    public String a() {
        return this.f15231c;
    }
}
