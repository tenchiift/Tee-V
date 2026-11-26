package oh;

import android.app.Activity;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30375a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f30376b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a f30377c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f30378d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f30379e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ Object f30380f;

    public /* synthetic */ j(ng.c cVar, Activity activity, List list, pc.a aVar, String str) {
        this.f30378d = cVar;
        this.f30376b = activity;
        this.f30379e = list;
        this.f30377c = aVar;
        this.f30380f = str;
    }

    public /* synthetic */ j(ng.e eVar, Activity activity, pc.a aVar, pc.l lVar, pc.l lVar2) {
        this.f30378d = eVar;
        this.f30376b = activity;
        this.f30377c = aVar;
        this.f30379e = lVar;
        this.f30380f = lVar2;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30375a;
        Object obj = this.f30380f;
        Object obj2 = this.f30379e;
        final pc.a aVar = this.f30377c;
        Activity activity = this.f30376b;
        Object obj3 = this.f30378d;
        switch (i10) {
            case 0:
                final ng.c cVar = (ng.c) obj3;
                final List list = (List) obj2;
                final String str = (String) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename);
                ah.a.f(125726577655808L, xa.k.f36809a);
                sh.a3 a3Var = new sh.a3(string, false, null, 14);
                sh.a3.p(a3Var, cVar.f29018b, 2);
                a3Var.q(activity, null, new pc.l() { // from class: oh.o
                    @Override // pc.l
                    public final Object invoke(Object obj4) {
                        String[] strArr = xa.k.f36809a;
                        ah.a.f(125709397786624L, strArr);
                        String strE = ag.h0.E((String) obj4);
                        if (strE == null) {
                            return cc.r.f5602a;
                        }
                        ng.c cVar2 = cVar;
                        if (!strE.equals(cVar2.f29018b)) {
                            ah.e2.f761a.getClass();
                            List listJ = ah.i0.j(ah.e2.f765e, 5);
                            ArrayList arrayList = new ArrayList(dc.m.O(listJ));
                            Iterator it = listJ.iterator();
                            while (it.hasNext()) {
                                arrayList.add(((ng.c) it.next()).p());
                            }
                            ArrayList arrayList2 = new ArrayList();
                            int size = arrayList.size();
                            int i11 = 0;
                            while (i11 < size) {
                                Object obj5 = arrayList.get(i11);
                                i11++;
                                if (kotlin.jvm.internal.l.a(((ah.r) obj5).f993g, cVar2.f29018b)) {
                                    arrayList2.add(obj5);
                                }
                            }
                            int size2 = arrayList2.size();
                            int i12 = 0;
                            while (i12 < size2) {
                                Object obj6 = arrayList2.get(i12);
                                i12++;
                                ah.r rVar = (ah.r) obj6;
                                rVar.getClass();
                                ah.a.f(125687922950144L, strArr);
                                rVar.f993g = strE;
                                cc.r rVar2 = cc.r.f5602a;
                                ah.e2.f761a.getClass();
                                ah.e2.f769i.m();
                            }
                            for (cg.z zVar : list) {
                                String strC = zVar.c();
                                String str2 = str;
                                if (kotlin.jvm.internal.l.a(strC, str2)) {
                                    zVar.e(xc.l.t(str2, cVar2.f29018b, strE, false));
                                }
                            }
                            pc.a aVar2 = aVar;
                            if (aVar2 != null) {
                                aVar2.invoke();
                            }
                        }
                        return cc.r.f5602a;
                    }
                });
                break;
            default:
                c1.a(activity, (ng.e) obj3, aVar, (pc.l) obj2, (pc.l) obj);
                break;
        }
        return cc.r.f5602a;
    }
}
