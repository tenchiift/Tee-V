package ah;

import android.app.Activity;
import android.os.Handler;
import android.widget.FrameLayout;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.f.e;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import studio.scillarium.ottnavigator.ui.views.StudioVideoView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b5 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f691a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f692b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f693c;

    public /* synthetic */ b5(int i10, Object obj, Object obj2) {
        this.f691a = i10;
        this.f692b = obj;
        this.f693c = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x012a  */
    @Override // pc.a
    public final Object invoke() {
        int i10 = 4;
        int i11 = 2;
        int i12 = 0;
        FrameLayout frameLayout = null;
        switch (this.f691a) {
            case 0:
                ((d5) this.f692b).y((jh.c) this.f693c, new d5.a(null, 15));
                return cc.r.f5602a;
            case 1:
                StudioActivity studioActivity = (StudioActivity) this.f692b;
                StudioVideoView studioVideoView = (StudioVideoView) this.f693c;
                StudioVideoView studioVideoView2 = studioActivity.f33432n;
                if (studioVideoView2 == null || studioVideoView2.equals(studioVideoView)) {
                    studioActivity.f33432n = studioVideoView;
                    studioVideoView.getPlayer().m(1.0f);
                } else {
                    studioVideoView.getPlayer().m(0.0f);
                }
                cc.n nVar = ag.g0.f588c;
                FrameLayout frameLayout2 = studioActivity.f33437s;
                if (frameLayout2 == null) {
                    a.f(4604204941312L, xa.k.f36809a);
                } else {
                    frameLayout = frameLayout2;
                }
                Integer num = -1;
                long jLongValue = num.longValue();
                jg.b1 b1Var = new jg.b1(new WeakReference(frameLayout), studioActivity);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(b1Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(b1Var, jLongValue);
                }
                return cc.r.f5602a;
            case 2:
                jh.j jVar = (jh.j) this.f692b;
                studio.scillarium.ottnavigator.f fVar = (studio.scillarium.ottnavigator.f) this.f693c;
                Integer numE = k5.e(jVar, null, 2);
                if (numE == null) {
                    return cc.r.f5602a;
                }
                int iIntValue = numE.intValue();
                if (iIntValue > 30) {
                    cc.n nVar2 = ag.g0.f588c;
                    fVar.f33556t = System.currentTimeMillis() + ag.g0.f586a;
                    Integer num2 = -1;
                    long jLongValue2 = num2.longValue();
                    studio.scillarium.ottnavigator.f.e eVar = fVar.new e(iIntValue);
                    if (jLongValue2 <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(eVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(eVar, jLongValue2);
                    }
                }
                return cc.r.f5602a;
            case 3:
                kg.k kVar = (kg.k) this.f692b;
                ArrayList arrayList = (ArrayList) this.f693c;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.append_user_source), false, null, 14).q(kVar.f26826a, new kg.c0(kVar, i12), new hh.d(i11, arrayList, kVar));
                return cc.r.f5602a;
            case 4:
                LauncherButtons.t tVar = (LauncherButtons.t) this.f692b;
                kg.i3 i3Var = (kg.i3) this.f693c;
                tVar.f33662b = null;
                tVar.f33663c = null;
                i3Var.b(tVar);
                i3Var.a();
                return cc.r.f5602a;
            case 5:
                nh.f0 f0Var = (nh.f0) this.f692b;
                ng.h hVar = (ng.h) this.f693c;
                PlayerActivity playerActivity = f0Var.f29123a;
                nh.u uVar = f0Var.f29124b;
                PlayerActivity.B(playerActivity, 1, hVar, uVar.f29190b, uVar.f29193e, 1, 0L, false, 96);
                return cc.r.f5602a;
            case 6:
                nh.u uVar2 = (nh.u) this.f692b;
                i5.h hVar2 = (i5.h) this.f693c;
                String strD = uVar2.d(uVar2.f29194f);
                if (strD == null) {
                    return cc.r.f5602a;
                }
                cc.n nVar3 = ag.g0.f588c;
                PlayerActivity playerActivity2 = uVar2.f29189a;
                Integer num3 = -1;
                long jLongValue3 = num3.longValue();
                og.j.c cVar = new og.j.c(new WeakReference(playerActivity2), hVar2, uVar2, strD);
                if (jLongValue3 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(cVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar, jLongValue3);
                }
                return cc.r.f5602a;
            case 7:
                oh.b0 b0Var = (oh.b0) this.f692b;
                Activity activity = (Activity) this.f693c;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar3 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_channels), new oh.y(b0Var, activity), i10);
                sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_all_channels), null, null, false, false, null, 1724, null, null, null, null, false, null, null, false, new z0(5, b0Var, activity), 65470);
                sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_categories), null, null, false, false, null, 2268, null, null, null, null, false, null, null, false, new oh.v(activity, b0Var), 65470);
                sh.h.d(hVar3, a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.mass_hide_header), ", ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc)), null, null, false, false, null, 2154, null, null, null, null, false, null, null, false, new b1(i10, activity, b0Var), 65470);
                sh.h.d(hVar3, a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_filters), ": ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_status_hidden)), null, null, false, false, null, 1742, null, null, null, null, false, null, null, false, new lh.r(3, b0Var, activity), 65470);
                sh.h.d(hVar3, a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_filters), ": ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.access_restricted)), null, null, false, false, null, 777, null, null, null, null, false, null, null, false, new oh.w(b0Var, activity, i12), 65470);
                if (((int) kg.g3.P0.t(true)) >= 0) {
                    sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_favorite), null, null, false, false, null, 1229, null, null, null, null, false, null, null, false, new oh.x(b0Var, activity, i12), 65470);
                }
                og.a0 a0Var = og.a0.f29882a;
                if (og.a0.h()) {
                    for (og.a0.a aVar : og.a0.f29884c) {
                        sh.h.d(hVar3, aVar.f29889d, null, null, false, false, new gg.a(25), null, null, null, null, null, false, null, null, false, new kg.s0(aVar, b0Var, activity, i11), 65502);
                    }
                }
                hVar3.g(activity);
                return cc.r.f5602a;
            case 8:
                Activity activity2 = (Activity) this.f692b;
                oh.p0 p0Var = new oh.p0(i12, (ng.e) this.f693c);
                if (kg.g3.Y.l(true)) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.a().l()) {
                        cc.n nVar4 = x3.f1092a;
                        if (x3.c(2)) {
                            boolean z10 = vh.m1.f35931a;
                            vh.m1.B(activity2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                            x3.d(activity2, 2, true, new ng.a(p0Var, 1));
                        } else {
                            p0Var.invoke();
                        }
                    } else {
                        p0Var.invoke();
                    }
                } else {
                    p0Var.invoke();
                }
                return cc.r.f5602a;
            case 9:
                sh.q1 q1Var = (sh.q1) this.f692b;
                fg.c cVar2 = (fg.c) this.f693c;
                sh.q1.c cVar3 = sh.q1.j;
                sh.q1.a.b(q1Var.f33159e.f29189a, cVar2);
                return cc.r.f5602a;
            case 10:
                sh.q1 q1Var2 = (sh.q1) this.f692b;
                Activity activity3 = (Activity) this.f693c;
                kg.f3.M.e(null);
                q1Var2.p(activity3);
                return cc.r.f5602a;
            case 11:
                uh.g gVar = (uh.g) this.f692b;
                ng.c cVar4 = (ng.c) this.f693c;
                cc.n nVar5 = ng.b.f29012a;
                if (!ng.b.a(20, gVar.f34820a, cVar4, null, new k4(gVar, 10))) {
                    gVar.h(cVar4, null);
                }
                return cc.r.f5602a;
            case 12:
                return vh.x.a((kg.k) this.f692b, (sh.x) this.f693c);
            default:
                String str = (String) this.f692b;
                wh.e eVar2 = (wh.e) this.f693c;
                String strC = new mg.r().c(new mg.n(true, true, true, true, false, 48));
                if (strC == null || strC.length() > 512000) {
                    cc.n nVar6 = ag.g0.f588c;
                    Integer num4 = -1;
                    long jLongValue4 = num4.longValue();
                    wh.m mVar = new wh.m(eVar2, strC);
                    if (jLongValue4 <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(mVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(mVar, jLongValue4);
                    }
                    return cc.r.f5602a;
                }
                wh.t0 t0Var = wh.a.f36431a;
                mg.c cVar5 = new mg.c(eVar2, i10);
                String[] strArr = xa.j.f36808a;
                a.f(2194728288256L, strArr);
                a.f(2233382993920L, strArr);
                a.f(2254857830400L, strArr);
                ag.g0.d(new lh.u(str, strC, cVar5, 8));
                return cc.r.f5602a;
        }
    }
}
