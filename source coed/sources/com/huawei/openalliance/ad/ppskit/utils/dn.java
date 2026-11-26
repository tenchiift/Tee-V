package com.huawei.openalliance.ad.ppskit.utils;

import android.os.Handler;
import android.os.Looper;

/* JADX INFO: loaded from: classes3.dex */
public abstract class dn {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final au f18652a = new au(new Handler(Looper.getMainLooper()));

    public static void a(Runnable runnable) {
        f18652a.a(runnable);
    }

    public static void a(Runnable runnable, long j) {
        f18652a.a(runnable, null, j);
    }

    public static void a(Runnable runnable, String str) {
        f18652a.a(runnable, str, 0L);
    }

    public static void a(Runnable runnable, String str, long j) {
        f18652a.a(runnable, str, j);
    }

    public static void a(String str) {
        f18652a.a(str);
    }
}
