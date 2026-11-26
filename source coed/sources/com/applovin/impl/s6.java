package com.applovin.impl;

import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinAdLoadListener;

/* JADX INFO: loaded from: classes.dex */
class s6 extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final v7 f8097g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final AppLovinAdLoadListener f8098h;

    public class a extends o6 {
        public a(com.applovin.impl.sdk.network.a aVar, com.applovin.impl.sdk.l lVar) {
            super(aVar, lVar);
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, int i10, String str2, q8 q8Var) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Unable to resolve VAST wrapper. Server returned " + i10);
            }
            s6.this.a(i10);
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, q8 q8Var, int i10) {
            this.f7029a.s0().a(k6.a(q8Var, s6.this.f8097g, s6.this.f8098h, s6.this.f7029a));
        }
    }

    public s6(v7 v7Var, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
        super("TaskResolveVastWrapper", lVar);
        this.f8098h = appLovinAdLoadListener;
        this.f8097g = v7Var;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i10) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.b(this.f7030b, "Failed to resolve VAST wrapper due to error code " + i10);
        }
        if (i10 != -1009) {
            d8.a(this.f8097g, this.f8098h, i10 == -1001 ? w7.TIMED_OUT : w7.GENERAL_WRAPPER_ERROR, i10, this.f7029a);
            return;
        }
        AppLovinAdLoadListener appLovinAdLoadListener = this.f8098h;
        if (appLovinAdLoadListener != null) {
            appLovinAdLoadListener.failedToReceiveAd(i10);
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        String strA = d8.a(this.f8097g);
        if (!StringUtils.isValidString(strA)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Resolving VAST failed. Could not find resolution URL");
            }
            a(-1);
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Resolving VAST ad with depth " + this.f8097g.d() + " at " + strA);
        }
        try {
            this.f7029a.s0().a(new a(com.applovin.impl.sdk.network.a.a(this.f7029a).b(strA).c("GET").a(q8.f7951f).a(((Integer) this.f7029a.a(z4.Z4)).intValue()).c(((Integer) this.f7029a.a(z4.f8991a5)).intValue()).a(false).a(), this.f7029a));
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Unable to resolve VAST wrapper", th2);
            }
            a(-1);
        }
    }
}
