package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.CreativeType;
import com.unity3d.services.core.device.MimeTypes;

/* JADX INFO: loaded from: classes3.dex */
public enum qm implements qq {
    DEFINED_BY_JAVASCRIPT("definedByJavaScript"),
    HTML_DISPLAY("htmlDisplay"),
    NATIVE_DISPLAY("nativeDisplay"),
    VIDEO(MimeTypes.BASE_TYPE_VIDEO),
    AUDIO(MimeTypes.BASE_TYPE_AUDIO);


    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static boolean f17398f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final String f17400g;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.qm$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f17401a;

        static {
            int[] iArr = new int[qm.values().length];
            f17401a = iArr;
            try {
                iArr[qm.DEFINED_BY_JAVASCRIPT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f17401a[qm.HTML_DISPLAY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f17401a[qm.NATIVE_DISPLAY.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f17401a[qm.VIDEO.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f17401a[qm.AUDIO.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    static {
        f17398f = false;
        f17398f = qf.a("com.iab.omid.library.huawei.adsession.CreativeType");
    }

    qm(String str) {
        this.f17400g = str;
    }

    public static CreativeType a(qm qmVar) {
        if (!f17398f) {
            return null;
        }
        int i10 = AnonymousClass1.f17401a[qmVar.ordinal()];
        if (i10 == 1) {
            return CreativeType.DEFINED_BY_JAVASCRIPT;
        }
        if (i10 == 2) {
            return CreativeType.HTML_DISPLAY;
        }
        if (i10 == 3) {
            return CreativeType.NATIVE_DISPLAY;
        }
        if (i10 == 4) {
            return CreativeType.VIDEO;
        }
        if (i10 != 5) {
            return null;
        }
        return CreativeType.AUDIO;
    }

    public static boolean a() {
        return f17398f;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.f17400g;
    }
}
