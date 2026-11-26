package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class qg {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f17367a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f17368b = 25;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f17369c = 50;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f17370d = 75;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int f17371e = 100;

    public static int a(float f10, float f11) {
        if (f11 >= 75.0f && f10 < 75.0f) {
            return 75;
        }
        if (f11 < 50.0f || f10 >= 50.0f) {
            return (f11 < 25.0f || f10 >= 25.0f) ? 0 : 25;
        }
        return 50;
    }
}
