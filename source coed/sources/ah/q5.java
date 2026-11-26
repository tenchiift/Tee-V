package ah;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class q5 extends p {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ag.z<String, a> f984b = new ag.z<>(3);

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final fg.c f985a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f986b;

        public a(fg.c cVar, boolean z10) {
            this.f985a = cVar;
            this.f986b = z10;
        }

        public final String a() {
            fg.c cVar = this.f985a;
            return cVar.f22876i + "/" + cVar.f22874g;
        }
    }

    @Override // ah.p
    public final void a() {
        Integer num = 20;
        long jDoubleValue = (long) (num.doubleValue() * 1000);
        Integer num2 = -1;
        b(new p5(this, 0), jDoubleValue, num2.longValue());
    }

    @Override // ah.p
    public final void c() {
    }

    public final void e(ng.h hVar, boolean z10) {
        a aVar = new a(hVar.A(), z10);
        String strA = aVar.a();
        ag.z<String, a> zVar = this.f984b;
        zVar.i(strA, aVar);
        if (z10) {
            cg.l lVar = cg.l.f5880q;
            List<a> listB = zVar.b(new m5(0));
            ArrayList arrayList = new ArrayList(dc.m.O(listB));
            Iterator<T> it = listB.iterator();
            while (it.hasNext()) {
                arrayList.add(((a) it.next()).f985a);
            }
            lVar.a(new cg.w((fg.c) null, (Map) null, new cg.t(arrayList), 7));
            return;
        }
        cg.l lVar2 = cg.l.f5881r;
        List<a> listB2 = zVar.b(new g4(1));
        ArrayList arrayList2 = new ArrayList(dc.m.O(listB2));
        Iterator<T> it2 = listB2.iterator();
        while (it2.hasNext()) {
            arrayList2.add(((a) it2.next()).f985a);
        }
        lVar2.a(new cg.w((fg.c) null, (Map) null, new cg.t(arrayList2), 7));
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [java.lang.Object, java.util.Map] */
    public final boolean f(fg.c cVar) {
        boolean z10 = false;
        if (this.f984b.f627a != 0) {
            ag.z<String, a> zVar = this.f984b;
            if (zVar.f627a != 0) {
                ?? r10 = zVar.f628b;
                if (r10 == 0) {
                    synchronized (zVar) {
                        try {
                            Collection<a> collectionValues = zVar.f629c.values();
                            if (!(collectionValues instanceof Collection) || !collectionValues.isEmpty()) {
                                for (a aVar : collectionValues) {
                                    if (kotlin.jvm.internal.l.a(aVar.f985a.f22876i, cVar.f22876i) && aVar.f985a.f22874g == cVar.f22874g) {
                                        z10 = true;
                                        break;
                                    }
                                }
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                    return z10;
                }
                Collection<a> collectionValues2 = r10.values();
                if (!(collectionValues2 instanceof Collection) || !collectionValues2.isEmpty()) {
                    for (a aVar2 : collectionValues2) {
                        if (kotlin.jvm.internal.l.a(aVar2.f985a.f22876i, cVar.f22876i) && aVar2.f985a.f22874g == cVar.f22874g) {
                            return true;
                        }
                    }
                }
            }
        }
        return false;
    }

    /* JADX WARN: Type inference failed for: r3v2, types: [java.lang.Object, java.util.Map] */
    public final cc.j<a, ng.e> g() {
        Object next;
        if (this.f984b.f627a != 0) {
            ag.z<String, a> zVar = this.f984b;
            t1 t1Var = new t1(2);
            if (zVar.f627a == 0) {
                next = null;
                break;
            }
            ?? r10 = zVar.f628b;
            if (r10 == 0) {
                synchronized (zVar) {
                    Iterator it = zVar.f629c.values().iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        Object next2 = it.next();
                        if (((Boolean) t1Var.invoke(next2)).booleanValue()) {
                            next = next2;
                            break;
                        }
                    }
                }
            } else {
                Iterator it2 = r10.values().iterator();
                do {
                    if (!it2.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it2.next();
                } while (!((Boolean) t1Var.invoke(next)).booleanValue());
            }
            a aVar = (a) next;
            if (aVar == null) {
                ag.z<String, a> zVar2 = this.f984b;
                List<a> listB = zVar2.b(new n5(0));
                ArrayList arrayList = new ArrayList(dc.m.O(listB));
                Iterator<T> it3 = listB.iterator();
                while (it3.hasNext()) {
                    arrayList.add(((a) it3.next()).a());
                }
                if (!arrayList.isEmpty()) {
                    zVar2.h(arrayList);
                    cg.l lVar = cg.l.f5880q;
                    List<a> listB2 = zVar2.b(new o5(0));
                    ArrayList arrayList2 = new ArrayList(dc.m.O(listB2));
                    Iterator<T> it4 = listB2.iterator();
                    while (it4.hasNext()) {
                        arrayList2.add(((a) it4.next()).f985a);
                    }
                    lVar.a(new cg.w((fg.c) null, (Map) null, new cg.t(arrayList2), 7));
                    cg.l lVar2 = cg.l.f5881r;
                    List<a> listB3 = zVar2.b(new f(2));
                    ArrayList arrayList3 = new ArrayList(dc.m.O(listB3));
                    Iterator<T> it5 = listB3.iterator();
                    while (it5.hasNext()) {
                        arrayList3.add(((a) it5.next()).f985a);
                    }
                    lVar2.a(new cg.w((fg.c) null, (Map) null, new cg.t(arrayList3), 7));
                    return null;
                }
            } else {
                this.f984b.i(aVar.a(), null);
                if (aVar.f986b) {
                    cg.l lVar3 = cg.l.f5880q;
                    List<a> listB4 = this.f984b.b(new c4(1));
                    ArrayList arrayList4 = new ArrayList(dc.m.O(listB4));
                    Iterator<T> it6 = listB4.iterator();
                    while (it6.hasNext()) {
                        arrayList4.add(((a) it6.next()).f985a);
                    }
                    lVar3.a(new cg.w((fg.c) null, (Map) null, new cg.t(arrayList4), 7));
                } else {
                    cg.l lVar4 = cg.l.f5881r;
                    List<a> listB5 = this.f984b.b(new d4(1));
                    ArrayList arrayList5 = new ArrayList(dc.m.O(listB5));
                    Iterator<T> it7 = listB5.iterator();
                    while (it7.hasNext()) {
                        arrayList5.add(((a) it7.next()).f985a);
                    }
                    lVar4.a(new cg.w((fg.c) null, (Map) null, new cg.t(arrayList5), 7));
                }
                e2.f761a.getClass();
                ng.e eVarH = i0.h(e2.f765e, aVar.f985a.f22876i);
                if (eVarH != null) {
                    return new cc.j(aVar, eVarH);
                }
            }
        }
        return null;
    }
}
