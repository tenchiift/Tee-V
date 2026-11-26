package com.applovin.impl.mediation.ads;

import android.view.ViewGroup;
import com.applovin.impl.f3;
import com.applovin.impl.h8;
import com.applovin.impl.i8;
import com.applovin.impl.sdk.p;

/* JADX INFO: loaded from: classes.dex */
public class b implements i8.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f7294a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final f3 f7295b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final i8 f7296c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final h8 f7297d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final a.InterfaceC0070a f7298e;

    public b(f3 f3Var, ViewGroup viewGroup, a.InterfaceC0070a interfaceC0070a, com.applovin.impl.sdk.l lVar) {
        this.f7294a = lVar;
        this.f7295b = f3Var;
        this.f7298e = interfaceC0070a;
        this.f7297d = new h8(viewGroup, lVar);
        i8 i8Var = new i8(viewGroup, lVar, this);
        this.f7296c = i8Var;
        i8Var.a(f3Var);
        lVar.Q();
        if (p.a()) {
            lVar.Q().a("MaxNativeAdView", "Created new MaxNativeAdView (" + this + ")");
        }
    }

    private void a(long j) {
        if (this.f7295b.y0().compareAndSet(false, true)) {
            this.f7294a.Q();
            if (p.a()) {
                this.f7294a.Q().a("MaxNativeAdView", "Scheduling viewability impression for ad...");
            }
            this.f7294a.Z().processViewabilityAdImpressionPostback(this.f7295b, j, this.f7298e);
        }
    }

    public void a() {
        this.f7296c.b();
    }

    public f3 b() {
        return this.f7295b;
    }

    public void c() {
        this.f7294a.Q();
        if (p.a()) {
            this.f7294a.Q().a("MaxNativeAdView", "Handling view attached to window");
        }
        if (this.f7295b.x0().compareAndSet(false, true)) {
            this.f7294a.Q();
            if (p.a()) {
                this.f7294a.Q().a("MaxNativeAdView", "Scheduling impression for ad manually...");
            }
            if (this.f7295b.getNativeAd().isExpired()) {
                p.h("MaxNativeAdView", "Attempting to display an expired native ad. Check if an ad is expired before displaying using `MaxAd.getNativeAd().isExpired()`");
            } else {
                this.f7294a.f().a(this.f7295b);
            }
            this.f7294a.Z().processRawAdImpression(this.f7295b, this.f7298e);
        }
    }

    @Override // com.applovin.impl.i8.a
    public void onLogVisibilityImpression() {
        a(this.f7297d.a(this.f7295b));
    }
}
