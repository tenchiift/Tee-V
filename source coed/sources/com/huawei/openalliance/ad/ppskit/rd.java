package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.media.Position;
import com.iab.omid.library.huawei.adsession.media.VastProperties;

/* JADX INFO: loaded from: classes3.dex */
public class rd implements qq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static boolean f17488a = qf.a("com.iab.omid.library.huawei.adsession.media.VastProperties");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final boolean f17489b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final boolean f17490c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final VastProperties f17491d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final rc f17492e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Float f17493f;

    private rd(float f10, boolean z10, rc rcVar, VastProperties vastProperties) {
        this.f17489b = false;
        this.f17493f = Float.valueOf(0.0f);
        this.f17493f = Float.valueOf(f10);
        this.f17490c = z10;
        this.f17492e = rcVar;
        this.f17491d = vastProperties;
    }

    private rd(boolean z10, rc rcVar, VastProperties vastProperties) {
        this.f17489b = false;
        this.f17493f = Float.valueOf(0.0f);
        this.f17490c = z10;
        this.f17492e = rcVar;
        this.f17491d = vastProperties;
    }

    public static rd a(float f10, boolean z10, rc rcVar) {
        Position positionA;
        return new rd(f10, z10, rcVar, (rcVar == null || !a() || (positionA = rc.a(rcVar)) == null) ? null : VastProperties.createVastPropertiesForSkippableMedia(f10, z10, positionA));
    }

    public static rd a(boolean z10, rc rcVar) {
        Position positionA;
        VastProperties vastPropertiesCreateVastPropertiesForNonSkippableMedia = null;
        if (!f17488a) {
            return null;
        }
        if (rcVar != null && rc.a() && (positionA = rc.a(rcVar)) != null) {
            vastPropertiesCreateVastPropertiesForNonSkippableMedia = VastProperties.createVastPropertiesForNonSkippableMedia(z10, positionA);
        }
        return new rd(z10, rcVar, vastPropertiesCreateVastPropertiesForNonSkippableMedia);
    }

    public static boolean a() {
        return f17488a;
    }

    public VastProperties b() {
        return this.f17491d;
    }
}
