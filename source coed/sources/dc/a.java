package dc;

import ah.e2;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import com.ramotion.fluidslider.FluidSlider;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import java.util.LinkedList;
import java.util.Map;
import jg.p0;
import kg.g3;
import og.i0;
import oh.p1;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import vh.j1;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class a implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21716a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21717b;

    public /* synthetic */ a(Object obj, int i10) {
        this.f21716a = i10;
        this.f21717b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) {
        ng.c cVarA;
        FluidSlider fluidSlider;
        Map<String, String> map;
        Map<String, String> map2;
        boolean z10 = false;
        switch (this.f21716a) {
            case 0:
                return b.toString$lambda$2((b) this.f21717b, obj);
            case 1:
                LinkedList linkedList = (LinkedList) this.f21717b;
                jh.j jVar = (jh.j) obj;
                if (linkedList.contains(jVar)) {
                    z10 = true;
                } else {
                    linkedList.addFirst(jVar);
                }
                return Boolean.valueOf(z10);
            case 2:
                LauncherButtons.LauncherView launcherView = (LauncherButtons.LauncherView) obj;
                String strC = ((cg.z) this.f21717b).c();
                if ((jg.a.f25653b & 2) == 2) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.a().l() && !g3.L1.l(true)) {
                        if (launcherView == null) {
                            if (strC != null) {
                                z10 = true;
                            }
                        } else if (strC != null && (cVarA = LauncherButtons.a.a(LauncherButtons.f33641f, strC)) != null) {
                            if (!kotlin.jvm.internal.l.a(launcherView.getTag(), cVarA.f29019c)) {
                                launcherView.setTag(cVarA.f29019c);
                                launcherView.getTitle().setText(cVarA.f29018b);
                                cVarA.f29017a.getClass();
                                launcherView.getIcon().a(cVarA.f29017a.f29994b);
                            }
                            z10 = true;
                        }
                    }
                }
                return Boolean.valueOf(z10);
            case 3:
                ng.c cVar = (ng.c) this.f21717b;
                ah.a.f(125490354454528L, xa.k.f36809a);
                ((sh.h.c) obj).a(kotlin.jvm.internal.l.a(cVar.p().f994h, Boolean.TRUE));
                return cc.r.f5602a;
            case 4:
                p1.c cVar2 = (p1.c) this.f21717b;
                jh.j jVar2 = (jh.j) obj;
                ShowDescriptionView.b(cVar2.f30507m, jVar2, new p0(5, cVar2, jVar2), 6);
                TextView textView = cVar2.f30506l;
                mh.p<jh.j> pVar = cVar2.j;
                DpadRecyclerView dpadRecyclerView = pVar.j;
                int selectedPosition = dpadRecyclerView != null ? dpadRecyclerView.getSelectedPosition() : -1;
                textView.setText((selectedPosition + 1) + " / " + pVar.f28487h.size());
                cVar2.a(jVar2);
                return cc.r.f5602a;
            case 5:
                PlayerHud playerHud = (PlayerHud) this.f21717b;
                float fFloatValue = ((Float) obj).floatValue();
                nh.u uVar = playerHud.f33769t;
                if (uVar == null) {
                    uVar = null;
                }
                long jC = (long) (uVar.c() * fFloatValue);
                nh.u uVar2 = playerHud.f33769t;
                if (uVar2 == null) {
                    uVar2 = null;
                }
                if (uVar2.h()) {
                    nh.u uVar3 = playerHud.f33769t;
                    if (uVar3 == null) {
                        uVar3 = null;
                    }
                    i0.b bVar2 = uVar3.f29211y;
                    long j = bVar2 != null ? bVar2.f30023a : 0L;
                    cc.n nVar = ag.g0.f588c;
                    String strE = j1.e(((System.currentTimeMillis() + ag.g0.f586a) - j) + jC);
                    FluidSlider fluidSlider2 = playerHud.f33757g;
                    fluidSlider = fluidSlider2 != null ? fluidSlider2 : null;
                    if (fFloatValue < 0.98f) {
                        strE = androidx.appcompat.widget.y.e("« ", strE);
                    }
                    fluidSlider.setBubbleText(strE);
                } else {
                    String strH = j1.h(jC);
                    FluidSlider fluidSlider3 = playerHud.f33757g;
                    fluidSlider = fluidSlider3 != null ? fluidSlider3 : null;
                    if (xc.l.w(strH, "0:", false)) {
                        strH = xc.n.c0(':', strH, strH);
                    }
                    fluidSlider.setBubbleText(strH);
                }
                return cc.r.f5602a;
            default:
                kotlin.jvm.internal.a0 a0Var = (kotlin.jvm.internal.a0) this.f21717b;
                cc.n nVar2 = ag.g0.f588c;
                if (((lh.a) obj).f27902a == 1) {
                    cg.l lVar = cg.l.f5870f;
                    lVar.getClass();
                    cg.w wVarB = cg.k.b(lVar, null);
                    e2.f761a.getClass();
                    ah.i0 i0Var = e2.f765e;
                    ng.e eVarH = ah.i0.h(i0Var, (wVarB == null || (map2 = wVarB.f5919c) == null) ? null : map2.get(LocalChannelInfo.KEY_CHANNEL));
                    ng.c cVarG = ah.i0.g(i0Var, (wVarB == null || (map = wVarB.f5919c) == null) ? null : map.get(com.huawei.openalliance.ad.constant.w.cl), null, 2);
                    if (cVarG == null) {
                        cVarG = eVarH != null ? eVarH.f29048f : null;
                    }
                    uh.g gVar = (uh.g) a0Var.f27018a;
                    if (gVar != null) {
                        gVar.f34831m = null;
                        uh.d dVar = gVar.f34825f;
                        dVar.f34808e = ag.h0.t(30) * ((System.currentTimeMillis() + ag.g0.f586a) / ag.h0.t(30));
                        dVar.f34809f = ag.h0.t(Integer.valueOf(ct.f14572b)) + (ag.h0.t(30) * ((System.currentTimeMillis() + ag.g0.f586a) / ag.h0.t(30)));
                        gVar.d();
                        if (cVarG != null) {
                            gVar.h(cVarG, eVarH);
                        } else {
                            ng.c cVar3 = dVar.f34807d;
                            if (cVar3 != null) {
                                gVar.h(cVar3, dVar.f34806c);
                            }
                        }
                    }
                }
                return cc.r.f5602a;
        }
    }
}
