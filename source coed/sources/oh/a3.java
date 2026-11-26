package oh;

import android.app.Activity;
import android.os.Handler;
import oh.h3.e;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a3 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ og.a0.a f30124a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f30125b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h3 f30126c;

    public /* synthetic */ a3(og.a0.a aVar, Activity activity, h3 h3Var) {
        this.f30124a = aVar;
        this.f30125b = activity;
        this.f30126c = h3Var;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String str = (String) obj;
        ah.a.f(130141804036096L, xa.k.f36809a);
        if (!xc.n.J(str)) {
            og.a0.a aVar = this.f30124a;
            if (!str.equals(aVar.f29889d)) {
                cc.n nVar = ag.g0.f588c;
                aVar.f29889d = str;
                og.a0 a0Var = og.a0.f29882a;
                kg.g3.f26686i.getClass();
                a0Var.o(aVar, kg.g3.a.f());
                Integer num = -1;
                long jLongValue = num.longValue();
                h3 h3Var = this.f30126c;
                h3.e eVar = h3Var.new e();
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(eVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(eVar, jLongValue);
                }
                if (aVar.f29895k) {
                    new sh.a(aVar, null, new ah.m2(h3Var, 10), 6).m(this.f30125b);
                }
            }
        }
        return cc.r.f5602a;
    }
}
