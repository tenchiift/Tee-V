package com.huawei.openalliance.ad.utils;

import android.text.TextUtils;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ay {
    private static final String Code = "SwUt";

    public static Integer Code(String str, int i10) {
        return Code(str, i10, 0);
    }

    public static Integer Code(String str, int i10, int i11) {
        if (TextUtils.isEmpty(str) || i11 < 0) {
            return null;
        }
        String[] strArrSplit = str.split(com.huawei.openalliance.ad.ppskit.constant.aw.ky);
        if (strArrSplit.length < i11 + 1) {
            return null;
        }
        return V(strArrSplit[i11], i10);
    }

    private static Integer V(String str, int i10) {
        if (!TextUtils.isEmpty(str) && str.length() > i10) {
            try {
                return Integer.valueOf(Integer.parseInt(str.substring(i10, i10 + 1)));
            } catch (RuntimeException | Exception e10) {
                ex.I(Code, "getSwh ".concat(e10.getClass().getSimpleName()));
            }
        }
        return null;
    }
}
