package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes3.dex */
public abstract class up {
    private static int a(String str) {
        if (TextUtils.isEmpty(str)) {
            return 3;
        }
        str.getClass();
        switch (str) {
            case "imp":
                return 1;
            case "click":
                return 2;
            case "exception":
                return 4;
            default:
                return 3;
        }
    }

    private static uq a(Context context, wz wzVar, int i10) {
        if (i10 == 1) {
            return new ur(context, wzVar);
        }
        if (i10 != 2) {
            return i10 != 4 ? new ut(context, wzVar) : new um(context, wzVar);
        }
        return new uo(context, wzVar);
    }

    public static uq a(Context context, wz wzVar, String str) {
        return a(context, wzVar, a(str));
    }
}
