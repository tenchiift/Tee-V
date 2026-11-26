package jg;

import ah.e2;
import ah.r2;
import ah.x3;
import android.app.Activity;
import android.os.Handler;
import java.util.ArrayList;
import java.util.List;
import kg.f3;
import oh.p1.c.d;
import sh.g2;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.views.StudioVideoView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25749a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25750b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25751c;

    public /* synthetic */ p0(int i10, Object obj, Object obj2) {
        this.f25749a = i10;
        this.f25750b = obj;
        this.f25751c = obj2;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f25749a;
        int i11 = 2;
        Object obj = this.f25751c;
        Object obj2 = this.f25750b;
        switch (i10) {
            case 0:
                int i12 = StudioActivity.u;
                ((StudioActivity) obj2).v((StudioVideoView) obj);
                break;
            case 1:
                ((pc.l) obj2).invoke((ng.c) obj);
                break;
            case 2:
                nh.a0.a((nh.a0.a) obj2, (nh.y) obj);
                break;
            case 3:
                oh.b0 b0Var = (oh.b0) obj2;
                Activity activity = (Activity) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String strC = com.applovin.impl.mediation.ads.d.c(R.string.cfg_channel_manager_categories, "/folded");
                e2.f761a.getClass();
                List listJ = ah.i0.j(e2.f765e, 5);
                ArrayList arrayList = new ArrayList();
                for (Object obj3 : listJ) {
                    if (((ng.c) obj3).p().f993g != null) {
                        arrayList.add(obj3);
                    }
                }
                b0Var.p(activity, strC, dc.s.r0(arrayList, new oh.d0(b0Var)));
                break;
            case 4:
                ng.e eVar = (ng.e) obj2;
                Activity activity2 = (Activity) obj;
                if (eVar.u()) {
                    x3.d(activity2, 2, true, new r2(eVar, 8));
                } else {
                    ah.m1 m1VarQ = eVar.q();
                    Boolean bool = m1VarQ.j;
                    Boolean bool2 = Boolean.FALSE;
                    if (!kotlin.jvm.internal.l.a(bool, bool2)) {
                        if (eVar.a("p_k") != null) {
                            m1VarQ.j = bool2;
                        } else {
                            m1VarQ.j = null;
                        }
                        cc.r rVar = cc.r.f5602a;
                        e2.f761a.getClass();
                        ah.v1 v1Var = e2.f769i;
                        v1Var.getClass();
                        cc.n nVar = ag.g0.f588c;
                        v1Var.f1057f.a();
                    }
                }
                break;
            case 5:
                cc.n nVar2 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                oh.p1.c.d dVar = ((oh.p1.c) obj2).new d((jh.j) obj);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(dVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(dVar, jLongValue);
                }
                break;
            case 6:
                ((lh.v) obj2).e(new sh.x0((sh.q1) obj, i11));
                break;
            default:
                f3.f26608e.e(Integer.valueOf(((og.a0.a) obj2).f29886a));
                ah.r0.b bVar2 = ah.r0.f995a;
                ah.r0.d();
                ah.k kVar = ah.k.f868a;
                ah.k.a();
                pc.a<cc.r> aVar = ((g2) obj).f32794b;
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
