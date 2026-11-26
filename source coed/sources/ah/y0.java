package ah;

import android.app.Activity;
import android.os.Handler;
import android.util.SparseArray;
import com.huawei.hms.framework.common.ContainerUtils;
import com.ramotion.fluidslider.FluidSlider;
import defpackage.nl;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CopyOnWriteArraySet;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1113a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1114b;

    public /* synthetic */ y0(d1.a aVar, ng.e eVar, ng.h hVar, Long l10) {
        this.f1113a = 0;
        this.f1114b = aVar;
    }

    public /* synthetic */ y0(File file, int i10, int i11) {
        this.f1113a = 2;
        this.f1114b = file;
    }

    public /* synthetic */ y0(Object obj, int i10) {
        this.f1113a = i10;
        this.f1114b = obj;
    }

    @Override // pc.a
    public final Object invoke() throws InterruptedException {
        int i10 = this.f1113a;
        boolean z10 = false;
        int i11 = 0;
        int i12 = 1;
        Object obj = this.f1114b;
        switch (i10) {
            case 0:
                ((d1.a) obj).c();
                return cc.r.f5602a;
            case 1:
                ((d5) obj).F();
                return cc.r.f5602a;
            case 2:
                File file = (File) obj;
                try {
                    if (file.exists()) {
                        file.length();
                        file.delete();
                        cc.n nVar = ag.g0.f588c;
                    }
                    break;
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
                return cc.r.f5602a;
            case 3:
                fh.g.c cVar = (fh.g.c) obj;
                String str = cVar.f22964a;
                if (str == null) {
                    return dc.u.f21755a;
                }
                ag.x<SparseArray<String>> xVar = lg.a.f27900a;
                nl nlVar = nl.f29247a;
                String strO = nlVar.o(str);
                String str2 = cVar.f22965b;
                String strO2 = str2 != null ? nlVar.o(str2) : null;
                if (strO2 != null) {
                    return Arrays.asList(a0.a.b(" ", strO, ContainerUtils.KEY_VALUE_DELIMITER), a0.a.b(" ", strO2, ContainerUtils.KEY_VALUE_DELIMITER));
                }
                return Collections.singletonList(" " + strO + ContainerUtils.KEY_VALUE_DELIMITER);
            case 4:
                studio.scillarium.ottnavigator.f fVar = (studio.scillarium.ottnavigator.f) obj;
                studio.scillarium.ottnavigator.f.d dVar = fVar.f33539b;
                if (dVar == null) {
                    dVar = null;
                }
                if (dVar.f33578g.getVisibility() == 0) {
                    studio.scillarium.ottnavigator.f.d dVar2 = fVar.f33539b;
                    (dVar2 != null ? dVar2 : null).f33578g.setVisibility(8);
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 5:
                return new cc.j((ng.c) obj, null);
            case 6:
                kotlin.jvm.internal.w wVar = (kotlin.jvm.internal.w) obj;
                wVar.f27027a = !wVar.f27027a;
                return cc.r.f5602a;
            case 7:
                mg.h hVar = (mg.h) obj;
                hVar.b(hVar.f28375a, new mg.n(true, true, true, true, false, 48));
                return cc.r.f5602a;
            case 8:
                nh.u uVar = ((nh.d0) obj).f29107a;
                PlayerLayerOverlayView playerLayerOverlayView = uVar.f29189a.f33406t;
                if (playerLayerOverlayView == null) {
                    playerLayerOverlayView = null;
                }
                playerLayerOverlayView.a(null);
                new sh.q1(uVar).u(null);
                return cc.r.f5602a;
            case 9:
                ((oh.p1.c) obj).f30504i.requestFocus();
                return cc.r.f5602a;
            case 10:
                e2.f761a.getClass();
                e2.f768h.G((jh.j) obj);
                return cc.r.f5602a;
            case 11:
                PlayerHud playerHud = (PlayerHud) obj;
                playerHud.u = false;
                nh.u uVar2 = playerHud.f33769t;
                if (uVar2 == null) {
                    uVar2 = null;
                }
                long jC = uVar2.c();
                FluidSlider fluidSlider = playerHud.f33757g;
                if (fluidSlider == null) {
                    fluidSlider = null;
                }
                long position = (long) (fluidSlider.getPosition() * jC);
                nh.u uVar3 = playerHud.f33769t;
                if (uVar3 == null) {
                    uVar3 = null;
                }
                if (uVar3.h()) {
                    PlayerActivity playerActivity = playerHud.f33768s;
                    if (playerActivity == null) {
                        playerActivity = null;
                    }
                    playerActivity.F(position);
                } else {
                    PlayerActivity playerActivity2 = playerHud.f33768s;
                    if (playerActivity2 == null) {
                        playerActivity2 = null;
                    }
                    playerActivity2.G(position);
                }
                PlayerActivity playerActivity3 = playerHud.f33768s;
                PlayerActivity playerActivity4 = playerActivity3 != null ? playerActivity3 : null;
                int i13 = PlayerActivity.O;
                playerActivity4.w(true);
                return cc.r.f5602a;
            case 12:
                og.a0.a aVar = ((vg.a) obj).f30064a;
                return ag.h0.E((aVar != null ? aVar : null).f29897m.d(a.f(93402653786112L, xa.k.f36809a)));
            case 13:
                vh.h0.c cVar2 = (vh.h0.c) obj;
                try {
                    CopyOnWriteArrayList copyOnWriteArrayList = new CopyOnWriteArrayList();
                    ld.m mVarB = cd.q0.b();
                    CopyOnWriteArraySet copyOnWriteArraySet = mVarB.f27699a;
                    mVarB.b();
                    vh.i0 i0Var = new vh.i0(copyOnWriteArrayList);
                    copyOnWriteArraySet.add(i0Var);
                    mVarB.g();
                    if (!mVarB.f27707i.get()) {
                        throw new IllegalStateException("ControlPoint is not started.");
                    }
                    ArrayList arrayList = (ArrayList) mVarB.f27702d.f29728a;
                    int size = arrayList.size();
                    while (i11 < size) {
                        Object obj2 = arrayList.get(i11);
                        i11++;
                        pd.j jVar = (pd.j) obj2;
                        jVar.getClass();
                        pd.l lVar = new pd.l(jVar);
                        pd.q qVar = jVar.f30958c;
                        ((ag.l) qVar.f30975e.f31638b).b(new ld.t(i12, lVar, qVar));
                    }
                    Thread.sleep(1200L);
                    copyOnWriteArraySet.remove(i0Var);
                    mVarB.h();
                    mVarB.i();
                    cc.n nVar2 = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    vh.j0 j0Var = new vh.j0(cVar2, copyOnWriteArrayList);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(j0Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(j0Var, jLongValue);
                    }
                    return cc.r.f5602a;
                } catch (IllegalStateException unused) {
                }
                break;
            case 14:
                ((vh.r0) obj).e();
                return cc.r.f5602a;
            case 15:
                boolean z11 = vh.m1.f35931a;
                vh.m1.k((Activity) obj, "Bug report");
                return cc.r.f5602a;
            default:
                ((wh.k0) obj).a(null, null, null, false);
                return cc.r.f5602a;
        }
    }
}
