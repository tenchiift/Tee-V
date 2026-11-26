package jg;

import ah.d5;
import ah.e2;
import ah.h4;
import android.app.Activity;
import android.os.Handler;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import kg.g3;
import sh.h2;
import sh.q1.g;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25759a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25760b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25761c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f25762d;

    public /* synthetic */ q1(Object obj, Object obj2, Object obj3, int i10) {
        this.f25759a = i10;
        this.f25760b = obj;
        this.f25761c = obj2;
        this.f25762d = obj3;
    }

    @Override // pc.a
    public final Object invoke() throws IOException {
        long j;
        List listSingletonList;
        ag.y<jh.j> yVar;
        Object next;
        Object next2;
        int i10;
        int i11;
        int i12 = this.f25759a;
        long j10 = 0;
        String[] strArr = xa.k.f36809a;
        Object obj = null;
        Object obj2 = this.f25762d;
        Object obj3 = this.f25761c;
        Object obj4 = this.f25760b;
        switch (i12) {
            case 0:
                jh.j jVar = (jh.j) obj4;
                sh.x xVar = (sh.x) obj3;
                studio.scillarium.ottnavigator.f fVar = (studio.scillarium.ottnavigator.f) obj2;
                e2.f761a.getClass();
                d5 d5Var = e2.f768h;
                d5Var.getClass();
                if (jVar == null || jVar.f25967c.n()) {
                    j = 0;
                    listSingletonList = dc.u.f21755a;
                } else {
                    jh.j jVar2 = jVar.f25965a;
                    if (jVar2 == null || (yVar = jVar2.f25968d) == null) {
                        j = 0;
                    } else {
                        Iterator it = yVar.iterator();
                        while (true) {
                            ag.y.a aVar = (ag.y.a) it;
                            if (!aVar.hasNext()) {
                                j = j10;
                                next = null;
                                break;
                            }
                            next = aVar.next();
                            jh.j jVar3 = (jh.j) next;
                            if (kotlin.jvm.internal.l.a(jVar3.f25967c.f22868a, jVar.f25967c.f22868a)) {
                                fg.c cVar = jVar3.f25967c;
                                int i13 = cVar.j;
                                fg.c cVar2 = jVar.f25967c;
                                j = j10;
                                if (i13 == cVar2.j && cVar.f22877k == cVar2.f22877k && cVar.f22879m == cVar2.f22879m + 1) {
                                    break;
                                }
                            } else {
                                j = j10;
                            }
                            j10 = j;
                        }
                        jh.j jVar4 = (jh.j) next;
                        if (jVar4 != null) {
                            listSingletonList = Collections.singletonList(jVar4);
                        } else {
                            Iterator it2 = yVar.iterator();
                            while (true) {
                                ag.y.a aVar2 = (ag.y.a) it2;
                                if (!aVar2.hasNext()) {
                                    next2 = null;
                                    break;
                                }
                                next2 = aVar2.next();
                                jh.j jVar5 = (jh.j) next2;
                                if (kotlin.jvm.internal.l.a(jVar5.f25967c.f22868a, jVar.f25967c.f22868a)) {
                                    fg.c cVar3 = jVar5.f25967c;
                                    int i14 = cVar3.j;
                                    fg.c cVar4 = jVar.f25967c;
                                    if (i14 == cVar4.j && cVar3.f22877k == cVar4.f22877k + 1 && ((i11 = cVar3.f22879m) == 0 || i11 == 1)) {
                                        break;
                                    }
                                }
                            }
                            jh.j jVar6 = (jh.j) next2;
                            if (jVar6 != null) {
                                listSingletonList = Collections.singletonList(jVar6);
                            } else {
                                Iterator it3 = yVar.iterator();
                                while (true) {
                                    ag.y.a aVar3 = (ag.y.a) it3;
                                    if (!aVar3.hasNext()) {
                                        break;
                                    }
                                    Object next3 = aVar3.next();
                                    jh.j jVar7 = (jh.j) next3;
                                    if (kotlin.jvm.internal.l.a(jVar7.f25967c.f22868a, jVar.f25967c.f22868a)) {
                                        fg.c cVar5 = jVar7.f25967c;
                                        if (cVar5.j == jVar.f25967c.j + 1 && cVar5.f22877k == 1 && ((i10 = cVar5.f22879m) == 0 || i10 == 1)) {
                                            obj = next3;
                                            break;
                                        }
                                    }
                                }
                                jh.j jVar8 = (jh.j) obj;
                                if (jVar8 != null) {
                                    listSingletonList = Collections.singletonList(jVar8);
                                }
                            }
                        }
                    }
                    ArrayList arrayList = new ArrayList();
                    d5.q(d5Var, true, new h4(0, jVar, arrayList));
                    if (arrayList.size() > 1) {
                        dc.p.S(arrayList, new ah.j0(1));
                    }
                    cc.n nVar = ag.g0.f588c;
                    listSingletonList = arrayList;
                }
                jh.j jVar9 = (jh.j) dc.s.c0(listSingletonList);
                cc.n nVar2 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                studio.scillarium.ottnavigator.g.h hVar = new studio.scillarium.ottnavigator.g.h(xVar, jVar9, fVar);
                if (jLongValue <= j) {
                    ((Handler) ag.g0.f588c.getValue()).post(hVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(hVar, jLongValue);
                }
                break;
            case 1:
                oh.u.a((ng.c) obj4, (Activity) obj3, (pc.a) obj2);
                break;
            case 2:
                ng.c cVar6 = (ng.c) obj4;
                og.i iVar = (og.i) obj3;
                pc.a aVar4 = (pc.a) obj2;
                ah.r rVarP = cVar6.p();
                rVarP.getClass();
                ah.a.f(125408750075904L, strArr);
                rVarP.f988b = iVar.name();
                cc.r rVar = cc.r.f5602a;
                e2.f761a.getClass();
                e2.f769i.m();
                cVar6.f29017a = iVar;
                if (aVar4 != null) {
                    aVar4.invoke();
                }
                break;
            case 3:
                sh.q1 q1Var = (sh.q1) obj3;
                g3.a.c(g3.f26686i, g3.f26652b1, (String) obj4);
                q1Var.d();
                sh.q1 q1Var2 = new sh.q1(q1Var.f33159e);
                cc.n nVar3 = ag.g0.f588c;
                Integer num2 = -1;
                long jLongValue2 = num2.longValue();
                sh.q1.g gVar = q1Var2.new g((Activity) obj2);
                if (jLongValue2 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(gVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(gVar, jLongValue2);
                }
                break;
            case 4:
                ((h2) obj4).q((Activity) obj3, (List) obj2);
                break;
            default:
                String str = (String) obj4;
                vh.r0 r0Var = (vh.r0) obj2;
                og.a0.a aVar5 = r0Var.f35982b;
                if (!kotlin.jvm.internal.l.a(str, (String) obj3)) {
                    if (kotlin.jvm.internal.l.a(str, ah.a.f(10299331575808L, strArr))) {
                        aVar5.f29897m.i(ah.a.f(10320806412288L, strArr), null);
                    } else {
                        aVar5.f29897m.i(ah.a.f(10337986281472L, strArr), str);
                    }
                    vh.r0.d(null);
                }
                r0Var.e();
                break;
        }
        return cc.r.f5602a;
    }
}
