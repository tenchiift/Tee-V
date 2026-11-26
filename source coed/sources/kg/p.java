package kg;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import oh.d4;

/* JADX INFO: loaded from: classes4.dex */
public final class p implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26877a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26878b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Serializable f26879c;

    public /* synthetic */ p(int i10, Serializable serializable, Object obj) {
        this.f26877a = i10;
        this.f26878b = obj;
        this.f26879c = serializable;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f26877a) {
            case 0:
                ArrayList arrayList = new ArrayList(((hh.o) this.f26878b).f24108i);
                int size = arrayList.size();
                kotlin.jvm.internal.y yVar = (kotlin.jvm.internal.y) this.f26879c;
                int i10 = size - yVar.f27029a;
                if (i10 < 1) {
                    return null;
                }
                yVar.f27029a = arrayList.size();
                return dc.s.t0(i10, arrayList);
            default:
                d4 d4Var = (d4) this.f26878b;
                jh.j jVar = d4Var.f30236l0;
                if (jVar == null) {
                    jVar = null;
                }
                ag.y<jh.j> yVar2 = jVar.f25968d;
                String str = (String) this.f26879c;
                ArrayList arrayList2 = new ArrayList();
                Iterator it = yVar2.iterator();
                while (true) {
                    ag.y.a aVar = (ag.y.a) it;
                    if (!aVar.hasNext()) {
                        break;
                    }
                    Object next = aVar.next();
                    List<String> listG = ((jh.j) next).f25967c.g();
                    if (listG != null) {
                        List<String> list = listG;
                        if (!(list instanceof Collection) || !list.isEmpty()) {
                            Iterator<T> it2 = list.iterator();
                            while (it2.hasNext()) {
                                if (xc.l.r((String) it2.next(), str)) {
                                    arrayList2.add(next);
                                    break;
                                }
                            }
                        }
                    }
                }
                ArrayList arrayList3 = new ArrayList(arrayList2);
                mh.p<jh.j> pVar = d4Var.f30230f0;
                if (pVar == null) {
                    pVar = null;
                }
                jh.c0 c0Var = d4Var.o0;
                jh.j jVar2 = d4Var.f30236l0;
                pVar.i(c0Var.a(jVar2 != null ? jVar2 : null, arrayList3));
                return cc.r.f5602a;
        }
    }
}
