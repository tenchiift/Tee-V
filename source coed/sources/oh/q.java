package oh;

import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashSet;
import sh.w4;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30560a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.a f30561b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30562c;

    public /* synthetic */ q(pc.a aVar, Object obj, int i10) {
        this.f30560a = i10;
        this.f30561b = aVar;
        this.f30562c = obj;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int i10 = this.f30560a;
        Object obj3 = this.f30562c;
        pc.a aVar = this.f30561b;
        switch (i10) {
            case 0:
                String str = (String) obj3;
                Collection collection = (Collection) obj2;
                String[] strArr = xa.k.f36809a;
                ah.a.f(127212636340224L, strArr);
                ah.a.f(127246996078592L, strArr);
                Iterator it = ((Collection) obj).iterator();
                while (it.hasNext()) {
                    ah.m1 m1VarQ = ((ng.e) it.next()).q();
                    m1VarQ.getClass();
                    ah.a.f(127195456471040L, strArr);
                    m1VarQ.e(dc.s.x0(new LinkedHashSet(dc.s.m0(m1VarQ.b(), str))));
                    cc.r rVar = cc.r.f5602a;
                    ah.e2.f761a.getClass();
                    ah.v1 v1Var = ah.e2.f769i;
                    v1Var.getClass();
                    cc.n nVar = ag.g0.f588c;
                    v1Var.f1057f.a();
                }
                Iterator it2 = collection.iterator();
                while (it2.hasNext()) {
                    ((ng.e) it2.next()).q().a(new jg.b(str, 2));
                }
                ah.e2.f761a.getClass();
                ah.i0.q(ah.e2.f765e);
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
            default:
                sh.g4 g4Var = (sh.g4) obj3;
                ng.e eVar = (ng.e) obj;
                ng.c cVar = (ng.c) obj2;
                ((ah.p1) aVar).invoke();
                if (g4Var.f32797e) {
                    w4 w4Var = g4Var.f32751b;
                    if (w4Var == null) {
                        w4Var = null;
                    }
                    w4Var.dismiss();
                }
                g4Var.f32800h.invoke(eVar, cVar);
                break;
        }
        return cc.r.f5602a;
    }
}
