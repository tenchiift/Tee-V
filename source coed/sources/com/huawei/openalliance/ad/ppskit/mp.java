package com.huawei.openalliance.ad.ppskit;

import j$.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes3.dex */
public class mp {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16964a = "DataUseageManager";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static mp f16966c;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f16965b = new byte[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f16967d = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static ConcurrentHashMap<String, Long> f16968e = new ConcurrentHashMap();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static boolean f16969f = false;

    private mp() {
    }

    public static mp a() {
        return d();
    }

    public static void a(boolean z10) {
        f16969f = z10;
    }

    private static mp d() {
        mp mpVar;
        synchronized (f16965b) {
            try {
                if (f16966c == null) {
                    f16966c = new mp();
                }
                mpVar = f16966c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return mpVar;
    }

    public long a(String str) {
        synchronized (f16967d) {
            try {
                if (f16968e.containsKey(str)) {
                    return ((Long) f16968e.get(str)).longValue();
                }
                f16968e.put(str, 0L);
                return 0L;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(String str, long j) {
        synchronized (f16967d) {
            try {
                if (f16968e.containsKey(str)) {
                    f16968e.put(str, Long.valueOf(((Long) f16968e.get(str)).longValue() + j));
                } else {
                    f16968e.put(str, Long.valueOf(j));
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void b(boolean z10) {
        synchronized (f16967d) {
            a(z10);
        }
    }

    public boolean b() {
        boolean z10;
        synchronized (f16967d) {
            z10 = f16969f;
        }
        return z10;
    }

    public void c() {
        synchronized (f16967d) {
            f16968e.clear();
            a(false);
        }
    }
}
