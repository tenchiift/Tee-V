package com.applovin.impl;

import android.app.Activity;
import com.applovin.sdk.AppLovinSdk;
import com.applovin.sdk.AppLovinSdkConfiguration;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class e6 extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6523g;

    public e6(com.applovin.impl.sdk.l lVar) {
        super("TaskInitializeSdk", lVar, true);
        this.f6523g = lVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(boolean z10, r2 r2Var, Exception exc) {
        if (exc != null) {
            this.f6523g.E().a("license_validation", exc);
        }
        this.f6523g.s0().a(new v6(this.f6523g, r2Var, exc));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e() {
        this.f6523g.U().a(this.f6523g.e().b());
    }

    private void f() {
        if (this.f6523g.U().c()) {
            return;
        }
        Activity activityW0 = this.f6523g.w0();
        if (activityW0 != null) {
            this.f6523g.U().a(activityW0);
            return;
        }
        this.f6523g.E().a(f2.L0, this.f7030b + ":maybeInitializeAdapters()");
        this.f6523g.s0().a(new u6(this.f6523g, true, "initializeAdapters", new c5.o1(this, 1)), f6.b.CORE, TimeUnit.SECONDS.toMillis(1L));
    }

    private void g() {
        String str;
        String str2;
        boolean zC = this.f6523g.q0().c();
        Map mapP = this.f6523g.B().p();
        Map mapM = this.f6523g.B().M();
        String strA = zC ? this.f6523g.B().f().a() : "<Enable verbose logging to see the GAID to use for test devices - https://monetization-support.applovin.com/hc/en-us/articles/236114328-How-can-I-expose-verbose-logging-for-the-SDK>";
        if (zC) {
            str = mapP.get("idfv") + " (use this for test devices)";
        } else {
            str = "<Enable verbose logging to see the App Set ID to use for test devices - https://monetization-support.applovin.com/hc/en-us/articles/236114328-How-can-I-expose-verbose-logging-for-the-SDK>";
        }
        x2 x2Var = new x2();
        x2Var.a().a("=====AppLovin SDK=====");
        x2Var.a("===SDK Versions===").a("Version", AppLovinSdk.VERSION).a("Plugin Version", this.f6523g.a(z4.R3)).a("Ad Review Version", j.b()).a("OM SDK Version", this.f6523g.g0().c());
        x2Var.a("===Device Info===").a("OS", q7.d()).a("GAID", strA).a("App Set ID", str).a("Model", mapP.get("model")).a("Locale", mapP.get("locale")).a("Emulator", mapP.get("sim")).a("Tablet", mapP.get("is_tablet"));
        x2Var.a("===App Info===").a("Application ID", mapM.get("package_name")).a("Target SDK", mapM.get("target_sdk"));
        x2Var.a("===SDK Settings===").a("SDK Key", this.f6523g.k0()).a("Mediation Provider", this.f6523g.X()).a("TG", p7.a(this.f6523g)).a("MD", this.f6523g.a(z4.f9152t)).a("Test Mode On", Boolean.valueOf(this.f6523g.u0().c())).a("Verbose Logging On", Boolean.valueOf(zC));
        x2Var.a("===Privacy States===\nPlease review AppLovin MAX documentation to be compliant with regional privacy policies.").a(q0.a(a()));
        x2Var.a("===MAX Terms and Privcay Policy Flow===");
        v0 v0VarY = this.f6523g.y();
        boolean zJ = v0VarY.j();
        x2Var.a("Enabled", Boolean.valueOf(zJ));
        if (zJ) {
            AppLovinSdkConfiguration.ConsentFlowUserGeography consentFlowUserGeography = this.f6523g.w().getConsentFlowUserGeography();
            AppLovinSdkConfiguration.ConsentFlowUserGeography consentFlowUserGeographyD = v0VarY.d();
            AppLovinSdkConfiguration.ConsentFlowUserGeography consentFlowUserGeography2 = AppLovinSdkConfiguration.ConsentFlowUserGeography.GDPR;
            String str3 = "Other";
            if (consentFlowUserGeography == consentFlowUserGeography2) {
                str2 = "GDPR";
            } else {
                str2 = consentFlowUserGeography == AppLovinSdkConfiguration.ConsentFlowUserGeography.OTHER ? "Other" : "Unknown";
            }
            x2Var.a("Consent Flow Geography", str2);
            if (q7.c(this.f6523g)) {
                if (consentFlowUserGeographyD == consentFlowUserGeography2) {
                    str3 = "GDPR";
                } else if (consentFlowUserGeography != AppLovinSdkConfiguration.ConsentFlowUserGeography.OTHER) {
                    str3 = "None";
                }
                x2Var.a("Debug User Geography", str3);
            }
        }
        x2Var.a("Privacy Policy URI", v0VarY.f()).a("Terms of Service URI", v0VarY.h());
        x2Var.a("===CMP (CONSENT MANAGEMENT PLATFORM)===").a(this.f6523g.t0().i());
        x2Var.a();
        com.applovin.impl.sdk.p.g("AppLovinSdk", x2Var.toString());
    }

    private void h() {
        Long l10 = (Long) this.f6523g.a(z4.f9193y);
        if (l10.longValue() < 0) {
            return;
        }
        Boolean bool = (Boolean) c5.a(b5.f6255i, Boolean.FALSE, com.applovin.impl.sdk.l.p());
        Boolean bool2 = (Boolean) this.f6523g.a(z4.f9201z);
        if (!bool.booleanValue() || bool2.booleanValue()) {
            this.f6523g.P().a(l10.longValue()).a(this.f6523g.s0().a("lv_task"), new c5.v(this));
        }
    }

    /* JADX WARN: Code duplicated, block: B:46:0x01da A[PHI: r5 r8 r9
      0x01da: PHI (r5v3 java.lang.StringBuilder) = (r5v2 java.lang.StringBuilder), (r5v5 java.lang.StringBuilder) binds: [B:45:0x01d8, B:32:0x016f] A[DONT_GENERATE, DONT_INLINE]
      0x01da: PHI (r8v18 com.applovin.impl.sdk.p) = (r8v14 com.applovin.impl.sdk.p), (r8v66 com.applovin.impl.sdk.p) binds: [B:45:0x01d8, B:32:0x016f] A[DONT_GENERATE, DONT_INLINE]
      0x01da: PHI (r9v9 java.lang.String) = (r9v8 java.lang.String), (r9v18 java.lang.String) binds: [B:45:0x01d8, B:32:0x016f] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // java.lang.Runnable
    public void run() {
        com.applovin.impl.sdk.p pVar;
        String str;
        StringBuilder sbD;
        String str2 = "failed";
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Initializing AppLovin SDK v" + AppLovinSdk.VERSION + "...");
        }
        try {
            this.f6523g.I().b(a());
            this.f6523g.I().e(a());
            this.f6523g.s0().a((k5) new l5(this.f6523g), f6.b.OTHER);
            this.f6523g.B().c0();
            this.f6523g.n0().c();
            this.f6523g.z().l();
            if (q7.c(this.f6523g)) {
                this.f6523g.a();
            }
            this.f6523g.Z0();
            g();
            f();
            this.f6523g.a(true);
            h();
            this.f6523g.h0().b();
            this.f6523g.l().maybeFireAppKilledWhilePlayingAdPostback();
            if (((Boolean) this.f6523g.a(z4.G2)).booleanValue()) {
                this.f6523g.Z().maybeFireAppKilledWhilePlayingMediatedAdPostback();
            }
            this.f6523g.G();
            this.f6523g.A().a();
            if (((Boolean) this.f6523g.a(z4.T2)).booleanValue()) {
                this.f6523g.z0().b();
            }
            if (((Boolean) this.f6523g.a(z4.f8995b1)).booleanValue()) {
                this.f6523g.i().b();
            } else {
                this.f6523g.i().g();
            }
            if (this.f6523g.W().g() || (((Boolean) this.f6523g.a(t3.F7)).booleanValue() && q7.c(this.f6523g) && this.f6523g.I0())) {
                this.f6523g.W().e();
            }
            this.f6523g.g0().i();
            if (com.applovin.impl.sdk.p.a()) {
                pVar = this.f7031c;
                str = this.f7030b;
                sbD = androidx.appcompat.app.q.d("AppLovin SDK ");
                sbD.append(AppLovinSdk.VERSION);
                sbD.append(" initialization ");
                if (this.f6523g.D0()) {
                    str2 = "succeeded";
                }
                sbD.append(str2);
                sbD.append(" in ");
                sbD.append(System.currentTimeMillis() - jCurrentTimeMillis);
                androidx.appcompat.app.q.f(sbD, "ms", pVar, str);
            }
        } catch (Throwable th2) {
            try {
                com.applovin.impl.sdk.p.c("AppLovinSdk", "Failed to initialize SDK!", th2);
                this.f6523g.a(false);
                a(th2);
                if (((Boolean) this.f6523g.a(z4.f9056i)).booleanValue()) {
                    this.f6523g.h0().a();
                }
                if (((Boolean) this.f6523g.a(z4.f9047h)).booleanValue()) {
                    this.f6523g.V0();
                }
                this.f6523g.g0().i();
                if (!com.applovin.impl.sdk.p.a()) {
                    return;
                }
                pVar = this.f7031c;
                str = this.f7030b;
                sbD = androidx.appcompat.app.q.d("AppLovin SDK ");
                sbD.append(AppLovinSdk.VERSION);
                sbD.append(" initialization ");
                if (this.f6523g.D0()) {
                    str2 = "succeeded";
                }
            } catch (Throwable th3) {
                this.f6523g.g0().i();
                if (com.applovin.impl.sdk.p.a()) {
                    com.applovin.impl.sdk.p pVar2 = this.f7031c;
                    String str3 = this.f7030b;
                    StringBuilder sb2 = new StringBuilder("AppLovin SDK ");
                    sb2.append(AppLovinSdk.VERSION);
                    sb2.append(" initialization ");
                    sb2.append(this.f6523g.D0() ? "succeeded" : "failed");
                    sb2.append(" in ");
                    sb2.append(System.currentTimeMillis() - jCurrentTimeMillis);
                    androidx.appcompat.app.q.f(sb2, "ms", pVar2, str3);
                }
                throw th3;
            }
        }
    }
}
