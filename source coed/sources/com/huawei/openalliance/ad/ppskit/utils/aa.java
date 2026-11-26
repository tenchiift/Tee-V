package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.hms.commonkit.config.Config;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class aa {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18135a = "CommonKitConfigUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18136b = "SETTINGS";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18137c = "recommendswitch.key";

    public static void a(String str) {
        try {
            Config.putString(f18136b, f18137c, str);
        } catch (Throwable th2) {
            lw.c(f18135a, "setRecommenswitchKey ex: %s", th2.getClass().getSimpleName());
        }
    }
}
