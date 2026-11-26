package jh;

import ag.h0;
import ah.b3;
import ah.c1;
import ah.d5;
import ah.z3;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final class c extends a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final og.a0.a f25888a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f25889b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f25890c = 1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f25891d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f25892e;

    public c(og.a0.a aVar, boolean z10) {
        this.f25888a = aVar;
        this.f25889b = z10;
        this.f25891d = aVar.f29886a;
        this.f25892e = aVar.f29889d;
    }

    @Override // jh.a
    public final int a() {
        return this.f25891d;
    }

    @Override // jh.a
    public final String b() {
        return this.f25892e;
    }

    @Override // jh.a
    public final int c() {
        return this.f25890c;
    }

    /* JADX WARN: Code duplicated, block: B:73:0x01c4  */
    /* JADX WARN: Code duplicated, block: B:76:0x01de A[LOOP:4: B:74:0x01d8->B:76:0x01de, LOOP_END] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v1, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r8v14 */
    /* JADX WARN: Type inference failed for: r8v15 */
    /* JADX WARN: Type inference failed for: r8v16 */
    /* JADX WARN: Type inference failed for: r8v2, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r8v3, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r8v5, types: [java.util.ArrayList] */
    @Override // jh.a
    public final ArrayList<j> d(d5.a aVar) {
        j jVar;
        List<j> listG;
        j jVar2;
        ArrayList<j> arrayList = new ArrayList<>();
        og.a0.a aVar2 = this.f25888a;
        if (aVar2.f29895k) {
            CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
            if (b3.d(aVar2)) {
                cc.n nVar = new cc.n(new c1(this, 5));
                og.m mVar = aVar2.j;
                if (mVar == null) {
                    mVar = null;
                }
                boolean z10 = true;
                int i10 = 0;
                boolean z11 = mVar.c() && g3.V2.l(true);
                if (!this.f25889b && z11) {
                    cc.n nVar2 = ag.g0.f588c;
                    mg.t.d dVar = (mg.t.d) nVar.getValue();
                    dVar.getClass();
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    if (h0.s(Integer.valueOf((int) g3.f26765v4.t(true))) + new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), dVar.f28450a.f28443a).lastModified() >= System.currentTimeMillis() + ag.g0.f586a) {
                        z10 = false;
                    }
                }
                ?? arrayList2 = dc.u.f21755a;
                if (!z10) {
                    ArrayList arrayListA = ((mg.t.d) nVar.getValue()).f28450a.a();
                    if (!arrayListA.isEmpty()) {
                        arrayList2 = new ArrayList(100);
                        HashMap map = new HashMap(arrayListA.size());
                        HashMap map2 = new HashMap(arrayListA.size());
                        int size = arrayListA.size();
                        while (i10 < size) {
                            Object obj = arrayListA.get(i10);
                            i10++;
                            cc.j jVar3 = (cc.j) obj;
                            List list = (List) jVar3.f5588a;
                            j jVar4 = (j) jVar3.f5589b;
                            j jVar5 = list.isEmpty() ? null : (j) map.get(list);
                            map.put(dc.s.m0(list, jVar4.f25967c.f22868a), jVar4);
                            if (jVar5 == null) {
                                arrayList2.add(jVar4);
                            } else {
                                Object arrayList3 = map2.get(jVar5);
                                if (arrayList3 == null) {
                                    arrayList3 = new ArrayList();
                                    map2.put(jVar5, arrayList3);
                                }
                                ((List) arrayList3).add(jVar4);
                                jVar4.f25965a = jVar5;
                            }
                        }
                        for (Map.Entry entry : map2.entrySet()) {
                            ((j) entry.getKey()).f25968d.addAll((List) entry.getValue());
                        }
                    }
                }
                boolean zIsEmpty = arrayList2.isEmpty();
                ?? r10 = arrayList2;
                if (zIsEmpty) {
                    og.m mVar2 = aVar2.j;
                    if (mVar2 == null) {
                        mVar2 = null;
                    }
                    listG = mVar2.G(null, aVar);
                    if (!listG.isEmpty()) {
                        b0.e(listG);
                        b0.b(listG);
                        if (z11) {
                            r10 = listG;
                            mg.t.d dVar2 = (mg.t.d) nVar.getValue();
                            dVar2.getClass();
                            ArrayList arrayList4 = new ArrayList(1000);
                            LinkedList linkedList = new LinkedList();
                            linkedList.addAll(listG);
                            while (!linkedList.isEmpty() && (jVar2 = (j) linkedList.poll()) != null) {
                                linkedList.addAll(jVar2.f25968d);
                                LinkedList linkedListL = jVar2.l();
                                ArrayList arrayList5 = new ArrayList(dc.m.O(linkedListL));
                                Iterator it = linkedListL.iterator();
                                while (it.hasNext()) {
                                    arrayList5.add(((j) it.next()).f25967c.f22868a);
                                }
                                arrayList4.add(new cc.j(arrayList5, jVar2));
                            }
                            mg.t.d.a aVar3 = dVar2.f28450a;
                            aVar3.getClass();
                            ag.g0.d(new gh.k(new z3(2, aVar3, arrayList4), 3));
                            r10 = listG;
                        }
                        r10 = listG;
                        if (!r10.isEmpty()) {
                            jVar = new j(null, ng.j.f29081f);
                            jVar.f25967c.f22868a = aVar2.f29889d;
                            arrayList.add(jVar);
                            for (j jVar6 : r10) {
                                jVar6.f25965a = jVar;
                                jVar.f25968d.add(jVar6);
                            }
                        }
                    }
                } else {
                    r10 = listG;
                    if (!r10.isEmpty()) {
                        jVar = new j(null, ng.j.f29081f);
                        jVar.f25967c.f22868a = aVar2.f29889d;
                        arrayList.add(jVar);
                        while (r2.hasNext()) {
                            jVar6.f25965a = jVar;
                            jVar.f25968d.add(jVar6);
                        }
                    }
                }
            }
        }
        return arrayList;
    }
}
