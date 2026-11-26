package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.media.InteractionType;

/* JADX INFO: loaded from: classes3.dex */
public enum qv implements qq {
    CLICK("click"),
    INVITATION_ACCEPTED("invitationAccept");


    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static boolean f17438d;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    String f17440c;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.qv$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f17441a;

        static {
            int[] iArr = new int[qv.values().length];
            f17441a = iArr;
            try {
                iArr[qv.CLICK.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f17441a[qv.INVITATION_ACCEPTED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    static {
        f17438d = false;
        f17438d = qf.a("com.iab.omid.library.huawei.adsession.media.InteractionType");
    }

    qv(String str) {
        this.f17440c = str;
    }

    public static InteractionType a(qv qvVar) {
        if (!f17438d) {
            return null;
        }
        int i10 = AnonymousClass1.f17441a[qvVar.ordinal()];
        if (i10 == 1) {
            return InteractionType.CLICK;
        }
        if (i10 != 2) {
            return null;
        }
        return InteractionType.INVITATION_ACCEPTED;
    }

    public static boolean a() {
        return f17438d;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.f17440c;
    }
}
