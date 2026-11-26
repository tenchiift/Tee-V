package rh;

import ag.g0;
import ah.e2;
import ah.m1;
import ah.p0;
import ah.p2;
import ah.v1;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import kg.f3;
import kg.g3;
import og.i0;
import sh.o2;
import sh.q1;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import vh.e1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32237a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f32238b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f32239c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f32240d;

    public /* synthetic */ q(int i10, int i11, Object obj, Object obj2) {
        this.f32237a = i11;
        this.f32239c = obj;
        this.f32238b = i10;
        this.f32240d = obj2;
    }

    public /* synthetic */ q(q1 q1Var, int i10, pc.a aVar) {
        this.f32237a = 1;
        this.f32240d = q1Var;
        this.f32238b = i10;
        this.f32239c = aVar;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0088  */
    @Override // pc.a
    public final Object invoke() {
        boolean z10;
        boolean zL;
        switch (this.f32237a) {
            case 0:
                pc.a aVar = (pc.a) this.f32239c;
                int i10 = this.f32238b;
                ShowDescriptionView showDescriptionView = (ShowDescriptionView) this.f32240d;
                if (aVar == null) {
                    int i11 = ShowDescriptionView.U;
                } else if (i10 == showDescriptionView.f33814h.get()) {
                    aVar.invoke();
                }
                break;
            case 1:
                q1 q1Var = (q1) this.f32240d;
                int i12 = this.f32238b;
                pc.a<cc.r> aVar2 = (pc.a) this.f32239c;
                e2 e2Var = e2.f761a;
                e2Var.getClass();
                p2 p2Var = e2.f764d;
                ng.e eVar = q1Var.f33159e.f29190b;
                p2Var.getClass();
                m1 m1VarQ = eVar.q();
                m1VarQ.getClass();
                g3.f26686i.getClass();
                String str = (String) g3.a.h().get(Integer.valueOf(i12));
                if (str == null) {
                    str = (String) ((Map.Entry) g3.a.h().entrySet().iterator().next()).getValue();
                }
                m1VarQ.f905n = str;
                cc.r rVar = cc.r.f5602a;
                e2Var.getClass();
                v1 v1Var = e2.f769i;
                v1Var.getClass();
                cc.n nVar = g0.f588c;
                v1Var.f1057f.a();
                i0 i0Var = q1Var.f33159e.f29189a.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                i0Var.f30008n = i12;
                i0Var.a();
                q1Var.E(aVar2);
                break;
            default:
                List list = (List) this.f32239c;
                int i13 = this.f32238b;
                o2 o2Var = (o2) this.f32240d;
                AtomicInteger atomicInteger = e1.f35834a;
                e2.f761a.getClass();
                e2.f764d.getClass();
                int[] iArrF = p2.f();
                LinkedList linkedList = new LinkedList();
                ag.y<jh.j> yVar = e2.f768h.f741b.f25968d;
                ArrayList arrayList = new ArrayList();
                Iterator it = yVar.iterator();
                while (true) {
                    ag.y.a aVar3 = (ag.y.a) it;
                    if (!aVar3.hasNext()) {
                        break;
                    }
                    Object next = aVar3.next();
                    if (!((jh.j) next).f25966b.f29091a) {
                        arrayList.add(next);
                    }
                }
                int size = arrayList.size();
                int i14 = 0;
                while (i14 < size) {
                    Object obj = arrayList.get(i14);
                    i14++;
                    linkedList.offer((jh.j) obj);
                }
                g3.f26686i.getClass();
                if (g3.a.k()) {
                    Boolean bool = p0.f956a;
                    if (bool != null) {
                        zL = bool.booleanValue();
                    } else {
                        zL = g3.f26666e0.l(true);
                        p0.f956a = Boolean.valueOf(zL);
                    }
                    if (zL) {
                        z10 = false;
                    } else {
                        z10 = true;
                    }
                } else {
                    z10 = false;
                }
                boolean zA = f3.f26636x.a();
                while (true) {
                    jh.j jVar = (jh.j) linkedList.poll();
                    if (jVar == null || i13 != e1.f35837d.get() || ((e1.b(jVar.f25967c.f22868a, list) || (zA && e1.c(list, jVar.f25967c))) && !((Boolean) o2Var.invoke(jVar)).booleanValue())) {
                        break;
                    }
                    ag.y<jh.j> yVar2 = jVar.f25968d;
                    ArrayList arrayList2 = new ArrayList();
                    Iterator it2 = yVar2.iterator();
                    while (true) {
                        ag.y.a aVar4 = (ag.y.a) it2;
                        if (!aVar4.hasNext()) {
                            break;
                        }
                        Object next2 = aVar4.next();
                        jh.j jVar2 = (jh.j) next2;
                        ng.j jVar3 = jVar2.f25966b;
                        if (!jVar3.f29091a && jVar3 != ng.j.f29089o) {
                            e2.f761a.getClass();
                            if (!e2.f768h.z(jVar2)) {
                                int i15 = jVar2.f25969e;
                                if (i15 != 0) {
                                    if ((iArrF.length == 0) || dc.k.s(i15, iArrF)) {
                                    }
                                }
                                if (!jVar2.f25977n) {
                                    long j = jVar2.f25972h;
                                    cc.n nVar2 = g0.f588c;
                                    if (j >= System.currentTimeMillis() + g0.f586a && (z10 || !kotlin.jvm.internal.l.a(jVar2.f25978o, Boolean.TRUE))) {
                                        arrayList2.add(next2);
                                    }
                                }
                            }
                        }
                    }
                    int size2 = arrayList2.size();
                    int i16 = 0;
                    while (i16 < size2) {
                        Object obj2 = arrayList2.get(i16);
                        i16++;
                        linkedList.offer((jh.j) obj2);
                    }
                }
                break;
        }
        return cc.r.f5602a;
    }
}
