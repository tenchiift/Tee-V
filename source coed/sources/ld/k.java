package ld;

import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class k extends kotlin.jvm.internal.k implements pc.q {
    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.q
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        kd.p pVar = (kd.p) obj;
        long jLongValue = ((Number) obj2).longValue();
        List<cc.j> list = (List) obj3;
        m mVar = (m) this.receiver;
        CopyOnWriteArraySet copyOnWriteArraySet = mVar.f27700b;
        qd.d dVar = mVar.f27710m;
        Iterator it = mVar.f27701c.iterator();
        while (it.hasNext()) {
            ((ag.l) dVar.f31637a).b(new u((kd.d) it.next(), pVar, jLongValue, list));
        }
        if (!copyOnWriteArraySet.isEmpty()) {
            for (cc.j jVar : list) {
                String str = (String) jVar.f5588a;
                String str2 = (String) jVar.f5589b;
                kd.r rVarD = pVar.d(str);
                if (rVarD == null || !rVarD.a() || str2 == null) {
                    new t(0, str2, str);
                } else {
                    Iterator it2 = copyOnWriteArraySet.iterator();
                    while (it2.hasNext()) {
                        ((ag.l) dVar.f31637a).b(new s((kd.e) it2.next(), pVar, jLongValue, rVarD, str2));
                    }
                }
            }
        }
        return cc.r.f5602a;
    }
}
