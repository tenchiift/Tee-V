package nh;

import ag.g0;
import ah.e2;
import ah.z3;
import android.app.Activity;
import java.util.Map;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;
import vg.d1;
import vg.e1;
import vh.h0;
import vh.m1;
import vh.r0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f29234a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f29235b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f29236c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f29237d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f29238e;

    public /* synthetic */ x(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f29234a = i10;
        this.f29235b = obj;
        this.f29236c = obj2;
        this.f29237d = obj3;
        this.f29238e = obj4;
    }

    /* JADX WARN: Type inference failed for: r0v16, types: [java.lang.Iterable, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r0v23, types: [java.lang.Object, java.util.Map] */
    @Override // pc.a
    public final Object invoke() {
        String str;
        int i10 = 0;
        switch (this.f29234a) {
            case 0:
                PlayerActivity playerActivity = (PlayerActivity) this.f29235b;
                ng.e eVar = (ng.e) this.f29236c;
                a0.a aVar = (a0.a) this.f29237d;
                Bread bread = (Bread) this.f29238e;
                cc.n nVar = g0.f588c;
                playerActivity.C(eVar, new ng.h(aVar.f29095a), bread, aVar.f29096b, true);
                playerActivity.w(true);
                break;
            case 1:
                Activity activity = (Activity) this.f29235b;
                lh.f fVar = (lh.f) this.f29236c;
                oh.p pVar = new oh.p(activity, fVar, (cc.n) this.f29237d, (pc.a) this.f29238e, 0);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_tags), fVar, 4);
                e2.f761a.getClass();
                for (String str2 : e2.f765e.f824b.f834e) {
                    sh.h.d(hVar, str2, null, null, false, false, null, 1272, null, null, null, null, false, null, null, false, new z3(10, pVar, str2), 65470);
                }
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.add_new_item), null, null, false, false, new gg.a(86), null, null, null, null, null, false, null, null, false, new lh.f(activity, fVar, pVar, 4), 65502);
                hVar.g(activity);
                break;
            case 2:
                ?? r10 = this.f29235b;
                String str3 = (String) this.f29236c;
                r0 r0Var = (r0) this.f29237d;
                e1 e1Var = (e1) this.f29238e;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar2 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_stream_tech), new d1(i10, r0Var), 4);
                for (Map.Entry entry : r10.entrySet()) {
                    String str4 = (String) entry.getKey();
                    sh.h.d(hVar2, (String) entry.getValue(), null, null, false, false, null, null, null, null, null, Boolean.valueOf(str3.equals(str4)), false, null, null, false, new jh.h(str4, str3, e1Var, r0Var, 4), 64510);
                }
                hVar2.g(r0Var.f35981a);
                break;
            default:
                pc.a aVar2 = (pc.a) this.f29235b;
                pc.a aVar3 = (pc.a) this.f29236c;
                h0.a aVar4 = (h0.a) this.f29237d;
                Activity activity2 = (Activity) this.f29238e;
                String str5 = (String) aVar2.invoke();
                if (str5 != null && (str = (String) aVar3.invoke()) != null) {
                    String[] strArr = xa.k.f36809a;
                    ah.a.f(18283675779072L, strArr);
                    ah.a.f(18322330484736L, strArr);
                    try {
                        if (!aVar4.f35878b.a(dc.b0.h(new cc.j(ah.a.f(18348100288512L, strArr), ah.a.f(18395344928768L, strArr)), new cc.j(ah.a.f(18403934863360L, strArr), null), new cc.j(ah.a.f(18451179503616L, strArr), null)), false).containsKey(ah.a.f(18532783882240L, strArr))) {
                            String strF = ah.a.f(18618683228160L, strArr);
                            if (xc.n.y(str5, ah.a.f(18622978195456L, strArr), false)) {
                                strF = aVar4.a(ah.a.f(18644453031936L, strArr), str5, str);
                            }
                            if (strF != null) {
                                strF = aVar4.a(ah.a.f(18738942312448L, strArr), str5, str);
                            }
                            if (strF != null) {
                                strF = aVar4.a(ah.a.f(18807661789184L, strArr), str5, str);
                            }
                            if (strF != null) {
                                boolean z10 = m1.f35931a;
                                m1.B(activity2, "ERR:".concat(strF), null);
                            }
                        }
                    } catch (Exception e10) {
                        g0.b(e10, null);
                    }
                }
                break;
        }
        return cc.r.f5602a;
    }
}
