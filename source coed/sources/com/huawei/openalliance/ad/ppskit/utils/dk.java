package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes3.dex */
public class dk {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static String f18641a;

    public static String a(Context context) {
        String strA = cg.a(context);
        f18641a = strA;
        if (!TextUtils.isEmpty(strA)) {
            return f18641a;
        }
        String strB = bu.b(context);
        f18641a = strB;
        if (!TextUtils.isEmpty(strB)) {
            return f18641a;
        }
        String strA2 = dq.a(context);
        f18641a = strA2;
        return !TextUtils.isEmpty(strA2) ? f18641a : f18641a;
    }
}
