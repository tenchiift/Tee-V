package ah;

import android.app.Activity;
import android.app.Application;
import android.os.Handler;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import rg.g.d;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c5 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f727a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f728b;

    public /* synthetic */ c5(Object obj, int i10) {
        this.f727a = i10;
        this.f728b = obj;
    }

    /* JADX WARN: Code duplicated, block: B:56:0x0165  */
    /* JADX WARN: Code duplicated, block: B:58:0x0178  */
    /* JADX WARN: Code duplicated, block: B:59:0x0184  */
    /* JADX WARN: Type inference failed for: r9v8, types: [java.lang.Object, java.util.Map] */
    @Override // pc.a
    public final Object invoke() {
        long jLongValue;
        oh.e1 e1Var;
        int i10 = 0;
        int i11 = 1;
        og.a0.a aVar = null;
        switch (this.f727a) {
            case 0:
                jh.j jVar = (jh.j) this.f728b;
                ArrayList arrayListA = jh.d0.a();
                String strE = jVar.f25967c.e();
                ArrayList arrayList = new ArrayList();
                int size = arrayListA.size();
                while (i10 < size) {
                    Object obj = arrayListA.get(i10);
                    i10++;
                    if (kotlin.jvm.internal.l.a(((jh.d0.a) obj).f25901a, strE)) {
                        arrayList.add(obj);
                    }
                }
                if (!arrayList.isEmpty()) {
                    arrayListA.removeAll(dc.s.A0(arrayList));
                    jh.d0.b(arrayListA);
                }
                return cc.r.f5602a;
            case 1:
                studio.scillarium.ottnavigator.b bVar = (studio.scillarium.ottnavigator.b) this.f728b;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                if (!kotlin.jvm.internal.l.a(bVar.getClass().getSuperclass().getSuperclass(), Application.class)) {
                    cc.n nVar = ag.g0.f588c;
                    xa.k.a(27947352195072L);
                    int i12 = jg.a.f25653b | 8192;
                    if (i12 != jg.a.f25653b) {
                        jg.a.f25653b = i12;
                        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                        d1.b(new bg.d(2));
                    }
                    e2.f761a.getClass();
                    e2.g();
                }
                return cc.r.f5602a;
            case 2:
                StudioActivity studioActivity = (StudioActivity) this.f728b;
                int i13 = StudioActivity.u;
                new sh.r2(studioActivity, null, null, new q(i11, studioActivity, aVar), 54);
                return cc.r.f5602a;
            case 3:
                kg.d0.b((kg.k) this.f728b);
                return cc.r.f5602a;
            case 4:
                ((sh.w0) this.f728b).invoke();
                return cc.r.f5602a;
            case 5:
                Activity activity = (Activity) this.f728b;
                e2.f761a.getClass();
                v1 v1Var = e2.f769i;
                v1Var.f1053b.a();
                v1Var.f1057f.a();
                v1Var.f1054c.a();
                v1Var.f1058g.a();
                cc.n nVar2 = ag.g0.f588c;
                v1Var.f1056e = System.currentTimeMillis() + ag.g0.f586a;
                boolean z10 = vh.m1.f35931a;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                a3.c.e(R.string.feature_requires_restart, activity, null);
                return cc.r.f5602a;
            case 6:
                oh.i1 i1Var = (oh.i1) this.f728b;
                ng.e eVar = i1Var.f30357b;
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l()) {
                    cc.n nVar3 = ag.g0.f588c;
                    Integer num = -1;
                    jLongValue = num.longValue();
                    e1Var = new oh.e1(i1Var);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(e1Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(e1Var, jLongValue);
                    }
                } else {
                    e2.f761a.getClass();
                    List listL = i0.l(e2.f765e, eVar.f29048f, false, 54);
                    if (!(listL instanceof Collection) || !listL.isEmpty()) {
                        Iterator it = listL.iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                break;
                            }
                            String str = (String) eVar.q().u.get("epgl");
                            if ((str == null ? null : new cc.j(xc.n.h0(str, ':'), xc.n.c0(':', str, str))) != null && (i10 = i10 + 1) < 0) {
                                dc.l.M();
                                throw null;
                            }
                        }
                    }
                    if (i10 >= 5) {
                        boolean z11 = vh.m1.f35931a;
                        Activity activity2 = i1Var.f30356a;
                        studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                        a3.c.e(R.string.feature_requires_premium, activity2, null);
                    } else {
                        cc.n nVar4 = ag.g0.f588c;
                        Integer num2 = -1;
                        jLongValue = num2.longValue();
                        e1Var = new oh.e1(i1Var);
                        if (jLongValue <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(e1Var);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(e1Var, jLongValue);
                        }
                    }
                }
                return cc.r.f5602a;
            case 7:
                pc.a<cc.r> aVar2 = ((oh.n1) this.f728b).f30453d;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                return cc.r.f5602a;
            case 8:
                ((oh.s2) this.f728b).Z();
                return cc.r.f5602a;
            case 9:
                oh.k4 k4Var = (oh.k4) this.f728b;
                cg.z zVar = kg.f3.f26632s;
                zVar.e(Boolean.valueOf(!zVar.a()));
                k4Var.f30410a.o0.f25894b = zVar.a();
                k4Var.f30410a.X(true);
                return cc.r.f5602a;
            case 10:
                qh.a aVar3 = (qh.a) this.f728b;
                boolean z12 = vh.m1.f35931a;
                vh.m1.A(aVar3.f31822a);
                return cc.r.f5602a;
            case 11:
                rg.g gVar = (rg.g) this.f728b;
                cc.n nVar5 = ag.g0.f588c;
                Integer num3 = -1;
                long jLongValue2 = num3.longValue();
                rg.g.d dVar = gVar.new d();
                if (jLongValue2 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(dVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(dVar, jLongValue2);
                }
                return cc.r.f5602a;
            case 12:
                return Float.valueOf(((uh.g) this.f728b).f34820a.getResources().getDimension(R.dimen.tv_guide_channel_width));
            case 13:
                vg.g0 g0Var = (vg.g0) this.f728b;
                g0Var.p(g0Var.h());
                return cc.r.f5602a;
            case 14:
                og.a0.a aVar4 = ((vg.e1) this.f728b).f30064a;
                return Integer.valueOf(ag.h0.A(5, ag.h0.E((aVar4 != null ? aVar4 : null).f29897m.d("pp:dur"))));
            case 15:
                ((lh.v) ((nh.u) this.f728b).f29189a.A.getValue()).i();
                return cc.r.f5602a;
            default:
                ((wh.e) this.f728b).b();
                return cc.r.f5602a;
        }
    }
}
