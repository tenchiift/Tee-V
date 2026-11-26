package com.huawei.openalliance.ad.ppskit.utils;

import java.util.Collection;

/* JADX INFO: loaded from: classes3.dex */
public abstract class br {
    public static <T> boolean a(Collection<T> collection) {
        return collection == null || collection.isEmpty();
    }

    public static boolean a(int[] iArr) {
        return iArr == null || iArr.length == 0;
    }

    public static <T> boolean a(T[] tArr) {
        return tArr == null || tArr.length == 0;
    }
}
