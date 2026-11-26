package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public class u {
    private static final String Code = "HarmonyUtils";
    private static final int V = 1048576;

    private static boolean Code(int i10) {
        return (i10 & V) != 0;
    }

    public static boolean Code(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            return Code(new o().Code(f.S(context.getApplicationContext(), str), context));
        } catch (Throwable unused) {
            ex.I(Code, "isHarmonyApp exception");
            return false;
        }
    }
}
