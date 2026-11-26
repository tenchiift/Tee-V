package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.media.Position;

/* JADX INFO: loaded from: classes3.dex */
public enum qx implements qq {
    PREROLL("preroll"),
    MIDROLL("midroll"),
    POSTROLL("postroll"),
    STANDALONE("standalone");


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static boolean f17455e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final String f17457f;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.qx$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f17458a;

        static {
            int[] iArr = new int[qx.values().length];
            f17458a = iArr;
            try {
                iArr[qx.PREROLL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f17458a[qx.MIDROLL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f17458a[qx.POSTROLL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f17458a[qx.STANDALONE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    static {
        f17455e = false;
        f17455e = qf.a("com.iab.omid.library.huawei.adsession.media.Position");
    }

    qx(String str) {
        this.f17457f = str;
    }

    public static Position a(qx qxVar) {
        if (!f17455e) {
            return null;
        }
        int i10 = AnonymousClass1.f17458a[qxVar.ordinal()];
        if (i10 != 1 && i10 != 2) {
            if (i10 == 3) {
                return Position.POSTROLL;
            }
            if (i10 != 4) {
                return null;
            }
            return Position.STANDALONE;
        }
        return Position.PREROLL;
    }

    public static boolean a() {
        return f17455e;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.f17457f;
    }
}
