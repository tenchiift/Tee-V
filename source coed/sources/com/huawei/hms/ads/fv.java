package com.huawei.hms.ads;

import android.view.View;

/* JADX INFO: loaded from: classes3.dex */
public class fv extends fx {
    private a C;
    private boolean D;
    private int F;
    boolean I;
    private long L;
    private long S;
    boolean V;
    protected com.huawei.openalliance.ad.inter.data.l Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f12821a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f12822b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f12823c;

    public interface a {
        void B();

        void Code();

        void Code(long j, int i10);

        void I();

        void V();

        void V(long j, int i10);

        void Z();
    }

    public fv(View view, a aVar) {
        super(view);
        this.S = 500L;
        this.F = 50;
        this.D = false;
        this.f12822b = 100;
        this.f12823c = 10;
        this.V = false;
        this.I = false;
        this.C = aVar;
        this.L = com.huawei.openalliance.ad.utils.w.Code();
    }

    private void f() {
        if (this.D) {
            return;
        }
        ex.V("PPSLinkedViewMonitor", "viewShowStartRecord");
        this.D = true;
        this.L = System.currentTimeMillis();
        a aVar = this.C;
        if (aVar != null) {
            aVar.Code();
        }
    }

    private void g() {
        if (this.D) {
            ex.V("PPSLinkedViewMonitor", "viewShowEndRecord");
            this.D = false;
            long jCurrentTimeMillis = System.currentTimeMillis() - this.L;
            if (ex.Code()) {
                ex.Code("PPSLinkedViewMonitor", "max visible area percentage: %d duration: %d", Integer.valueOf(this.f12821a), Long.valueOf(jCurrentTimeMillis));
            }
            a aVar = this.C;
            if (aVar != null) {
                aVar.Code(jCurrentTimeMillis, this.f12821a);
            }
            this.f12821a = 0;
        }
    }

    public int B() {
        return this.f12821a;
    }

    @Override // com.huawei.hms.ads.fx
    public void Code() {
        a aVar = this.C;
        if (aVar != null) {
            aVar.V();
        }
    }

    @Override // com.huawei.hms.ads.fx
    public void Code(int i10) {
        ex.V("PPSLinkedViewMonitor", "onUpdateViewShowArea, percentage: %s", Integer.valueOf(i10));
        if (i10 > this.f12821a) {
            this.f12821a = i10;
        }
        if (i10 >= this.F) {
            f();
        } else {
            g();
        }
        V(i10);
    }

    @Override // com.huawei.hms.ads.fx
    public void Code(long j, int i10) {
        g();
        a aVar = this.C;
        if (aVar != null) {
            aVar.V(j, i10);
        }
        V(0);
    }

    public void Code(com.huawei.openalliance.ad.inter.data.l lVar) {
        this.Z = lVar;
        if (lVar == null || lVar.C() == null) {
            return;
        }
        com.huawei.openalliance.ad.inter.data.u uVarC = lVar.C();
        this.f12822b = uVarC.c();
        this.f12823c = Math.max(100 - uVarC.d(), 0);
    }

    public boolean Code(long j) {
        return j >= this.S && this.f12821a >= this.F;
    }

    public boolean F() {
        return e() >= V();
    }

    public int I() {
        return this.f12823c;
    }

    public int V() {
        return this.f12822b;
    }

    public void V(int i10) {
        a aVar;
        if (i10 >= V()) {
            this.I = false;
            if (this.V) {
                return;
            }
            this.V = true;
            a aVar2 = this.C;
            if (aVar2 != null) {
                aVar2.I();
                return;
            }
            return;
        }
        this.V = false;
        if (i10 > 100 - I()) {
            if (this.I && (aVar = this.C) != null) {
                aVar.B();
            }
            this.I = false;
            return;
        }
        if (this.I) {
            return;
        }
        this.I = true;
        a aVar3 = this.C;
        if (aVar3 != null) {
            aVar3.Z();
        }
    }

    public void V(long j, int i10) {
        this.F = i10;
        this.S = j;
    }
}
