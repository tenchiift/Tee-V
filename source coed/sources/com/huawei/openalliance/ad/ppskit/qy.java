package com.huawei.openalliance.ad.ppskit;

import com.iab.omid.library.huawei.adsession.media.Position;
import com.iab.omid.library.huawei.adsession.media.VastProperties;

/* JADX INFO: loaded from: classes3.dex */
public class qy implements qq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static boolean f17459a = qf.a("com.iab.omid.library.huawei.adsession.media.VastProperties");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final boolean f17460b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final boolean f17461c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final VastProperties f17462d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final qx f17463e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Float f17464f;

    private qy(float f10, boolean z10, qx qxVar, VastProperties vastProperties) {
        this.f17460b = false;
        this.f17464f = Float.valueOf(0.0f);
        this.f17464f = Float.valueOf(f10);
        this.f17461c = z10;
        this.f17463e = qxVar;
        this.f17462d = vastProperties;
    }

    private qy(boolean z10, qx qxVar, VastProperties vastProperties) {
        this.f17460b = false;
        this.f17464f = Float.valueOf(0.0f);
        this.f17461c = z10;
        this.f17463e = qxVar;
        this.f17462d = vastProperties;
    }

    public static qy a(float f10, boolean z10, qx qxVar) {
        Position positionA;
        return new qy(f10, z10, qxVar, (qxVar == null || !a() || (positionA = qx.a(qxVar)) == null) ? null : VastProperties.createVastPropertiesForSkippableMedia(f10, z10, positionA));
    }

    public static qy a(boolean z10, qx qxVar) {
        Position positionA;
        return new qy(z10, qxVar, (qxVar == null || !a() || (positionA = qx.a(qxVar)) == null) ? null : VastProperties.createVastPropertiesForNonSkippableMedia(z10, positionA));
    }

    public static boolean a() {
        return f17459a;
    }

    public boolean b() {
        return false;
    }

    public Float c() {
        return this.f17464f;
    }

    public boolean d() {
        return this.f17461c;
    }

    public qx e() {
        return this.f17463e;
    }

    public VastProperties f() {
        return this.f17462d;
    }
}
