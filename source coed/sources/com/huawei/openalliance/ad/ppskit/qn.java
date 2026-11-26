package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.ErrorType;
import com.unity3d.services.core.device.MimeTypes;

/* JADX INFO: loaded from: classes3.dex */
public enum qn implements qq {
    GENERIC("generic"),
    VIDEO(MimeTypes.BASE_TYPE_VIDEO);


    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final boolean f17404c = qf.a("com.iab.omid.library.huawei.adsession.ErrorType");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f17406d;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.qn$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f17407a;

        static {
            int[] iArr = new int[qn.values().length];
            f17407a = iArr;
            try {
                iArr[qn.GENERIC.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f17407a[qn.VIDEO.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    qn(String str) {
        this.f17406d = str;
    }

    public static ErrorType a(qn qnVar) {
        if (!f17404c) {
            return null;
        }
        int i10 = AnonymousClass1.f17407a[qnVar.ordinal()];
        if (i10 == 1) {
            return ErrorType.GENERIC;
        }
        if (i10 != 2) {
            return null;
        }
        return ErrorType.VIDEO;
    }

    public static boolean a() {
        return f17404c;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.f17406d;
    }
}
