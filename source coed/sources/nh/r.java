package nh;

import ag.g0;
import ah.e2;
import ah.i0;
import android.app.Activity;
import android.os.Handler;
import sh.a3;
import studio.scillarium.ottnavigator.R;
import wh.k0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f29170a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ boolean f29171b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f29172c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f29173d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f29174e;

    public /* synthetic */ r(ng.h hVar, ng.e eVar, boolean z10, Activity activity) {
        this.f29172c = hVar;
        this.f29173d = eVar;
        this.f29171b = z10;
        this.f29174e = activity;
    }

    public /* synthetic */ r(k0 k0Var, boolean z10, String str, String str2) {
        this.f29172c = k0Var;
        this.f29171b = z10;
        this.f29173d = str;
        this.f29174e = str2;
    }

    @Override // pc.a
    public final Object invoke() {
        String strR;
        int i10 = this.f29170a;
        String strM = null;
        Object obj = this.f29174e;
        Object obj2 = this.f29173d;
        Object obj3 = this.f29172c;
        switch (i10) {
            case 0:
                ng.h hVarU = (ng.h) obj3;
                ng.e eVar = (ng.e) obj2;
                Activity activity = (Activity) obj;
                og.a0 a0Var = og.a0.f29882a;
                og.a0.a aVarD = og.a0.d(eVar.f29054m, false);
                boolean z10 = this.f29171b;
                if (z10) {
                    if (hVarU == null) {
                        e2.f761a.getClass();
                        hVarU = i0.u(e2.f765e, eVar, false, 0L, 4);
                    }
                    og.m mVarA = og.a0.a(eVar);
                    strM = mVarA != null ? mVarA.f(eVar) : null;
                    og.b0.g();
                } else {
                    if (aVarD != null) {
                        og.m mVar = aVarD.j;
                        if (mVar == null) {
                            mVar = null;
                        }
                        if (mVar != null) {
                            strM = mVar.m(eVar, hVarU, 0);
                        }
                    }
                    og.b0.d();
                }
                String str = strM;
                if (hVarU == null || (strR = hVarU.r()) == null) {
                    strR = eVar.f29045c;
                }
                String str2 = strR;
                cc.n nVar = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                t tVar = new t(eVar, str, activity, str2, z10);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(tVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(tVar, jLongValue);
                }
                break;
            default:
                final k0 k0Var = (k0) obj3;
                final String str3 = (String) obj2;
                final String str4 = (String) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password);
                ah.a.f(6189047873536L, xa.j.f36808a);
                a3 a3Var = new a3(string, false, null, 6);
                Activity activity2 = k0Var.f36490a;
                ch.f fVar = new ch.f(k0Var, 17);
                final boolean z11 = this.f29171b;
                a3Var.q(activity2, fVar, new pc.l() { // from class: wh.g0
                    @Override // pc.l
                    public final Object invoke(Object obj4) {
                        ah.a.f(6171868004352L, xa.j.f36808a);
                        k0Var.a(str3, (String) obj4, str4, z11);
                        return cc.r.f5602a;
                    }
                });
                break;
        }
        return cc.r.f5602a;
    }
}
