package com.huawei.openalliance.ad.ppskit.utils;

import java.lang.reflect.Array;

/* JADX INFO: loaded from: classes3.dex */
public class q {
    public static int a(Object obj) {
        if (obj == null) {
            return 0;
        }
        return Array.getLength(obj);
    }

    public static int a(int[] iArr, int i10, int i11) {
        if (a(iArr)) {
            return -1;
        }
        if (i11 < 0) {
            i11 = 0;
        }
        while (i11 < iArr.length) {
            if (i10 == iArr[i11]) {
                return i11;
            }
            i11++;
        }
        return -1;
    }

    public static boolean a(int[] iArr) {
        return a((Object) iArr) == 0;
    }

    public static boolean a(int[] iArr, int i10) {
        return b(iArr, i10) != -1;
    }

    public static int b(int[] iArr, int i10) {
        return a(iArr, i10, 0);
    }
}
