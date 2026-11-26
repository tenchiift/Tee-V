package hh;

import ah.e2;
import ah.y0;
import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import jg.j1;
import jg.j1.a;
import kg.c3;
import kg.m1;
import oh.h3;
import sh.a3;
import studio.scillarium.ottnavigator.EditProviderActivity;
import studio.scillarium.ottnavigator.R;
import vh.r0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24123a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24124b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f24125c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f24126d;

    public /* synthetic */ t(Object obj, Object obj2, Object obj3, int i10) {
        this.f24123a = i10;
        this.f24124b = obj;
        this.f24125c = obj2;
        this.f24126d = obj3;
    }

    public /* synthetic */ t(ArrayList arrayList, kg.k kVar, c3 c3Var) {
        this.f24123a = 2;
        this.f24124b = c3Var;
        this.f24126d = kVar;
        this.f24125c = arrayList;
    }

    @Override // pc.a
    public final Object invoke() throws IOException {
        String strF;
        int i10 = 1;
        switch (this.f24123a) {
            case 0:
                ag.m mVar = (ag.m) this.f24124b;
                ArrayList arrayList = (ArrayList) this.f24125c;
                v vVar = (v) this.f24126d;
                String strC = mVar.c();
                if (strC == null) {
                    strC = "";
                }
                List listB = mVar.b();
                if (listB == null) {
                    listB = dc.u.f21755a;
                }
                return Boolean.valueOf(arrayList.add(new v.a(vVar, strC, listB, mVar.c())));
            case 1:
                ng.e eVar = (ng.e) this.f24124b;
                j1 j1Var = (j1) this.f24125c;
                ng.c cVar = (ng.c) this.f24126d;
                og.m mVarA = og.a0.a(eVar);
                if (mVarA == null || (strF = mVarA.f(eVar)) == null) {
                    return cc.r.f5602a;
                }
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                j1.a aVar = j1Var.new a(cVar, eVar, strF);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(aVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar, jLongValue);
                }
                return cc.r.f5602a;
            case 2:
                c3 c3Var = (c3) this.f24124b;
                kg.k kVar = (kg.k) this.f24126d;
                ArrayList arrayList2 = (ArrayList) this.f24125c;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                a3 a3Var = new a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_vod_sources), false, null, 14);
                a3.p(a3Var, c3Var.f26531b, 2);
                a3Var.q(kVar.f26826a, new kg.s(kVar, i10), new m1(c3Var, arrayList2, kVar, 0));
                return cc.r.f5602a;
            case 3:
                Activity activity = (Activity) this.f24124b;
                og.a0.a aVar2 = (og.a0.a) this.f24125c;
                h3 h3Var = (h3) this.f24126d;
                WeakReference<h3> weakReference = EditProviderActivity.f33392m;
                og.v vVar2 = aVar2.f29896l;
                EditProviderActivity.a.a(activity, vVar2 != null ? vVar2 : null, aVar2, h3Var);
                return cc.r.f5602a;
            case 4:
                Context context = (Context) this.f24124b;
                String str = (String) this.f24125c;
                HashMap map = (HashMap) this.f24126d;
                new og.p(7);
                pg.a aVar3 = new pg.a();
                pg.p.f31067d = null;
                cc.r rVar = cc.r.f5602a;
                c7.r.a aVar4 = new c7.r.a();
                aVar4.f5488c = str;
                aVar4.f5491f = true;
                c7.u.d dVar = aVar4.f5486a;
                synchronized (dVar) {
                    dVar.f5499b = null;
                    dVar.f5498a.clear();
                    dVar.f5498a.putAll(map);
                }
                aVar4.f5487b = new pg.q(aVar3);
                cc.r rVar2 = cc.r.f5602a;
                return new c7.q(context, aVar4);
            case 5:
                Activity activity2 = (Activity) this.f24124b;
                vh.h0.c cVar2 = new vh.h0.c(activity2, (pc.a) this.f24125c, (pc.a) this.f24126d);
                String[] strArr = xa.k.f36809a;
                ah.a.f(13370233192448L, strArr);
                ah.a.f(13408887898112L, strArr);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l()) {
                    e2.f(e2.f761a, new y0(cVar2, 13));
                } else {
                    boolean z10 = vh.m1.f35931a;
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium);
                    ah.a.f(13451837571072L, strArr);
                    vh.m1.B(activity2, string, null);
                }
                return cc.r.f5602a;
            default:
                String str2 = (String) this.f24124b;
                r0 r0Var = (r0) this.f24125c;
                og.a0.a aVar5 = r0Var.f35982b;
                String str3 = (String) this.f24126d;
                if (ag.h0.E(str2) == null) {
                    aVar5.f29897m.i(str3, null);
                } else {
                    aVar5.f29897m.i(str3, str2);
                }
                r0.d(null);
                r0Var.e();
                return cc.r.f5602a;
        }
    }
}
