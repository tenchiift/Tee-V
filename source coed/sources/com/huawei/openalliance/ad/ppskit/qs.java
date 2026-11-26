package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.Owner;

/* JADX INFO: loaded from: classes3.dex */
public enum qs implements qq {
    NATIVE("native"),
    JAVASCRIPT("javascript"),
    NONE("none");


    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static boolean f17429d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final String f17431e;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.qs$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f17432a;

        static {
            int[] iArr = new int[qs.values().length];
            f17432a = iArr;
            try {
                iArr[qs.NATIVE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f17432a[qs.JAVASCRIPT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f17432a[qs.NONE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    static {
        f17429d = false;
        f17429d = qf.a("com.iab.omid.library.huawei.adsession.Owner");
    }

    qs(String str) {
        this.f17431e = str;
    }

    public static Owner a(qs qsVar) {
        if (!f17429d) {
            return null;
        }
        int i10 = AnonymousClass1.f17432a[qsVar.ordinal()];
        if (i10 == 1) {
            return Owner.NATIVE;
        }
        if (i10 == 2) {
            return Owner.JAVASCRIPT;
        }
        if (i10 != 3) {
            return null;
        }
        return Owner.NONE;
    }

    public static boolean a() {
        return f17429d;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.f17431e;
    }
}
