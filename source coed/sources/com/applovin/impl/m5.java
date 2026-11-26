package com.applovin.impl;

import android.app.Activity;
import android.text.TextUtils;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class m5 extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final List f7145g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Activity f7146h;

    public m5(List list, Activity activity, com.applovin.impl.sdk.l lVar) {
        super("TaskAutoInitAdapters", lVar, true);
        this.f7145g = list;
        this.f7146h = activity;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(m3 m3Var) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Auto-initing adapter: " + m3Var);
        }
        this.f7029a.U().a(m3Var, this.f7146h);
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.f7145g.size() > 0) {
            if (com.applovin.impl.sdk.p.a()) {
                com.applovin.impl.sdk.p pVar = this.f7031c;
                String str = this.f7030b;
                StringBuilder sb2 = new StringBuilder("Auto-initing ");
                sb2.append(this.f7145g.size());
                sb2.append(" adapters");
                sb2.append(this.f7029a.u0().c() ? " in test mode" : "");
                sb2.append("...");
                pVar.a(str, sb2.toString());
            }
            if (TextUtils.isEmpty(this.f7029a.X())) {
                this.f7029a.Q0();
            } else if (!this.f7029a.I0()) {
                com.applovin.impl.sdk.p.h("AppLovinSdk", "Auto-initing adapters for non-MAX mediation provider: " + this.f7029a.X());
            }
            if (this.f7146h == null) {
                com.applovin.impl.sdk.p.h("AppLovinSdk", "\n**********\nAttempting to init 3rd-party SDKs without an Activity instance.\n**********\n");
            }
            for (m3 m3Var : this.f7145g) {
                if (m3Var.s()) {
                    this.f7029a.s0().a(new ga(0, this, m3Var), f6.b.MEDIATION);
                } else {
                    this.f7029a.Q();
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f7029a.Q().a(this.f7030b, "Skipping eager auto-init for adapter " + m3Var);
                    }
                }
            }
        }
    }
}
