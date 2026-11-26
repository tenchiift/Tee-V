package pg;

import ag.g0;
import c7.c0;
import com.unity3d.services.core.di.ServiceProvider;

/* JADX INFO: loaded from: classes4.dex */
public final class q implements c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ a f31070a;

    public q(a aVar) {
        this.f31070a = aVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // c7.c0
    public final void b(c7.e eVar, c7.l lVar, boolean z10) {
        if (eVar instanceof c7.u) {
            c7.u uVar = (c7.u) eVar;
            String strValueOf = String.valueOf(uVar.getUri());
            cc.n nVar = p.f31064a;
            if (strValueOf.equals(p.f31068e)) {
                return;
            }
            p.f31068e = String.valueOf(uVar.getUri());
            cc.n nVar2 = g0.f588c;
        }
    }

    @Override // c7.c0
    public final void d(c7.l lVar, boolean z10) {
    }

    @Override // c7.c0
    public final void e(c7.l lVar, boolean z10, int i10) {
        a aVar = this.f31070a;
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (aVar.f30989b == 0) {
            aVar.f30989b = jCurrentTimeMillis;
            aVar.f30990c = jCurrentTimeMillis;
            aVar.f30994g = jCurrentTimeMillis;
            p.f31067d = null;
            cc.r rVar = cc.r.f5602a;
        }
        long j = i10;
        aVar.f30988a += j;
        aVar.f30993f += j;
        if (!aVar.f30992e && jCurrentTimeMillis - aVar.f30989b > 10000) {
            aVar.f30992e = true;
            aVar.f30989b = jCurrentTimeMillis;
            aVar.f30988a = 0L;
            aVar.f30993f = 0L;
            aVar.f30994g = jCurrentTimeMillis;
        }
        if (jCurrentTimeMillis - aVar.f30990c >= ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT) {
            double d10 = (jCurrentTimeMillis - aVar.f30994g) / 1000.0d;
            long j10 = d10 > 0.0d ? (long) ((aVar.f30993f * ((long) 8)) / d10) : 0L;
            if (aVar.f30992e) {
                double d11 = (jCurrentTimeMillis - aVar.f30989b) / 1000.0d;
                long j11 = d11 > 0.0d ? (long) ((aVar.f30988a * ((long) 8)) / d11) : 0L;
                if (aVar.f30991d != 0) {
                    j10 = (long) ((j11 * 0.6d) + (j10 * 0.4d));
                }
                aVar.f30991d = j10;
                p.f31067d = Integer.valueOf((int) j10);
                cc.r rVar2 = cc.r.f5602a;
            }
            aVar.f30993f = 0L;
            aVar.f30994g = jCurrentTimeMillis;
            aVar.f30990c = jCurrentTimeMillis;
        }
    }
}
