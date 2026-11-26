package ah;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1115a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1116b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1117c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f1118d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f1119e;

    public /* synthetic */ y1(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f1115a = i10;
        this.f1116b = obj;
        this.f1117c = obj2;
        this.f1118d = obj3;
        this.f1119e = obj4;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f1115a) {
            case 0:
                ag.e0 e0Var = (ag.e0) this.f1116b;
                ScheduledThreadPoolExecutor scheduledThreadPoolExecutor = (ScheduledThreadPoolExecutor) this.f1117c;
                l5 l5Var = (l5) this.f1118d;
                a1 a1Var = (a1) this.f1119e;
                e0Var.invoke();
                Iterator it = Collections.singletonList(e2.f764d).iterator();
                while (it.hasNext()) {
                    try {
                        ((p2) it.next()).a();
                    } catch (Exception e10) {
                        og.b0.b(e10);
                    }
                }
                if (kg.f3.f26629p0.a() && !vh.p.h()) {
                    int i10 = jg.a.f25653b | 1;
                    if (i10 != jg.a.f25653b) {
                        jg.a.f25653b = i10;
                        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                        d1.b(new bg.d(2));
                    }
                    cc.n nVar = ag.g0.f588c;
                    do {
                        try {
                            Thread.sleep(200L);
                            break;
                        } catch (InterruptedException unused) {
                        }
                    } while (!vh.p.h());
                    int i11 = jg.a.f25653b & (-2);
                    if (i11 != jg.a.f25653b) {
                        jg.a.f25653b = i11;
                        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList2 = d1.f732a;
                        d1.b(new bg.d(2));
                    }
                }
                scheduledThreadPoolExecutor.schedule(new c2(l5Var, 0), 10L, TimeUnit.MILLISECONDS);
                Iterator it2 = Arrays.asList(e2.f769i, e2.f765e, e2.f766f, e2.f767g, e2.f768h).iterator();
                while (it2.hasNext()) {
                    try {
                        ((p) it2.next()).a();
                    } catch (Exception e11) {
                        og.b0.b(e11);
                    }
                }
                a1Var.invoke();
                break;
            default:
                List<ng.c> list = (List) this.f1116b;
                vg.m0 m0Var = (vg.m0) this.f1117c;
                List list2 = (List) this.f1118d;
                ArrayList arrayList = (ArrayList) this.f1119e;
                for (ng.c cVar : list) {
                    vg.g0 g0Var = (vg.g0) m0Var.f35686f.getValue();
                    String[] strArr = xa.k.f36809a;
                    vg.g0.o(g0Var, dc.b0.f(new cc.j(a.f(77244986818560L, strArr), a.f(77266461655040L, strArr)), new cc.j(a.f(77283641524224L, strArr), a.f(77313706295296L, strArr)), new cc.j(a.f(77386720739328L, strArr), cVar.f29019c), new cc.j(a.f(77412490543104L, strArr), a.f(77498389889024L, strArr))), new fh.f(m0Var, list2, arrayList, 5), 0, false, 28);
                }
                break;
        }
    }
}
