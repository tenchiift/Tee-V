package lh;

import ag.g0;
import ah.e2;
import ah.m1;
import ah.v1;
import android.app.Activity;
import java.util.Collection;
import java.util.Iterator;
import oh.u3;
import vh.h0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27948a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27949b;

    public /* synthetic */ o(Object obj, int i10) {
        this.f27948a = i10;
        this.f27949b = obj;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int i10 = this.f27948a;
        String[] strArr = xa.k.f36809a;
        Object obj3 = this.f27949b;
        switch (i10) {
            case 0:
                Activity activity = (Activity) obj;
                ah.a.f(114456583471104L, strArr);
                ah.a.f(114473763340288L, strArr);
                e2.f761a.getClass();
                jh.j jVarO = e2.f768h.o(((cg.z) obj3).c());
                if (jVarO != null) {
                    u3.b(activity, jVarO, null, false, null, 28);
                }
                break;
            case 1:
                pc.a aVar = (pc.a) obj3;
                Collection collection = (Collection) obj2;
                ah.a.f(126568391245824L, strArr);
                ah.a.f(126602750984192L, strArr);
                Iterator it = ((Collection) obj).iterator();
                while (it.hasNext()) {
                    m1 m1VarQ = ((ng.e) it.next()).q();
                    m1VarQ.getClass();
                    ah.a.f(126525441572864L, strArr);
                    m1VarQ.f899g = Boolean.TRUE;
                    cc.r rVar = cc.r.f5602a;
                    e2.f761a.getClass();
                    v1 v1Var = e2.f769i;
                    v1Var.getClass();
                    cc.n nVar = g0.f588c;
                    v1Var.f1057f.a();
                }
                Iterator it2 = collection.iterator();
                while (it2.hasNext()) {
                    m1 m1VarQ2 = ((ng.e) it2.next()).q();
                    m1VarQ2.getClass();
                    ah.a.f(126546916409344L, strArr);
                    m1VarQ2.f899g = null;
                    cc.r rVar2 = cc.r.f5602a;
                    e2.f761a.getClass();
                    v1 v1Var2 = e2.f769i;
                    v1Var2.getClass();
                    cc.n nVar2 = g0.f588c;
                    v1Var2.f1057f.a();
                }
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
            default:
                h0.h((Activity) obj3, (ng.e) obj, (ng.h) obj2);
                break;
        }
        return cc.r.f5602a;
    }
}
