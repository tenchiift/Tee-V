package og;

import android.view.View;
import sh.p3;
import sh.q1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30083a;

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f30083a) {
            case 0:
                ah.a.f(99338298589184L, xa.k.f36809a);
                vg.o oVar = new vg.o(null, null, null, 15);
                oVar.f35752f = true;
                oVar.f35753g = Double.valueOf(168.0d);
                return oVar;
            case 1:
                ah.a.f(99711960743936L, xa.k.f36809a);
                vg.c0 c0Var = new vg.c0(null, null, null, 15);
                c0Var.f35755i = fh.a.f22891e;
                return c0Var;
            case 2:
                return new vg.t();
            case 3:
                new q1((nh.u) obj).w(true);
                return cc.r.f5602a;
            case 4:
                return new cc.o(319, null, null);
            case 5:
                return new p3.k((View) obj);
            case 6:
                return ((ng.h) obj).k();
            default:
                return obj;
        }
    }
}
