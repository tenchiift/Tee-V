package com.huawei.openalliance.ad.ppskit.utils;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes3.dex */
public abstract class df {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18611a = "SwitchUtil";

    public static Integer a(String str, int i10) {
        return a(str, i10, 0);
    }

    public static Integer a(String str, int i10, int i11) {
        if (TextUtils.isEmpty(str) || i11 < 0) {
            return null;
        }
        String[] strArrSplit = str.split(com.huawei.openalliance.ad.ppskit.constant.aw.ky);
        if (strArrSplit.length < i11 + 1) {
            return null;
        }
        return b(strArrSplit[i11], i10);
    }

    private static Integer b(String str, int i10) {
        if (!TextUtils.isEmpty(str) && str.length() > i10) {
            try {
                return Integer.valueOf(Integer.parseInt(str.substring(i10, i10 + 1)));
            } catch (RuntimeException e10) {
                androidx.appcompat.view.menu.r.h(e10, "getSwh ", f18611a);
            } catch (Exception e11) {
                com.applovin.impl.mediation.ads.d.e(e11, "getSwh ", f18611a);
            }
        }
        return null;
    }
}
