package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.hag.abilitykit.api.KitSdkManager;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class at {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18317a = "HagUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18318b = "com.huawei.hag.abilitykit.api.KitSdkManager";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18319c = "startAbilityByAbilityInfo";

    public static boolean a() {
        return cs.c(f18318b);
    }

    public static boolean b() {
        if (a()) {
            try {
                boolean zCanIUseApi = KitSdkManager.getInstance().canIUseApi(f18319c);
                lw.b(f18317a, "can use api is %s", Boolean.valueOf(zCanIUseApi));
                return zCanIUseApi;
            } catch (Throwable th2) {
                lw.b(f18317a, "isSupportFaApi exception %s", th2.getClass().getSimpleName());
            }
        }
        return false;
    }
}
