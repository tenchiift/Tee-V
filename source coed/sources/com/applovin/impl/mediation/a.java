package com.applovin.impl.mediation;

import android.app.Activity;
import android.os.Bundle;
import com.applovin.impl.e3;
import com.applovin.impl.q7;

/* JADX INFO: loaded from: classes.dex */
public class a extends com.applovin.impl.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.c f7209a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f7210b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f7211c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private InterfaceC0069a f7212d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private e3 f7213e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f7214f;

    /* JADX INFO: renamed from: com.applovin.impl.mediation.a$a, reason: collision with other inner class name */
    public interface InterfaceC0069a {
        void b(e3 e3Var);
    }

    public a(com.applovin.impl.sdk.l lVar) {
        this.f7210b = lVar.Q();
        this.f7209a = lVar.e();
        this.f7211c = q7.a(com.applovin.impl.sdk.l.p(), "AdActivityObserver", lVar);
    }

    public void a() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7210b.a("AdActivityObserver", "Cancelling...");
        }
        this.f7209a.b(this);
        this.f7212d = null;
        this.f7213e = null;
        this.f7214f = null;
    }

    public void a(e3 e3Var, InterfaceC0069a interfaceC0069a) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7210b.a("AdActivityObserver", "Starting for ad " + e3Var.getAdUnitId() + "...");
        }
        a();
        this.f7212d = interfaceC0069a;
        this.f7213e = e3Var;
        this.f7209a.a(this);
    }

    @Override // com.applovin.impl.b, android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
        if (activity.getClass().getName().equals(this.f7211c) && this.f7213e.C0()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7210b.a("AdActivityObserver", "App relaunched via launcher without an ad hidden callback, manually invoking ad hidden");
            }
            if (this.f7212d != null) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7210b.a("AdActivityObserver", "Invoking callback...");
                }
                this.f7212d.b(this.f7213e);
            }
            a();
            return;
        }
        if (this.f7214f == null) {
            this.f7214f = activity.getClass().getName();
            if (com.applovin.impl.sdk.p.a()) {
                androidx.appcompat.app.q.f(new StringBuilder("Started tracking ad Activity: "), this.f7214f, this.f7210b, "AdActivityObserver");
            }
        }
    }

    @Override // com.applovin.impl.b, android.app.Application.ActivityLifecycleCallbacks
    public void onActivityDestroyed(Activity activity) {
        if (activity.getClass().getName().equals(this.f7214f)) {
            if (com.applovin.impl.sdk.p.a()) {
                androidx.appcompat.app.q.f(new StringBuilder("Ad Activity destroyed: "), this.f7214f, this.f7210b, "AdActivityObserver");
            }
            if (this.f7212d != null) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7210b.a("AdActivityObserver", "Invoking callback...");
                }
                this.f7212d.b(this.f7213e);
            }
            a();
        }
    }
}
