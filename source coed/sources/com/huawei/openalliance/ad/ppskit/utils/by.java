package com.huawei.openalliance.ad.ppskit.utils;

/* JADX INFO: loaded from: classes3.dex */
public abstract class by {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final av f18489a;

    static {
        av avVar = new av("pps-msg-queue");
        f18489a = avVar;
        avVar.a();
    }

    public static void a(Runnable runnable) {
        f18489a.a(runnable);
    }

    public static void a(Runnable runnable, long j) {
        f18489a.a(runnable, null, j);
    }

    public static void a(Runnable runnable, String str) {
        f18489a.a(runnable, str, 0L);
    }

    public static void a(Runnable runnable, String str, long j) {
        f18489a.a(runnable, str, j);
    }

    public static void a(String str) {
        f18489a.a(str);
    }
}
