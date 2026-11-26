package oh;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class a2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p1 f30122a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f30123b;

    public a2(p1 p1Var, String str) {
        this.f30122a = p1Var;
        this.f30123b = str;
    }

    @Override // pc.a
    public final Object invoke() {
        p1 p1Var = this.f30122a;
        p1.c cVar = p1Var.V;
        if (cVar == null) {
            cVar = null;
        }
        mh.p<jh.j> pVar = cVar.j;
        List<jh.j> list = p1Var.f30487b0;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            List<String> listG = ((jh.j) obj).f25967c.g();
            if (listG != null) {
                List<String> list2 = listG;
                if (!(list2 instanceof Collection) || !list2.isEmpty()) {
                    Iterator<T> it = list2.iterator();
                    while (it.hasNext()) {
                        if (xc.l.r((String) it.next(), this.f30123b)) {
                            arrayList.add(obj);
                            break;
                        }
                    }
                }
            }
        }
        pVar.i(arrayList);
        return cc.r.f5602a;
    }
}
