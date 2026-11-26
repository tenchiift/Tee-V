package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.media.InteractionType;

/* JADX INFO: loaded from: classes3.dex */
public enum ra implements qq {
    CLICK("click"),
    INVITATION_ACCEPTED("invitationAccept");


    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static boolean f17467d;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    String f17469c;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.ra$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f17470a;

        static {
            int[] iArr = new int[ra.values().length];
            f17470a = iArr;
            try {
                iArr[ra.CLICK.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f17470a[ra.INVITATION_ACCEPTED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    static {
        f17467d = false;
        f17467d = qf.a("com.iab.omid.library.huawei.adsession.media.InteractionType");
    }

    ra(String str) {
        this.f17469c = str;
    }

    public static InteractionType a(ra raVar) {
        if (!f17467d) {
            return null;
        }
        int i10 = AnonymousClass1.f17470a[raVar.ordinal()];
        if (i10 == 1) {
            return InteractionType.CLICK;
        }
        if (i10 != 2) {
            return null;
        }
        return InteractionType.INVITATION_ACCEPTED;
    }

    public static boolean a() {
        return f17467d;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.f17469c;
    }
}
