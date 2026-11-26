package v5;

import com.google.android.exoplayer2.Format;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class i implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<d0.a> f35133a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l5.w[] f35134b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f35135c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f35136d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f35137e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f35138f = -9223372036854775807L;

    public i(List<d0.a> list) {
        this.f35133a = list;
        this.f35134b = new l5.w[list.size()];
    }

    @Override // v5.j
    public final void b() {
        this.f35135c = false;
        this.f35138f = -9223372036854775807L;
    }

    @Override // v5.j
    public final void c(d7.x xVar) {
        boolean z10;
        boolean z11;
        if (this.f35135c) {
            if (this.f35136d == 2) {
                if (xVar.a() == 0) {
                    z11 = false;
                } else {
                    if (xVar.q() != 32) {
                        this.f35135c = false;
                    }
                    this.f35136d--;
                    z11 = this.f35135c;
                }
                if (!z11) {
                    return;
                }
            }
            if (this.f35136d == 1) {
                if (xVar.a() == 0) {
                    z10 = false;
                } else {
                    if (xVar.q() != 0) {
                        this.f35135c = false;
                    }
                    this.f35136d--;
                    z10 = this.f35135c;
                }
                if (!z10) {
                    return;
                }
            }
            int i10 = xVar.f21582b;
            int iA = xVar.a();
            for (l5.w wVar : this.f35134b) {
                xVar.A(i10);
                wVar.a(iA, xVar);
            }
            this.f35137e += iA;
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        int i10 = 0;
        while (true) {
            l5.w[] wVarArr = this.f35134b;
            if (i10 >= wVarArr.length) {
                return;
            }
            d0.a aVar = this.f35133a.get(i10);
            cVar.a();
            cVar.b();
            l5.w wVarB = jVar.b(cVar.f35086d, 3);
            Format.b bVar = new Format.b();
            cVar.b();
            bVar.f9439a = cVar.f35087e;
            bVar.f9448k = "application/dvbsubs";
            bVar.f9450m = Collections.singletonList(aVar.f35079b);
            bVar.f9441c = aVar.f35078a;
            wVarB.b(new Format(bVar));
            wVarArr[i10] = wVarB;
            i10++;
        }
    }

    @Override // v5.j
    public final void e() {
        if (this.f35135c) {
            if (this.f35138f != -9223372036854775807L) {
                for (l5.w wVar : this.f35134b) {
                    wVar.d(this.f35138f, 1, this.f35137e, 0, null);
                }
            }
            this.f35135c = false;
        }
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        if ((i10 & 4) == 0) {
            return;
        }
        this.f35135c = true;
        if (j != -9223372036854775807L) {
            this.f35138f = j;
        }
        this.f35137e = 0;
        this.f35136d = 2;
    }
}
