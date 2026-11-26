package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class bb {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f18356a = a("ro.build.version.emui", "");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18357b = "HwBuildEx";

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final int f18358a = bb.a("ro.build.hw_emui_api_level", 0);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final int f18359b = bb.a("ro.build.magic_api_level", 0);
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final int f18360a = 10000;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final int f18361b = 0;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final int f18362c = 1;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final int f18363d = 2;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final int f18364e = 3;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final int f18365f = 4;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static final int f18366g = 5;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final int f18367h = 6;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public static final int f18368i = 7;
        public static final int j = 8;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public static final int f18369k = 8;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public static final int f18370l = 9;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public static final int f18371m = 10;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public static final int f18372n = 11;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public static final int f18373o = 12;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public static final int f18374p = 13;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public static final int f18375q = 13;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public static final int f18376r = 14;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public static final int f18377s = 15;
    }

    public static int a(String str, int i10) {
        try {
            Class<?> cls = Class.forName("android.os.SystemProperties");
            Object objInvoke = cls.getDeclaredMethod("getInt", String.class, Integer.TYPE).invoke(cls, str, Integer.valueOf(i10));
            return objInvoke instanceof Integer ? ((Integer) objInvoke).intValue() : i10;
        } catch (Throwable unused) {
            lw.d(f18357b, "An Throwable occurred while reading SystemProperties: " + str);
            return i10;
        }
    }

    public static String a(String str, String str2) {
        try {
            Class<?> cls = Class.forName("android.os.SystemProperties");
            Object objInvoke = cls.getDeclaredMethod("get", String.class, String.class).invoke(cls, str, str2);
            return objInvoke instanceof String ? (String) objInvoke : str2;
        } catch (Throwable unused) {
            lw.d(f18357b, "An throwable occurred while reading SystemProperties: " + str);
            return str2;
        }
    }
}
