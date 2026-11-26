package com.huawei.openalliance.ad.utils;

import com.huawei.hag.abilitykit.api.KitSdkManager;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public class r {
    private static final String Code = "HagUtil";
    private static final String I = "startAbilityByAbilityInfo";
    private static final String V = "com.huawei.hag.abilitykit.api.KitSdkManager";

    public static boolean Code() {
        return aq.I(V);
    }

    public static boolean V() {
        if (Code()) {
            try {
                boolean zCanIUseApi = KitSdkManager.getInstance().canIUseApi(I);
                ex.V(Code, "can use api is %s", Boolean.valueOf(zCanIUseApi));
                return zCanIUseApi;
            } catch (Throwable th2) {
                ex.V(Code, "isSupportFaApi exception %s", th2.getClass().getSimpleName());
            }
        }
        return false;
    }
}
