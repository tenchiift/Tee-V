package ag;

import ah.r0;
import ah.u1;
import ah.x3;
import android.app.Activity;
import android.os.Handler;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import kg.f3;
import kg.g3;
import oh.i1;
import sh.g2;
import sh.q1;
import studio.scillarium.ottnavigator.PlayerActivity;
import wh.t0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f562a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f563b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f564c;

    public /* synthetic */ a(int i10, Object obj, Object obj2) {
        this.f562a = i10;
        this.f563b = obj;
        this.f564c = obj2;
    }

    @Override // pc.a
    public final Object invoke() {
        ng.e eVar;
        String str;
        switch (this.f562a) {
            case 0:
                return new b((jg.f) this.f563b, (c) this.f564c);
            case 1:
                x3.h(1, (Activity) this.f563b, (pc.a) this.f564c);
                return cc.r.f5602a;
            case 2:
                studio.scillarium.ottnavigator.f fVar = (studio.scillarium.ottnavigator.f) this.f563b;
                fVar.f33561z = (Integer) this.f564c;
                cc.n nVar = g0.f588c;
                fVar.A = System.currentTimeMillis() + g0.f586a;
                return cc.r.f5602a;
            case 3:
                String str2 = (String) this.f563b;
                lh.v vVar = (lh.v) this.f564c;
                g3.a.c(g3.f26686i, g3.S1, str2);
                WeakReference<ng.e> weakReference = vVar.f27980h;
                if (weakReference != null && (eVar = weakReference.get()) != null) {
                    vVar.h();
                    vVar.g(eVar);
                }
                return cc.r.f5602a;
            case 4:
                ((pc.l) this.f563b).invoke((ng.c) this.f564c);
                return cc.r.f5602a;
            case 5:
                i1 i1Var = (i1) this.f563b;
                hh.v.b bVar = (hh.v.b) this.f564c;
                cc.n nVar2 = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                i1.a aVar = new i1.a(i1Var, bVar);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(aVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
                }
                return cc.r.f5602a;
            case 6:
                ((qh.a) this.f563b).f31824c.invoke((og.v) this.f564c);
                return cc.r.f5602a;
            case 7:
                rg.g gVar = (rg.g) this.f563b;
                String str3 = (String) this.f564c;
                nh.u uVar = gVar.f29996a;
                String strD = uVar.d(uVar.f29194f);
                if (strD == null) {
                    return cc.r.f5602a;
                }
                cc.n nVar3 = g0.f588c;
                Integer num2 = -1;
                long jLongValue2 = num2.longValue();
                rg.h hVar = new rg.h(gVar, strD, str3);
                if (jLongValue2 <= 0) {
                    ((Handler) g0.f588c.getValue()).post(hVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(hVar, jLongValue2);
                }
                return cc.r.f5602a;
            case 8:
                q1 q1Var = (q1) this.f563b;
                PlayerActivity playerActivity = ((nh.u) this.f564c).f29189a;
                q1.c cVar = q1.j;
                q1Var.p(playerActivity);
                return cc.r.f5602a;
            case 9:
                HashSet hashSet = (HashSet) this.f563b;
                g2 g2Var = (g2) this.f564c;
                if (!hashSet.isEmpty()) {
                    f3.f26608e.e(dc.s.h0(dc.s.x0(hashSet), ",", null, null, null, 62));
                    r0.b bVar2 = r0.f995a;
                    r0.d();
                    ah.k kVar = ah.k.f868a;
                    ah.k.a();
                    pc.a<cc.r> aVar2 = g2Var.f32794b;
                    if (aVar2 != null) {
                        aVar2.invoke();
                    }
                }
                return cc.r.f5602a;
            case 10:
                vh.r0 r0Var = (vh.r0) this.f563b;
                sh.x xVar = (sh.x) this.f564c;
                og.m mVar = r0Var.f35982b.j;
                if (mVar == null) {
                    mVar = null;
                }
                List<ng.e> listF = mVar.F();
                ArrayList arrayList = new ArrayList();
                Iterator<T> it = listF.iterator();
                while (it.hasNext()) {
                    ng.c cVar2 = ((ng.e) it.next()).f29048f;
                    String str4 = cVar2 != null ? cVar2.f29018b : null;
                    if (str4 != null) {
                        arrayList.add(str4);
                    }
                }
                List listR0 = dc.s.r0(dc.s.x0(dc.s.A0(arrayList)), new vh.r0.h());
                xVar.b();
                cc.n nVar4 = g0.f588c;
                Integer num3 = -1;
                long jLongValue3 = num3.longValue();
                vh.r0.g gVar2 = new vh.r0.g(listR0, r0Var);
                if (jLongValue3 <= 0) {
                    ((Handler) g0.f588c.getValue()).post(gVar2);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(gVar2, jLongValue3);
                }
                return cc.r.f5602a;
            default:
                String str5 = (String) this.f563b;
                u1 u1Var = (u1) this.f564c;
                t0 t0Var = wh.a.f36431a;
                if (t0Var == null || (str = t0Var.f36539a) == null) {
                    return cc.r.f5602a;
                }
                String[] strArr = xa.j.f36808a;
                wh.a.a(new ch.j(u1Var, 7), new zf.a(ah.a.f(2933462663168L, strArr), ah.a.f(2967822401536L, strArr), 4, dc.b0.g(new cc.j(ah.a.f(2985002270720L, strArr), str), new cc.j(ah.a.f(3019362009088L, strArr), str5))));
                return cc.r.f5602a;
        }
    }
}
