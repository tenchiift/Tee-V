package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.hms.safetydetect.sysintegrity.innersdk.SafetyDetectInnerAPI;
import com.huawei.hms.safetydetect.userdetect.innersdk.UserDetectInnerAPI;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class cv {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18558a = "SafetyDetectUtil";

    public static boolean a() {
        try {
            lw.b(f18558a, "%s class is available", SafetyDetectInnerAPI.class.getSimpleName());
            lw.b(f18558a, "%s class is available", UserDetectInnerAPI.class.getSimpleName());
            return true;
        } catch (Throwable th2) {
            lw.c(f18558a, "isSafetyDetectSupported ex: %s", th2.getClass().getSimpleName());
            return false;
        }
    }
}
