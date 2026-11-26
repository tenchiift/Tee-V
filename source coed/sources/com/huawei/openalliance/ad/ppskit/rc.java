package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.media.Position;

/* JADX INFO: loaded from: classes3.dex */
public enum rc implements qq {
    PREROLL("preroll"),
    MIDROLL("midroll"),
    POSTROLL("postroll"),
    STANDALONE("standalone");


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static boolean f17484e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final String f17486f;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.rc$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f17487a;

        static {
            int[] iArr = new int[rc.values().length];
            f17487a = iArr;
            try {
                iArr[rc.PREROLL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f17487a[rc.MIDROLL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f17487a[rc.POSTROLL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f17487a[rc.STANDALONE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    static {
        f17484e = false;
        f17484e = qf.a("com.iab.omid.library.huawei.adsession.media.Position");
    }

    rc(String str) {
        this.f17486f = str;
    }

    public static Position a(rc rcVar) {
        if (!f17484e) {
            return null;
        }
        int i10 = AnonymousClass1.f17487a[rcVar.ordinal()];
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
        return f17484e;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.f17486f;
    }
}
