package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.ImpressionType;

/* JADX INFO: loaded from: classes3.dex */
public enum qr implements qq {
    DEFINED_BY_JAVASCRIPT("definedByJavaScript"),
    UNSPECIFIED("unspecified"),
    LOADED("loaded"),
    BEGIN_TO_RENDER("beginToRender"),
    ONE_PIXEL("onePixel"),
    VIEWABLE("viewable"),
    AUDIBLE("audible"),
    OTHER("other");


    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static boolean f17423i;
    private final String j;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.qr$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f17425a;

        static {
            int[] iArr = new int[qr.values().length];
            f17425a = iArr;
            try {
                iArr[qr.DEFINED_BY_JAVASCRIPT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f17425a[qr.UNSPECIFIED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f17425a[qr.LOADED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f17425a[qr.BEGIN_TO_RENDER.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f17425a[qr.ONE_PIXEL.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f17425a[qr.VIEWABLE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f17425a[qr.AUDIBLE.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f17425a[qr.OTHER.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
        }
    }

    static {
        f17423i = false;
        f17423i = qf.a("com.iab.omid.library.huawei.adsession.ImpressionType");
    }

    qr(String str) {
        this.j = str;
    }

    public static ImpressionType a(qr qrVar) {
        if (!f17423i) {
            return null;
        }
        switch (AnonymousClass1.f17425a[qrVar.ordinal()]) {
            case 1:
                return ImpressionType.DEFINED_BY_JAVASCRIPT;
            case 2:
                return ImpressionType.UNSPECIFIED;
            case 3:
                return ImpressionType.LOADED;
            case 4:
                return ImpressionType.BEGIN_TO_RENDER;
            case 5:
                return ImpressionType.ONE_PIXEL;
            case 6:
                return ImpressionType.VIEWABLE;
            case 7:
                return ImpressionType.AUDIBLE;
            case 8:
                return ImpressionType.OTHER;
            default:
                return null;
        }
    }

    public static boolean a() {
        return f17423i;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.j;
    }
}
