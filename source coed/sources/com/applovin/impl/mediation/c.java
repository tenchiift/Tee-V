package com.applovin.impl.mediation;

import com.applovin.impl.e3;

/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f7349a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f7350b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final a f7351c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private com.applovin.impl.i0 f7352d;

    public interface a {
        void a(e3 e3Var);
    }

    public c(com.applovin.impl.sdk.l lVar, a aVar) {
        this.f7349a = lVar;
        this.f7350b = lVar.Q();
        this.f7351c = aVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(e3 e3Var) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7350b.a("AdHiddenCallbackTimeoutManager", "Timing out...");
        }
        this.f7351c.a(e3Var);
    }

    public void a() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7350b.a("AdHiddenCallbackTimeoutManager", "Cancelling timeout");
        }
        com.applovin.impl.i0 i0Var = this.f7352d;
        if (i0Var != null) {
            i0Var.a();
            this.f7352d = null;
        }
    }

    public void a(e3 e3Var, long j) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7350b.a("AdHiddenCallbackTimeoutManager", androidx.appcompat.app.s.e("Scheduling in ", j, "ms..."));
        }
        this.f7352d = com.applovin.impl.i0.a(j, this.f7349a, new r(0, this, e3Var));
    }
}
