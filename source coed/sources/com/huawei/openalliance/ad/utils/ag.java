package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ag {
    private static final String Code = "LogTool";

    public static void Code(Context context, int i10, String str) {
        if (i10 < 4) {
            i10 = 4;
        }
        if (TextUtils.isEmpty(str)) {
            str = au.Code(context);
            if (TextUtils.isEmpty(str)) {
                ex.I(Code, "enable log failed, due to root path is null");
                return;
            }
        }
        ex.Code(i10, str, "HiAd");
    }
}
