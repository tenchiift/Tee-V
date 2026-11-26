package lh;

import ah.d1;
import ah.p0;
import ah.q0;
import android.view.View;
import kg.f3;
import kg.g3;
import oh.p1;
import vh.h0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27946a;

    public /* synthetic */ m(int i10) {
        this.f27946a = i10;
    }

    public /* synthetic */ m(og.a0.a aVar) {
        this.f27946a = 5;
    }

    /* JADX WARN: Code duplicated, block: B:44:0x00dc  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10;
        boolean zL;
        int i10 = 15;
        switch (this.f27946a) {
            case 0:
                if (studio.scillarium.ottnavigator.c.b.f33489g.f33500c && (jg.a.f25653b & 2) == 2 && g3.B1.l(true)) {
                    Boolean bool = p0.f956a;
                    if (bool != null) {
                        zL = bool.booleanValue();
                    } else {
                        zL = g3.f26666e0.l(true);
                        p0.f956a = Boolean.valueOf(zL);
                    }
                    if (!zL && f3.f26626n0.a()) {
                        og.a0 a0Var = og.a0.f29882a;
                        z10 = og.a0.f();
                    }
                }
                return Boolean.valueOf(z10);
            case 1:
                ah.a.f(100261716557824L, xa.k.f36809a);
                return new vg.x(null, null, new q0(i10), 7);
            case 2:
                ah.a.f(99535867084800L, xa.k.f36809a);
                vg.a0 a0Var2 = new vg.a0(null, null, null, 15);
                a0Var2.u = ah.a.f(88716844466176L, xa.k.f36809a);
                return a0Var2;
            case 3:
                String[] strArr = xa.k.f36809a;
                ah.a.f(99724845645824L, strArr);
                return new vg.i(ah.a.f(78159814852608L, strArr), true);
            case 4:
                return new p1.b((View) obj);
            case 5:
                ah.a.f(130485401419776L, xa.k.f36809a);
                ((d1.a) obj).o();
                return cc.r.f5602a;
            case 6:
                h0.j((nh.u) obj, null, 6);
                return cc.r.f5602a;
            case 7:
                return ((og.a0.a) obj).f29889d;
            case 8:
                return ((ng.h) obj).k();
            default:
                Integer num = ((xg.c.a) obj).f36870d;
                return Integer.valueOf(-(num != null ? num.intValue() : 0));
        }
    }
}
