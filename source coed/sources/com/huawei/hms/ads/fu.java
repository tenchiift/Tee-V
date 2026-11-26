package com.huawei.hms.ads;

import android.view.View;

/* JADX INFO: loaded from: classes3.dex */
public class fu extends fx {
    private static final String Code = "NativeViewMonitor";
    private boolean B;
    private long C;
    private long I;
    private int S;
    private ft V;
    private int Z;

    public fu(View view, ft ftVar) {
        super(view);
        this.I = 500L;
        this.Z = 50;
        this.B = false;
        this.V = ftVar;
        this.C = com.huawei.openalliance.ad.utils.w.Code();
    }

    private void B() {
        if (this.B) {
            return;
        }
        ex.V(Code, "viewShowStartRecord");
        this.B = true;
        this.C = System.currentTimeMillis();
        ft ftVar = this.V;
        if (ftVar != null) {
            ftVar.a_();
        }
    }

    private void C() {
        if (this.B) {
            ex.V(Code, "viewShowEndRecord");
            this.B = false;
            long jCurrentTimeMillis = System.currentTimeMillis() - this.C;
            if (ex.Code()) {
                ex.Code(Code, "max visible area percentage: %d duration: %d", Integer.valueOf(this.S), Long.valueOf(jCurrentTimeMillis));
            }
            ft ftVar = this.V;
            if (ftVar != null) {
                ftVar.Code(jCurrentTimeMillis, this.S);
            }
            this.S = 0;
        }
    }

    @Override // com.huawei.hms.ads.fx
    public void Code() {
        ft ftVar = this.V;
        if (ftVar != null) {
            ftVar.I();
        }
    }

    @Override // com.huawei.hms.ads.fx
    public void Code(int i10) {
        if (i10 > this.S) {
            this.S = i10;
        }
        if (i10 >= this.Z) {
            B();
        } else {
            C();
        }
    }

    @Override // com.huawei.hms.ads.fx
    public void Code(long j, int i10) {
        C();
        ft ftVar = this.V;
        if (ftVar != null) {
            ftVar.V(j, i10);
        }
    }

    public boolean Code(long j) {
        return j >= this.I && this.S >= this.Z;
    }

    public int I() {
        return this.S;
    }

    public void V() {
        this.Z = 50;
        this.I = 500L;
    }

    public void V(long j, int i10) {
        this.Z = i10;
        this.I = j;
    }

    public long Z() {
        return this.C;
    }
}
