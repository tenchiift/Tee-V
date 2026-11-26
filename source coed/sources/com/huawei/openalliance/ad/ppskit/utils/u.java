package com.huawei.openalliance.ad.ppskit.utils;

import android.text.TextUtils;
import android.util.Pair;

/* JADX INFO: loaded from: classes3.dex */
public abstract class u implements bz {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18811a = "u";

    private Pair<String, String> a(Object obj, Class<?>[] clsArr, Object[] objArr) {
        String strSubstring;
        String strSubstring2;
        Object objA = cs.a(obj, "getNetworkOperator", clsArr, objArr);
        String str = (objA == null || !(objA instanceof String)) ? null : (String) objA;
        if (str == null || "null".equalsIgnoreCase(str) || str.length() <= 3) {
            strSubstring = null;
            strSubstring2 = null;
        } else {
            strSubstring2 = str.substring(0, 3);
            strSubstring = str.substring(3);
        }
        if (strSubstring2 == null || strSubstring == null) {
            return null;
        }
        return new Pair<>(strSubstring2, strSubstring);
    }

    public static Object a(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            Class<?> cls = Class.forName(str);
            return cls.getDeclaredMethod("getDefault", null).invoke(cls, null);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getDefaultTelephoneManager error: ", f18811a, th2);
            return null;
        }
    }

    private Integer b(Object obj, Class<?>[] clsArr, Object[] objArr) {
        Object objA = cs.a(obj, "getNetworkType", clsArr, objArr);
        if (objA == null || !(objA instanceof Integer)) {
            return 0;
        }
        return (Integer) objA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.utils.bz
    public int a() {
        Object objB = b();
        if (objB == null) {
            return 0;
        }
        Object objA = cs.a(objB, "getPreferredDataSubscription", (Class<?>[]) null, (Object[]) null);
        if (objA == null || !(objA instanceof Integer)) {
            return -1;
        }
        return ((Integer) objA).intValue();
    }

    @Override // com.huawei.openalliance.ad.ppskit.utils.bz
    public String a(int i10) {
        Object objA;
        try {
            Class[] clsArr = {Integer.TYPE};
            Object[] objArr = {Integer.valueOf(i10)};
            Object objB = b();
            return (objB == null || (objA = cs.a(objB, "getDeviceId", (Class<?>[]) clsArr, objArr)) == null || !(objA instanceof String)) ? "" : (String) objA;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getDeviceId exception: ", f18811a, th2);
            return "";
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.utils.bz
    public Pair<Integer, Pair<String, String>> b(int i10) {
        Object objB = b();
        if (objB == null) {
            return null;
        }
        Class<?>[] clsArr = {Integer.TYPE};
        Object[] objArr = {Integer.valueOf(i10)};
        Pair<String, String> pairA = a(objB, clsArr, objArr);
        Integer numB = b(objB, clsArr, objArr);
        if (pairA != null) {
            return new Pair<>(numB, pairA);
        }
        return null;
    }

    public abstract Object b();
}
