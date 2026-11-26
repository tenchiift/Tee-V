package hh;

import ah.e2;
import android.app.Activity;
import java.util.List;
import kg.g3;
import oh.c1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24079a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24080b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f24081c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f24082d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f24083e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ Object f24084f;

    public /* synthetic */ j(Activity activity, ag.a0 a0Var, String str, pc.a aVar, pc.p pVar) {
        this.f24079a = 1;
        this.f24081c = activity;
        this.f24082d = a0Var;
        this.f24080b = str;
        this.f24083e = aVar;
        this.f24084f = pVar;
    }

    public /* synthetic */ j(Object obj, Object obj2, Object obj3, Object obj4, Object obj5, int i10) {
        this.f24079a = i10;
        this.f24081c = obj;
        this.f24080b = obj2;
        this.f24082d = obj3;
        this.f24083e = obj4;
        this.f24084f = obj5;
    }

    @Override // pc.a
    public final Object invoke() {
        final og.a0.a aVarD;
        int i10 = this.f24079a;
        Object obj = this.f24084f;
        Object obj2 = this.f24083e;
        Object obj3 = this.f24082d;
        Object obj4 = this.f24080b;
        Object obj5 = this.f24081c;
        switch (i10) {
            case 0:
                final o oVar = (o) obj5;
                final m mVar = (m) obj3;
                List<ng.e> list = ((o.a) obj2).f24110a;
                final z zVar = (z) obj;
                oVar.f24108i.add("loading from provider api, " + ((String) obj4) + "…");
                cc.n nVar = ag.g0.f588c;
                List<Integer> list2 = zVar.f24151c;
                if (list2 == null || list2.size() > 1) {
                    aVarD = null;
                } else {
                    og.a0 a0Var = og.a0.f29882a;
                    aVarD = og.a0.d(((Number) dc.s.b0(list2)).intValue(), true);
                }
                if (aVarD != null) {
                    og.m mVar2 = aVarD.j;
                    if (mVar2 == null) {
                        mVar2 = null;
                    }
                    int iX = mVar2.x();
                    if (iX != 1 && g3.N0.l(true)) {
                        e2 e2Var = e2.f761a;
                        dc.r rVar = new dc.r(dc.s.T(list, 5));
                        pc.l lVar = new pc.l(mVar, aVarD, zVar, oVar) { // from class: hh.l

                            /* JADX INFO: renamed from: a, reason: collision with root package name */
                            public final /* synthetic */ og.a0.a f24090a;

                            /* JADX INFO: renamed from: b, reason: collision with root package name */
                            public final /* synthetic */ z f24091b;

                            /* JADX INFO: renamed from: c, reason: collision with root package name */
                            public final /* synthetic */ o f24092c;

                            {
                                this.f24090a = aVarD;
                                this.f24091b = zVar;
                                this.f24092c = oVar;
                            }

                            @Override // pc.l
                            public final Object invoke(Object obj6) {
                                List list3 = (List) obj6;
                                og.a0.a aVar = this.f24090a;
                                if (aVar.f29895k) {
                                    og.m mVar3 = aVar.j;
                                    if (mVar3 == null) {
                                        mVar3 = null;
                                    }
                                    o oVar2 = this.f24092c;
                                    mVar3.H(list3, oVar2, new n(oVar2, this.f24091b));
                                }
                                return cc.r.f5602a;
                            }
                        };
                        e2Var.getClass();
                        e2.b(rVar, lVar, iX);
                    } else if (aVarD.f29895k) {
                        og.m mVar3 = aVarD.j;
                        (mVar3 != null ? mVar3 : null).H(list, oVar, new n(oVar, zVar));
                    }
                }
                break;
            case 1:
                f0.a((Activity) obj5, (ag.a0) obj3, (String) obj4, (pc.a) obj2, (pc.p) obj);
                break;
            default:
                c1.a((Activity) obj4, (ng.e) obj5, (pc.a) obj3, (pc.l) obj2, (pc.l) obj);
                break;
        }
        return cc.r.f5602a;
    }
}
