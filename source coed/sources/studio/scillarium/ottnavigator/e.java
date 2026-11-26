package studio.scillarium.ottnavigator;

import ag.g0;
import ah.k5;
import android.os.Handler;
import cc.n;
import cc.r;
import jg.j0;
import og.i0;

/* JADX INFO: loaded from: classes4.dex */
public final class e implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ng.h f33536a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ i0 f33537b;

    public e(ng.h hVar, i0 i0Var) {
        this.f33536a = hVar;
        this.f33537b = i0Var;
    }

    @Override // pc.a
    public final Object invoke() {
        ng.h hVar = this.f33536a;
        Integer numE = k5.e(null, hVar.A(), 1);
        int iIntValue = numE != null ? numE.intValue() : 0;
        if (iIntValue > 30 && iIntValue < hVar.q()) {
            n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            j0 j0Var = new j0(iIntValue, this.f33537b);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(j0Var);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(j0Var, jLongValue);
            }
        }
        return r.f5602a;
    }
}
