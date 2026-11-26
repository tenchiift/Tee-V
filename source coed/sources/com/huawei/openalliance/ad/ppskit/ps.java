package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;

/* JADX INFO: loaded from: classes3.dex */
public class ps implements qe {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17305a = "OmPresent";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private qa f17306b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private qp f17307c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f17308d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f17309e = true;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f17310f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f17311g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f17312h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f17313i = false;

    @Override // com.huawei.openalliance.ad.ppskit.qe
    public void a() {
        if (this.f17312h) {
            this.f17309e = true;
            this.f17310f = false;
            this.f17311g = false;
            qa qaVar = this.f17306b;
            if (qaVar != null) {
                qaVar.b();
            }
            qp qpVar = this.f17307c;
            if (qpVar != null) {
                qpVar.c();
            }
            this.f17312h = false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void a(float f10) {
        if (lw.a()) {
            lw.a(f17305a, "onProgress, isAllowRepeat= %s, isVideoComplete= %s", Boolean.valueOf(this.f17309e), Boolean.valueOf(this.f17310f));
        }
        if (this.f17309e || !this.f17310f) {
            qa qaVar = this.f17306b;
            if (qaVar instanceof qd) {
                ((qd) qaVar).a(f10);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void a(float f10, boolean z10) {
        if (!this.f17309e && this.f17310f) {
            lw.c(f17305a, "start: Video completed");
            return;
        }
        qa qaVar = this.f17306b;
        if (qaVar instanceof qd) {
            ((qd) qaVar).a(f10, z10);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qe
    public void a(Context context, AdContentData adContentData, pp ppVar, boolean z10) {
        if ((adContentData != null ? adContentData.ah() : null) == null) {
            lw.b(f17305a, "om is null, no initialization is required");
            return;
        }
        if (this.f17312h) {
            return;
        }
        lw.b(f17305a, "init omPresent");
        this.f17307c = pu.a(context, adContentData, ppVar, z10);
        qa qaVarA = pz.a(adContentData);
        this.f17306b = qaVarA;
        qaVarA.a(this.f17307c);
        this.f17308d = z10;
        this.f17312h = true;
        this.f17313i = false;
        this.f17311g = false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void a(View view) {
        if (this.f17308d) {
            return;
        }
        qp qpVar = this.f17307c;
        if (qpVar == null) {
            lw.b(f17305a, "AdSessionAgent is null");
        } else {
            qpVar.a(view);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void a(View view, qo qoVar, String str) {
        qp qpVar = this.f17307c;
        if (qpVar == null) {
            return;
        }
        qpVar.a(view, qoVar, str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void a(qn qnVar, String str) {
        qp qpVar = this.f17307c;
        if (qpVar == null) {
            return;
        }
        qpVar.a(qnVar, str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.qu
    public void a(qy qyVar) {
        lw.b(f17305a, "load VastPropertiesWrapper");
        if (this.f17309e || !this.f17311g) {
            qa qaVar = this.f17306b;
            if (qaVar instanceof pv) {
                ((pv) qaVar).a(qyVar);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void a(ra raVar) {
        qa qaVar = this.f17306b;
        if (qaVar instanceof qd) {
            ((qd) qaVar).a(raVar);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void a(rb rbVar) {
        qa qaVar = this.f17306b;
        if (qaVar instanceof qd) {
            ((qd) qaVar).a(rbVar);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void a(rd rdVar) {
        if (!this.f17309e && this.f17310f) {
            lw.c(f17305a, "loaded: Video completed");
            return;
        }
        if (this.f17313i) {
            if (lw.a()) {
                lw.a(f17305a, "Already loaded");
            }
        } else {
            qa qaVar = this.f17306b;
            if (qaVar instanceof qd) {
                ((qd) qaVar).a(rdVar);
            }
            this.f17313i = true;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qe
    public void a(boolean z10) {
        this.f17309e = z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void b() {
        qp qpVar = this.f17307c;
        if (qpVar == null) {
            lw.b(f17305a, "AdSessionAgent is null");
        } else {
            qpVar.b();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void b(float f10) {
        if (!this.f17309e && this.f17310f) {
            lw.c(f17305a, "volumeChange: Video completed");
            return;
        }
        qa qaVar = this.f17306b;
        if (qaVar instanceof qd) {
            ((qd) qaVar).b(f10);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void b(View view) {
        qp qpVar = this.f17307c;
        if (qpVar == null) {
            return;
        }
        qpVar.b(view);
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void c() {
        qp qpVar = this.f17307c;
        if (qpVar == null) {
            return;
        }
        qpVar.c();
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void c(View view) {
        qp qpVar = this.f17307c;
        if (qpVar == null) {
            return;
        }
        qpVar.c(view);
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void d() {
        qp qpVar = this.f17307c;
        if (qpVar == null) {
            return;
        }
        qpVar.d();
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public ql e() {
        qp qpVar = this.f17307c;
        if (qpVar == null) {
            return null;
        }
        return qpVar.e();
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public String f() {
        qp qpVar = this.f17307c;
        if (qpVar == null) {
            return null;
        }
        return qpVar.f();
    }

    @Override // com.huawei.openalliance.ad.ppskit.qu
    public void g() {
        if (this.f17311g) {
            return;
        }
        qa qaVar = this.f17306b;
        if (qaVar instanceof pv) {
            ((pv) qaVar).g();
            this.f17311g = true;
        }
        qa qaVar2 = this.f17306b;
        if (qaVar2 instanceof qd) {
            ((qd) qaVar2).e();
            this.f17311g = true;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qu
    public void h() {
        lw.b(f17305a, "load");
        if (this.f17309e || !this.f17311g) {
            qa qaVar = this.f17306b;
            if (qaVar instanceof pv) {
                ((pv) qaVar).h();
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void i() {
        lw.a(f17305a, "complete");
        if (this.f17309e || !this.f17310f) {
            qa qaVar = this.f17306b;
            if (qaVar instanceof qd) {
                ((qd) qaVar).i();
                this.f17310f = true;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void j() {
        if (this.f17309e || !this.f17310f) {
            qa qaVar = this.f17306b;
            if (qaVar instanceof qd) {
                ((qd) qaVar).j();
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void k() {
        if (this.f17309e || !this.f17310f) {
            qa qaVar = this.f17306b;
            if (qaVar instanceof qd) {
                ((qd) qaVar).k();
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void l() {
        qa qaVar = this.f17306b;
        if (qaVar instanceof qd) {
            ((qd) qaVar).l();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void m() {
        if (lw.a()) {
            lw.a(f17305a, com.huawei.openalliance.ad.ppskit.constant.fv.f15055z);
        }
        if (!this.f17309e && this.f17310f) {
            lw.c(f17305a, "pause: Video completed");
            return;
        }
        qa qaVar = this.f17306b;
        if (qaVar instanceof qd) {
            ((qd) qaVar).m();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qz
    public void n() {
        if (!this.f17309e && this.f17310f) {
            lw.c(f17305a, "resume: Video completed");
            return;
        }
        qa qaVar = this.f17306b;
        if (qaVar instanceof qd) {
            ((qd) qaVar).n();
        }
    }
}
