package kg;

import ah.k5;
import ah.x3;
import android.app.Activity;
import android.os.Handler;
import java.util.AbstractMap;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26865a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26866b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26867c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26868d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f26869e;

    public /* synthetic */ n0(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f26865a = i10;
        this.f26867c = obj;
        this.f26866b = obj2;
        this.f26868d = obj3;
        this.f26869e = obj4;
    }

    public /* synthetic */ n0(k kVar, z0 z0Var, z0 z0Var2, z0 z0Var3) {
        this.f26865a = 1;
        this.f26866b = z0Var;
        this.f26867c = kVar;
        this.f26868d = z0Var2;
        this.f26869e = z0Var3;
    }

    /* JADX WARN: Code duplicated, block: B:36:0x00d9  */
    @Override // pc.a
    public final Object invoke() throws Throwable {
        long j;
        boolean z10;
        boolean zL;
        int i10 = this.f26865a;
        int i11 = 1;
        Object obj = this.f26869e;
        Object obj2 = this.f26868d;
        Object obj3 = this.f26866b;
        Object obj4 = this.f26867c;
        switch (i10) {
            case 0:
                v0.e((k) obj4, (z0) obj3, (z0) obj2, (sh.h) obj);
                return Boolean.TRUE;
            case 1:
                z0 z0Var = (z0) obj3;
                k kVar = (k) obj4;
                z0 z0Var2 = (z0) obj2;
                z0 z0Var3 = (z0) obj;
                pc.l<k, cc.r> lVar = z0Var.f27001p;
                if (lVar != null) {
                    kVar.j = new g0(kVar, z0Var2, z0Var3, i11);
                    lVar.invoke(kVar);
                } else {
                    pc.l<k, cc.r> lVar2 = z0Var.f27000o;
                    if (lVar2 != null) {
                        lVar2.invoke(kVar);
                    }
                    if (!v0.d(kVar, z0Var2, null)) {
                        v0.e(kVar, z0Var2, z0Var, null);
                    }
                }
                return cc.r.f5602a;
            case 2:
                Activity activity = (Activity) obj4;
                x3.d(activity, 2, true, new oh.i(activity, (lh.f) obj3, (cc.n) obj2, (pc.a) obj));
                return cc.r.f5602a;
            case 3:
                th.c cVar = (th.c) obj3;
                sh.x xVar = (sh.x) obj2;
                th.c.C0367c c0367c = (th.c.C0367c) dc.s.j0((List) obj4);
                ArrayList<Object> arrayList = new ArrayList<>();
                if (c0367c == null) {
                    cVar.r(arrayList);
                    j = 0;
                } else {
                    ng.c cVar2 = c0367c.f34486a;
                    boolean z11 = cVar2 instanceof ng.i;
                    if (z11) {
                        ng.i iVar = (ng.i) cVar2;
                        j = 0;
                        if (iVar.f29074i == ah.c.f697d) {
                            Collection collection = iVar.f29075k;
                            if (collection == null) {
                                collection = dc.u.f21755a;
                            }
                            arrayList.addAll(vh.c0.f(collection, null));
                        }
                    } else {
                        j = 0;
                    }
                    if (z11) {
                        switch (((ng.i) cVar2).f29074i.ordinal()) {
                            case 0:
                                th.c.m(arrayList);
                                break;
                            case 1:
                                th.c.n(arrayList);
                                break;
                            case 2:
                                ah.b bVarE = ah.k.f868a.e(3);
                                AbstractMap abstractMap = bVarE.f653e;
                                AbstractMap abstractMap2 = bVarE.f652d;
                                AbstractMap abstractMap3 = bVarE.f651c;
                                AbstractMap abstractMap4 = bVarE.f650b;
                                arrayList.add(new ng.i(ah.c.f711s, (String) null, 6));
                                if (((int) g3.P0.t(true)) >= 0) {
                                    arrayList.add(new ng.i(ah.c.f713v, (String) null, 6));
                                }
                                if (!abstractMap4.isEmpty()) {
                                    ng.i iVar2 = new ng.i(ah.c.f700g, (String) null, 6);
                                    iVar2.q(abstractMap4.values());
                                    arrayList.add(iVar2);
                                }
                                if (!abstractMap3.isEmpty()) {
                                    ng.i iVar3 = new ng.i(ah.c.j, (String) null, 6);
                                    iVar3.q(abstractMap3.values());
                                    arrayList.add(iVar3);
                                }
                                if (!abstractMap2.isEmpty()) {
                                    ng.i iVar4 = new ng.i(ah.c.f705m, (String) null, 6);
                                    iVar4.q(abstractMap2.values());
                                    arrayList.add(iVar4);
                                }
                                if (!abstractMap.isEmpty()) {
                                    ng.i iVar5 = new ng.i(ah.c.f708p, (String) null, 6);
                                    iVar5.q(abstractMap.values());
                                    arrayList.add(iVar5);
                                }
                                break;
                            case 3:
                            default:
                                cc.n nVar = ag.g0.f588c;
                                break;
                            case 4:
                                arrayList.addAll(th.c.o(1));
                                break;
                            case 5:
                                arrayList.addAll(th.c.o(2));
                                break;
                            case 6:
                                arrayList.addAll(th.c.o(3));
                                break;
                            case 7:
                                arrayList.addAll(th.c.s(1));
                                break;
                            case 8:
                                arrayList.addAll(th.c.s(2));
                                break;
                            case 9:
                                arrayList.addAll(th.c.s(3));
                                break;
                            case 10:
                                arrayList.addAll(th.c.l(1));
                                break;
                            case 11:
                                arrayList.addAll(th.c.l(2));
                                break;
                            case 12:
                                arrayList.addAll(th.c.l(3));
                                break;
                            case 13:
                                arrayList.addAll(th.c.p(1));
                                break;
                            case 14:
                                arrayList.addAll(th.c.p(2));
                                break;
                            case 15:
                                arrayList.addAll(th.c.p(3));
                                break;
                            case 16:
                                arrayList.addAll(th.c.j(1));
                                break;
                            case 17:
                                arrayList.addAll(th.c.j(2));
                                break;
                            case 18:
                                arrayList.addAll(th.c.j(3));
                                break;
                            case 19:
                                arrayList.addAll(th.c.q(1));
                                break;
                            case 20:
                                arrayList.addAll(th.c.q(2));
                                break;
                            case 21:
                                arrayList.addAll(th.c.q(3));
                                break;
                            case 22:
                                arrayList.addAll(ah.k.f868a.c());
                                break;
                            case 23:
                                ah.k kVar2 = ah.k.f868a;
                                ArrayList arrayList2 = new ArrayList();
                                g3.f26686i.getClass();
                                if (g3.a.k()) {
                                    Boolean bool = ah.p0.f956a;
                                    if (bool != null) {
                                        zL = bool.booleanValue();
                                    } else {
                                        zL = g3.f26666e0.l(true);
                                        ah.p0.f956a = Boolean.valueOf(zL);
                                    }
                                    if (zL) {
                                        z10 = false;
                                    } else {
                                        z10 = true;
                                    }
                                } else {
                                    z10 = false;
                                }
                                for (cg.v.a aVar : k5.b(Arrays.asList((byte) 1, (byte) 2))) {
                                    ah.e2.f761a.getClass();
                                    ah.i0 i0Var = ah.e2.f765e;
                                    fg.c cVar3 = aVar.f5916f;
                                    ng.e eVarH = ah.i0.h(i0Var, cVar3.f22876i);
                                    if (eVarH != null && (z10 || !eVarH.r())) {
                                        if (cVar3.f22874g > eVarH.p()) {
                                            long j10 = cVar3.f22875h;
                                            cc.n nVar2 = ag.g0.f588c;
                                            if (j10 < System.currentTimeMillis() + ag.g0.f586a) {
                                                arrayList2.add(new ng.h(cVar3));
                                            }
                                        }
                                    }
                                }
                                arrayList.addAll(arrayList2);
                                break;
                        }
                    } else if (cVar2 != null) {
                        ah.e2.f761a.getClass();
                        arrayList.addAll(ah.i0.l(ah.e2.f765e, cVar2, true, 60));
                    } else {
                        ng.e eVar = c0367c.f34487b;
                        if (eVar != null) {
                            arrayList.addAll(th.c.g(ah.k.b(eVar, false, 6), new og.p(15)));
                        } else {
                            cc.n nVar3 = ag.g0.f588c;
                        }
                    }
                }
                xVar.b();
                cc.n nVar4 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                th.g gVar = new th.g(cVar, arrayList, obj);
                if (jLongValue <= j) {
                    ((Handler) ag.g0.f588c.getValue()).post(gVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(gVar, jLongValue);
                }
                return cc.r.f5602a;
            default:
                ng.c cVar4 = (ng.c) obj4;
                ah.e2.f761a.getClass();
                List listL = ah.i0.l(ah.e2.f765e, cVar4, false, 62);
                cc.n nVar5 = ag.g0.f588c;
                Integer num2 = -1;
                long jLongValue2 = num2.longValue();
                uh.g.a aVar2 = new uh.g.a((sh.x) obj3, cVar4, (uh.g) obj2, listL, (ng.e) obj);
                if (jLongValue2 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(aVar2);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar2, jLongValue2);
                }
                return cc.r.f5602a;
        }
    }
}
