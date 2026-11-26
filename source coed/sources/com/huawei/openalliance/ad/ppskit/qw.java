package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.media.PlayerState;

/* JADX INFO: loaded from: classes3.dex */
public enum qw implements qq {
    MINIMIZED("minimized"),
    COLLAPSED("collapsed"),
    NORMAL(com.huawei.openalliance.ad.ppskit.constant.aw.hr),
    EXPANDED("expanded"),
    FULLSCREEN("fullscreen");


    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static boolean f17447f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final String f17449g;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.qw$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f17450a;

        static {
            int[] iArr = new int[qw.values().length];
            f17450a = iArr;
            try {
                iArr[qw.MINIMIZED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f17450a[qw.COLLAPSED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f17450a[qw.NORMAL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f17450a[qw.EXPANDED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f17450a[qw.FULLSCREEN.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    static {
        f17447f = false;
        f17447f = qf.a("com.iab.omid.library.huawei.adsession.media.PlayerState");
    }

    qw(String str) {
        this.f17449g = str;
    }

    public static PlayerState a(qw qwVar) {
        if (!f17447f) {
            return null;
        }
        int i10 = AnonymousClass1.f17450a[qwVar.ordinal()];
        if (i10 == 1) {
            return PlayerState.MINIMIZED;
        }
        if (i10 == 2) {
            return PlayerState.COLLAPSED;
        }
        if (i10 == 3) {
            return PlayerState.NORMAL;
        }
        if (i10 == 4) {
            return PlayerState.EXPANDED;
        }
        if (i10 != 5) {
            return null;
        }
        return PlayerState.FULLSCREEN;
    }

    public static boolean a() {
        return f17447f;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.f17449g;
    }
}
