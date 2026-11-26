package fh;

import ah.x3;
import kg.g3;
import sh.q1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f0 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22921a;

    public /* synthetic */ f0(int i10) {
        this.f22921a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        switch (this.f22921a) {
            case 0:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                return String.valueOf(bVar.f22985c + iA);
            default:
                nh.u uVar = (nh.u) obj;
                q1 q1Var = (q1) obj2;
                if (((int) g3.f26778y0.t(true)) >= 0) {
                    cc.n nVar = x3.f1092a;
                    x3.f(uVar.f29189a, new ag.a(8, q1Var, uVar));
                }
                return cc.r.f5602a;
        }
    }
}
