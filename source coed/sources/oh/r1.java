package oh;

import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30587a;

    public /* synthetic */ r1(int i10) {
        this.f30587a = i10;
    }

    public /* synthetic */ r1(Object obj, int i10) {
        this.f30587a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0044  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10;
        switch (this.f30587a) {
            case 0:
                return new gg.a(102);
            case 1:
                ((ah.d1.a) obj).i();
                return cc.r.f5602a;
            case 2:
                nh.u uVar = (nh.u) obj;
                if (kg.v0.a.f26953q) {
                    og.a0 a0Var = og.a0.f29882a;
                    if (!og.a0.f() || uVar.f29207t.isEmpty()) {
                        z10 = false;
                    } else {
                        z10 = true;
                    }
                } else {
                    z10 = false;
                }
                return Boolean.valueOf(z10);
            case 3:
                return new sh.r2.b((View) obj);
            case 4:
                return Boolean.TRUE;
            case 5:
                return new th.c.a((View) obj);
            default:
                ah.a.f(77502684856320L, xa.k.f36809a);
                ((Runnable) obj).run();
                return cc.r.f5602a;
        }
    }
}
