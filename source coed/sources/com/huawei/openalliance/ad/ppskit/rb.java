package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.media.PlayerState;

/* JADX INFO: loaded from: classes3.dex */
public enum rb implements qq {
    MINIMIZED("minimized"),
    COLLAPSED("collapsed"),
    NORMAL(com.huawei.openalliance.ad.ppskit.constant.aw.hr),
    EXPANDED("expanded"),
    FULLSCREEN("fullscreen");


    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static boolean f17476f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final String f17478g;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.rb$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f17479a;

        static {
            int[] iArr = new int[rb.values().length];
            f17479a = iArr;
            try {
                iArr[rb.MINIMIZED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f17479a[rb.COLLAPSED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f17479a[rb.NORMAL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f17479a[rb.EXPANDED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f17479a[rb.FULLSCREEN.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    static {
        f17476f = false;
        f17476f = qf.a("com.iab.omid.library.huawei.adsession.media.PlayerState");
    }

    rb(String str) {
        this.f17478g = str;
    }

    public static PlayerState a(rb rbVar) {
        if (!f17476f) {
            return null;
        }
        int i10 = AnonymousClass1.f17479a[rbVar.ordinal()];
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
        return f17476f;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.f17478g;
    }
}
