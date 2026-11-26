package pg;

import com.google.android.exoplayer2.Format;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final class k extends e7.e {

    /* JADX INFO: renamed from: h1, reason: collision with root package name */
    public volatile long f31034h1;

    /* JADX INFO: renamed from: i1, reason: collision with root package name */
    public double f31035i1;

    /* JADX INFO: renamed from: j1, reason: collision with root package name */
    public boolean f31036j1;

    @Override // e7.e
    public final e7.e.a P(x5.e eVar, Format format, Format[] formatArr) {
        int i10;
        e7.e.a aVarP = super.P(eVar, format, formatArr);
        int i11 = aVarP.f22387b;
        return (g3.f26716n0.l(true) && "OMX.amlogic.avc.decoder.awesome".equals(eVar.f36719a) && ((i10 = aVarP.f22386a) < 1920 || i11 < 1089)) ? new e7.e.a(Math.max(i10, 1920), Math.max(i11, 1089), aVarP.f22388c) : aVarP;
    }

    @Override // e7.e
    public final void W(x5.c cVar, int i10, long j, long j10) {
        if (this.f31036j1) {
            super.W(cVar, i10, j, j10);
            return;
        }
        if (this.f31034h1 > 0) {
            long j11 = j - this.f31034h1;
            if (j11 > 0 && j11 >= 1001 && j11 <= 100000) {
                double d10 = 1000000.0d / j11;
                double d11 = this.f31035i1;
                if (d11 != 0.0d) {
                    d10 = (d10 * 0.15d) + (d11 * 0.85d);
                }
                this.f31035i1 = d10;
                cc.n nVar = p.f31064a;
                p.f31066c = d10;
            }
        }
        this.f31034h1 = j;
        super.W(cVar, i10, j, j10);
    }
}
