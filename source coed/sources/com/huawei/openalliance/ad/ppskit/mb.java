package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public abstract class mb {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f16802a = 3;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f16803b = 4;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f16804c = 5;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f16805d = 6;

    public static String a(int i10) {
        if (i10 == 3) {
            return "D";
        }
        if (i10 == 4) {
            return "I";
        }
        if (i10 != 5) {
            return i10 != 6 ? String.valueOf(i10) : "E";
        }
        return "W";
    }
}
