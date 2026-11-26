package nh;

import ag.g0;
import ah.c1;
import ah.e2;
import ah.r2;
import android.view.View;
import android.widget.FrameLayout;
import com.huawei.openalliance.ad.ppskit.constant.ErrorCode;
import com.ramotion.fluidslider.FluidSlider;
import java.util.List;
import java.util.concurrent.Semaphore;
import jg.y0;
import kg.g3;
import og.i0;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView;
import studio.scillarium.ottnavigator.ui.views.CurrentShowView;
import studio.scillarium.ottnavigator.ui.views.HudInfoView;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import vh.h0;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public final class f0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PlayerActivity f29123a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final u f29124b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f29125c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f29126d = ((long) ((int) g3.f26754t3.t(true))) * 1000;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final cc.n f29127e = new cc.n(new r2(this, 7));

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final cc.n f29128f = new cc.n(new c1(this, 8));

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final cc.n f29129g = new cc.n(new ah.d0(this, 7));

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f29130h;

    public f0(u uVar, PlayerActivity playerActivity) {
        this.f29123a = playerActivity;
        this.f29124b = uVar;
    }

    public final void a(boolean z10) {
        i0.c cVar = i0.c.f30026c;
        u uVar = this.f29124b;
        ng.h hVar = uVar.f29192d;
        if (z10 && !uVar.f29202o && hVar != null && uVar.e()) {
            i0 i0Var = this.f29123a.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            if (i0Var.r() && (i0Var.q() || i0Var.m() == cVar)) {
                long j = this.f29124b.f29194f;
                i0 i0Var2 = this.f29123a.f33405s;
                if (i0Var2 == null) {
                    i0Var2 = null;
                }
                if (i0Var2.f() + j > hVar.p()) {
                    cc.n nVar = g0.f588c;
                    if (this.f29130h + ((long) ErrorCode.ERROR_PPS_SERVER_FAILED) < System.currentTimeMillis() + g0.f586a) {
                        this.f29130h = System.currentTimeMillis() + g0.f586a;
                        e2.f(e2.f761a, new y0(4, hVar, this));
                        return;
                    }
                }
            }
        }
        PlayerHud playerHud = this.f29123a.f33407v;
        if (playerHud == null) {
            playerHud = null;
        }
        CurrentShowView currentShowView = playerHud.f33765p;
        if (currentShowView != null) {
            u uVar2 = playerHud.f33769t;
            if (uVar2 == null) {
                uVar2 = null;
            }
            currentShowView.b(hVar, uVar2.g());
        }
        PlayerActivity playerActivity = playerHud.f33768s;
        if (playerActivity == null) {
            playerActivity = null;
        }
        i0 i0Var3 = playerActivity.f33405s;
        if (i0Var3 == null) {
            i0Var3 = null;
        }
        if (i0Var3.r() && (i0Var3.q() || i0Var3.m() == cVar)) {
            u uVar3 = playerHud.f33769t;
            if (uVar3 == null) {
                uVar3 = null;
            }
            if (uVar3.e()) {
                u uVar4 = playerHud.f33769t;
                if (uVar4 == null) {
                    uVar4 = null;
                }
                if (uVar4.f29189a.G == null && !playerHud.u) {
                    u uVar5 = playerHud.f33769t;
                    if (!(uVar5 == null ? null : uVar5).f29202o) {
                        if (uVar5 == null) {
                            uVar5 = null;
                        }
                        playerHud.g(i0Var3.f() + uVar5.f29194f);
                    }
                }
            } else {
                u uVar6 = playerHud.f33769t;
                if (uVar6 == null) {
                    uVar6 = null;
                }
                if (uVar6.h() && !playerHud.u) {
                    playerHud.f();
                    long jH = i0Var3.h();
                    u uVar7 = playerHud.f33769t;
                    if (uVar7 == null) {
                        uVar7 = null;
                    }
                    i0.b bVar = uVar7.f29211y;
                    long j10 = bVar != null ? bVar.f30023a : 1L;
                    FluidSlider fluidSlider = playerHud.f33757g;
                    if (fluidSlider == null) {
                        fluidSlider = null;
                    }
                    fluidSlider.setPosition(jH / j10);
                }
            }
        }
        PlayerActivity playerActivity2 = this.f29123a;
        u uVar8 = this.f29124b;
        if (uVar8.f29210x != null) {
            if (playerActivity2.f33404r == null) {
                playerActivity2.f33404r = new e0(uVar8, playerActivity2);
                ((lh.e) playerActivity2.f33403q.getValue()).post(playerActivity2.f33404r);
                return;
            }
            return;
        }
        e0 e0Var = playerActivity2.f33404r;
        if (e0Var != null) {
            ((lh.e) playerActivity2.f33403q.getValue()).removeCallbacks(e0Var);
            playerActivity2.f33404r = null;
            ((u.b) uVar8.f29212z.getValue()).a().a();
        }
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0182  */
    /* JADX WARN: Code duplicated, block: B:206:0x02fa  */
    /* JADX WARN: Code duplicated, block: B:256:0x03ac  */
    /* JADX WARN: Code duplicated, block: B:259:0x03b3  */
    /* JADX WARN: Code duplicated, block: B:263:0x03c1  */
    /* JADX WARN: Code duplicated, block: B:266:0x03c8  */
    /* JADX WARN: Code duplicated, block: B:267:0x03cd  */
    /* JADX WARN: Code duplicated, block: B:271:0x03d4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:272:0x03d6  */
    /* JADX WARN: Code duplicated, block: B:273:0x03da  */
    /* JADX WARN: Code duplicated, block: B:275:0x03e2  */
    /* JADX WARN: Code duplicated, block: B:277:0x03ef  */
    /* JADX WARN: Code duplicated, block: B:285:0x0409  */
    /* JADX WARN: Code duplicated, block: B:288:0x0410  */
    /* JADX WARN: Code duplicated, block: B:292:0x041e  */
    /* JADX WARN: Code duplicated, block: B:295:0x0425  */
    /* JADX WARN: Code duplicated, block: B:296:0x0429  */
    /* JADX WARN: Code duplicated, block: B:298:0x042c  */
    /* JADX WARN: Code duplicated, block: B:300:0x0430 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:301:0x0432  */
    /* JADX WARN: Code duplicated, block: B:302:0x0435  */
    /* JADX WARN: Code duplicated, block: B:304:0x043d  */
    /* JADX WARN: Code duplicated, block: B:306:0x0441  */
    /* JADX WARN: Code duplicated, block: B:307:0x044e  */
    /* JADX WARN: Code duplicated, block: B:308:0x045b  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final void b() {
        int i10;
        PlayerHud playerHud;
        FrameLayout.LayoutParams layoutParams;
        PlayerHud playerHud2;
        char cP0;
        int iIntValue;
        PlayerHud playerHud3;
        FrameLayout.LayoutParams layoutParams2;
        PlayerHud playerHud4;
        cc.n nVar;
        int i11;
        Integer num = 1;
        ng.f fVar = this.f29123a.G;
        if (fVar != null) {
            long j = fVar.f29063b + 1000;
            cc.n nVar2 = g0.f588c;
            if (j < System.currentTimeMillis() + g0.f586a) {
                if (this.f29124b.e()) {
                    PlayerActivity playerActivity = this.f29123a;
                    long j10 = this.f29124b.f29194f;
                    i0 i0Var = playerActivity.f33405s;
                    if (i0Var == null) {
                        i0Var = null;
                    }
                    playerActivity.G(ng.g.a(fVar) + i0Var.f() + j10);
                } else if (this.f29124b.h()) {
                    i0 i0Var2 = this.f29123a.f33405s;
                    if (i0Var2 == null) {
                        i0Var2 = null;
                    }
                    long jH = i0Var2.h();
                    i0.b bVar = this.f29124b.f29211y;
                    this.f29123a.F(uc.j.r(ng.g.a(fVar) + jH, 0L, bVar != null ? bVar.f30023a : 1L));
                }
                this.f29123a.H(null);
            }
        }
        i0 i0Var3 = this.f29123a.f33405s;
        if (i0Var3 == null) {
            i0Var3 = null;
        }
        long j11 = this.f29125c;
        u uVar = i0Var3.f29996a;
        i0.c cVarM = i0Var3.m();
        i0.c cVar = i0.c.f30026c;
        if (cVarM == cVar && !i0Var3.q() && j11 % ((long) 4) == 0) {
            List<Integer> list = e.f29112a;
            uVar.f29200m = e.c(uVar.f29189a, uVar.f29200m, i0Var3.f30004i, i0Var3.j, i0Var3.g(), uVar.f29190b.f29043a);
        }
        if (this.f29124b.i(this.f29125c)) {
            Semaphore semaphore = h0.f35876a;
            u uVar2 = this.f29124b;
            long j12 = this.f29125c;
            ah.a.f(13516262080512L, xa.k.f36809a);
            e2.f(e2.f761a, new vh.e0(uVar2, j12));
        }
        if (this.f29124b.g() && !this.f29124b.f29190b.f29052k && this.f29125c % ((long) 3) == 0) {
            i0 i0Var4 = this.f29123a.f33405s;
            if (i0Var4 == null) {
                i0Var4 = null;
            }
            i0.b bVarI = i0Var4.i();
            u uVar3 = this.f29124b;
            i0.b bVar2 = uVar3.f29211y;
            boolean z10 = (bVar2 == null && bVarI != null) || !(bVar2 == null || bVarI == null || bVar2.f30023a == bVarI.f30023a);
            uVar3.f29211y = bVarI;
            if (z10) {
                PlayerHud playerHud5 = this.f29123a.f33407v;
                if (playerHud5 == null) {
                    playerHud5 = null;
                }
                if (playerHud5.getShown()) {
                    PlayerHud playerHud6 = this.f29123a.f33407v;
                    if (playerHud6 == null) {
                        playerHud6 = null;
                    }
                    u uVar4 = playerHud6.f33769t;
                    if (uVar4 == null) {
                        uVar4 = null;
                    }
                    if (uVar4.h()) {
                        View view = playerHud6.f33756f;
                        if (view != null) {
                            view.setVisibility(0);
                        }
                        FluidSlider fluidSlider = playerHud6.f33757g;
                        if (fluidSlider == null) {
                            fluidSlider = null;
                        }
                        fluidSlider.setVisibility(0);
                        playerHud6.f();
                    }
                }
            }
        }
        PlayerLayerOverlayView playerLayerOverlayView = this.f29123a.f33406t;
        if (playerLayerOverlayView == null) {
            playerLayerOverlayView = null;
        }
        View markerInPause$tv_release = playerLayerOverlayView.getMarkerInPause$tv_release();
        i0 i0Var5 = this.f29124b.f29189a.f33405s;
        if (i0Var5 == null) {
            i0Var5 = null;
        }
        if (i0Var5.m() != cVar) {
            i10 = 8;
        } else {
            i0 i0Var6 = this.f29124b.f29189a.f33405s;
            if (i0Var6 == null) {
                i0Var6 = null;
            }
            if (i0Var6.q()) {
                i10 = 0;
            } else {
                i10 = 8;
            }
        }
        markerInPause$tv_release.setVisibility(i10);
        ChannelInfoQuickSwitchView channelInfoQuickSwitchView = this.f29123a.u;
        if (channelInfoQuickSwitchView == null) {
            channelInfoQuickSwitchView = null;
        }
        if (channelInfoQuickSwitchView.d()) {
            cc.n nVar3 = g0.f588c;
            if (Math.max((long) (Integer.valueOf((int) g3.f26754t3.t(true)).doubleValue() * 1000), Integer.valueOf((int) g3.f26669e3.t(true)).longValue()) + channelInfoQuickSwitchView.f33678e < System.currentTimeMillis() + g0.f586a) {
                channelInfoQuickSwitchView.a(true);
                channelInfoQuickSwitchView.f33675b = -1;
            }
        } else {
            channelInfoQuickSwitchView.setVisibility(8);
        }
        boolean zL = g3.f26662d1.l(true);
        boolean z11 = zL && this.f29123a.f33630g.contains(num);
        i0 i0Var7 = this.f29123a.f33405s;
        if (i0Var7 == null) {
            i0Var7 = null;
        }
        if (i0Var7.r()) {
            a(true);
            cc.n nVar4 = g0.f588c;
            long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
            PlayerActivity playerActivity2 = this.f29123a;
            boolean z12 = jCurrentTimeMillis - playerActivity2.f33400n > this.f29126d;
            i0 i0Var8 = playerActivity2.f33405s;
            if (i0Var8 == null) {
                i0Var8 = null;
            }
            boolean z13 = i0Var8.m() == cVar;
            i0 i0Var9 = this.f29123a.f33405s;
            if (i0Var9 == null) {
                i0Var9 = null;
            }
            boolean zQ = i0Var9.q();
            if (z12) {
                PlayerHud playerHud7 = this.f29123a.f33407v;
                if (playerHud7 == null) {
                    playerHud7 = null;
                }
                if (playerHud7.getShown() && !zQ && z13 && !z11) {
                    PlayerHud playerHud8 = this.f29123a.f33407v;
                    if (playerHud8 == null) {
                        playerHud8 = null;
                    }
                    playerHud8.setVisibility(8);
                }
            }
            if (!z12 || z11) {
                PlayerHud playerHud9 = this.f29123a.f33407v;
                if (playerHud9 == null) {
                    playerHud9 = null;
                }
                if (!playerHud9.getShown()) {
                    PlayerHud playerHud10 = this.f29123a.f33407v;
                    if (playerHud10 == null) {
                        playerHud10 = null;
                    }
                    playerHud10.setVisibility(0);
                }
            }
            PlayerLayerOverlayView playerLayerOverlayView2 = this.f29123a.f33406t;
            if (playerLayerOverlayView2 == null) {
                playerLayerOverlayView2 = null;
            }
            if (playerLayerOverlayView2.f33773d.getVisibility() == 0) {
                playerLayerOverlayView2.f33773d.setText(g3.f26742r3.l(true) ? j1.e(System.currentTimeMillis() + g0.f586a) : j1.f(System.currentTimeMillis() + g0.f586a, j1.f35898a));
            }
            if (playerLayerOverlayView2.f33780l == PlayerLayerOverlayView.b.f33795e) {
                playerLayerOverlayView2.c();
            } else {
                u uVar5 = playerLayerOverlayView2.j;
                if (uVar5 == null) {
                    uVar5 = null;
                }
                i0 i0Var10 = uVar5.f29189a.f33405s;
                if (i0Var10 == null) {
                    i0Var10 = null;
                }
                if (i0Var10.m() != cVar) {
                    playerLayerOverlayView2.a(PlayerLayerOverlayView.b.f33793c);
                    playerLayerOverlayView2.c();
                } else if (playerLayerOverlayView2.f33779k + ((long) 2000) <= System.currentTimeMillis() + g0.f586a || playerLayerOverlayView2.f33780l == null) {
                    playerLayerOverlayView2.f33777h.a();
                } else {
                    playerLayerOverlayView2.c();
                }
            }
            View view2 = playerLayerOverlayView2.f33774e;
            if (playerLayerOverlayView2.f33784p) {
                u uVar6 = playerLayerOverlayView2.j;
                if (uVar6 == null) {
                    uVar6 = null;
                }
                if (uVar6.e()) {
                    i11 = 0;
                } else {
                    i11 = 8;
                }
            } else {
                i11 = 8;
            }
            view2.setVisibility(i11);
        } else {
            PlayerHud playerHud11 = this.f29123a.f33407v;
            if (playerHud11 == null) {
                playerHud11 = null;
            }
            playerHud11.setVisibility(0);
        }
        PlayerLayerOverlayView playerLayerOverlayView3 = this.f29123a.f33406t;
        if (playerLayerOverlayView3 == null) {
            playerLayerOverlayView3 = null;
        }
        if (playerLayerOverlayView3.getHudType() == PlayerLayerOverlayView.b.f33794d) {
            cc.n nVar5 = g0.f588c;
            PlayerLayerOverlayView playerLayerOverlayView4 = this.f29123a.f33406t;
            if (playerLayerOverlayView4 == null) {
                playerLayerOverlayView4 = null;
            }
            if (playerLayerOverlayView4.getHudRequestedAt() + ((long) (num.doubleValue() * 1000)) >= System.currentTimeMillis() + g0.f586a) {
                PlayerLayerOverlayView playerLayerOverlayView5 = this.f29123a.f33406t;
                if (playerLayerOverlayView5 == null) {
                    playerLayerOverlayView5 = null;
                }
                playerLayerOverlayView5.getHudInfo().getClass();
                if (HudInfoView.h()) {
                    PlayerHud playerHud12 = this.f29123a.f33407v;
                    if (playerHud12 == null) {
                        playerHud12 = null;
                    }
                    playerHud12.setVisibility(8);
                }
            }
        }
        if (zL) {
            boolean zContains = this.f29123a.f33630g.contains(num);
            PlayerHud playerHud13 = this.f29123a.f33407v;
            if (playerHud13 == null) {
                playerHud13 = null;
            }
            FrameLayout.LayoutParams layoutParams3 = (FrameLayout.LayoutParams) playerHud13.getLayoutParams();
            layoutParams3.topMargin = 0;
            layoutParams3.bottomMargin = 0;
            String strY = g3.f26652b1.y(true);
            if (strY != null) {
                switch (strY.hashCode()) {
                    case -1307902323:
                        if (strY.equals("edgeb2")) {
                            playerHud = this.f29123a.f33407v;
                            if (playerHud == null) {
                                playerHud = null;
                            }
                            layoutParams = (FrameLayout.LayoutParams) playerHud.getLayoutParams();
                            playerHud2 = this.f29123a.f33407v;
                            if (playerHud2 == null) {
                                playerHud2 = null;
                            }
                            if (!playerHud2.getShown()) {
                                layoutParams.bottomMargin = 0;
                            } else if (z11 || layoutParams.bottomMargin <= 0) {
                                if (!zContains) {
                                    layoutParams.bottomMargin = 0;
                                } else {
                                    cP0 = xc.o.p0(strY);
                                    if (cP0 == '2') {
                                        iIntValue = ((Number) this.f29128f.getValue()).intValue();
                                    } else if (cP0 != '3') {
                                        iIntValue = ((Number) this.f29127e.getValue()).intValue();
                                    } else {
                                        iIntValue = ((Number) this.f29129g.getValue()).intValue();
                                    }
                                    layoutParams.bottomMargin = iIntValue;
                                }
                            }
                        }
                        break;
                    case -1307902322:
                        if (strY.equals("edgeb3")) {
                            playerHud = this.f29123a.f33407v;
                            if (playerHud == null) {
                                playerHud = null;
                            }
                            layoutParams = (FrameLayout.LayoutParams) playerHud.getLayoutParams();
                            playerHud2 = this.f29123a.f33407v;
                            if (playerHud2 == null) {
                                playerHud2 = null;
                            }
                            if (!playerHud2.getShown()) {
                                layoutParams.bottomMargin = 0;
                            } else if (z11) {
                                if (!zContains) {
                                    cP0 = xc.o.p0(strY);
                                    if (cP0 == '2') {
                                        iIntValue = ((Number) this.f29128f.getValue()).intValue();
                                    } else if (cP0 != '3') {
                                        iIntValue = ((Number) this.f29127e.getValue()).intValue();
                                    } else {
                                        iIntValue = ((Number) this.f29129g.getValue()).intValue();
                                    }
                                    layoutParams.bottomMargin = iIntValue;
                                } else {
                                    layoutParams.bottomMargin = 0;
                                }
                            } else if (!zContains) {
                                cP0 = xc.o.p0(strY);
                                if (cP0 == '2') {
                                    iIntValue = ((Number) this.f29128f.getValue()).intValue();
                                } else if (cP0 != '3') {
                                    iIntValue = ((Number) this.f29127e.getValue()).intValue();
                                } else {
                                    iIntValue = ((Number) this.f29129g.getValue()).intValue();
                                }
                                layoutParams.bottomMargin = iIntValue;
                            } else {
                                layoutParams.bottomMargin = 0;
                            }
                        }
                        break;
                    case -1307901765:
                        if (strY.equals("edget2")) {
                            playerHud3 = this.f29123a.f33407v;
                            if (playerHud3 == null) {
                                playerHud3 = null;
                            }
                            layoutParams2 = (FrameLayout.LayoutParams) playerHud3.getLayoutParams();
                            playerHud4 = this.f29123a.f33407v;
                            if (playerHud4 == null) {
                                playerHud4 = null;
                            }
                            if (!playerHud4.getShown()) {
                                layoutParams2.topMargin = 0;
                            } else if (!zContains || layoutParams2.topMargin <= 0) {
                                if (!zContains) {
                                    layoutParams2.topMargin = 0;
                                } else {
                                    if (xc.l.q(strY, "2", false)) {
                                        nVar = this.f29128f;
                                    } else {
                                        nVar = this.f29127e;
                                    }
                                    layoutParams2.topMargin = ((Number) nVar.getValue()).intValue();
                                }
                            }
                        }
                        break;
                    case 96356933:
                        if (strY.equals("edgeb")) {
                            playerHud = this.f29123a.f33407v;
                            if (playerHud == null) {
                                playerHud = null;
                            }
                            layoutParams = (FrameLayout.LayoutParams) playerHud.getLayoutParams();
                            playerHud2 = this.f29123a.f33407v;
                            if (playerHud2 == null) {
                                playerHud2 = null;
                            }
                            if (!playerHud2.getShown()) {
                                layoutParams.bottomMargin = 0;
                            } else if (z11) {
                                if (!zContains) {
                                    cP0 = xc.o.p0(strY);
                                    if (cP0 == '2') {
                                        iIntValue = ((Number) this.f29128f.getValue()).intValue();
                                    } else if (cP0 != '3') {
                                        iIntValue = ((Number) this.f29127e.getValue()).intValue();
                                    } else {
                                        iIntValue = ((Number) this.f29129g.getValue()).intValue();
                                    }
                                    layoutParams.bottomMargin = iIntValue;
                                } else {
                                    layoutParams.bottomMargin = 0;
                                }
                            } else if (!zContains) {
                                cP0 = xc.o.p0(strY);
                                if (cP0 == '2') {
                                    iIntValue = ((Number) this.f29128f.getValue()).intValue();
                                } else if (cP0 != '3') {
                                    iIntValue = ((Number) this.f29127e.getValue()).intValue();
                                } else {
                                    iIntValue = ((Number) this.f29129g.getValue()).intValue();
                                }
                                layoutParams.bottomMargin = iIntValue;
                            } else {
                                layoutParams.bottomMargin = 0;
                            }
                        }
                        break;
                    case 96356951:
                        if (strY.equals("edget")) {
                            playerHud3 = this.f29123a.f33407v;
                            if (playerHud3 == null) {
                                playerHud3 = null;
                            }
                            layoutParams2 = (FrameLayout.LayoutParams) playerHud3.getLayoutParams();
                            playerHud4 = this.f29123a.f33407v;
                            if (playerHud4 == null) {
                                playerHud4 = null;
                            }
                            if (!playerHud4.getShown()) {
                                layoutParams2.topMargin = 0;
                            } else if (!zContains) {
                                if (!zContains) {
                                    if (xc.l.q(strY, "2", false)) {
                                        nVar = this.f29128f;
                                    } else {
                                        nVar = this.f29127e;
                                    }
                                    layoutParams2.topMargin = ((Number) nVar.getValue()).intValue();
                                } else {
                                    layoutParams2.topMargin = 0;
                                }
                            } else if (!zContains) {
                                if (xc.l.q(strY, "2", false)) {
                                    nVar = this.f29128f;
                                } else {
                                    nVar = this.f29127e;
                                }
                                layoutParams2.topMargin = ((Number) nVar.getValue()).intValue();
                            } else {
                                layoutParams2.topMargin = 0;
                            }
                        }
                        break;
                }
            }
        }
        PlayerHud playerHud14 = this.f29123a.f33407v;
        if (playerHud14 == null) {
            playerHud14 = null;
        }
        if (playerHud14.getShown()) {
            PlayerHud playerHud15 = this.f29123a.f33407v;
            (playerHud15 != null ? playerHud15 : null).d(this.f29125c);
        }
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f29125c++;
        try {
            b();
        } catch (Exception e10) {
            cc.n nVar = g0.f588c;
            g0.b(e10, null);
        }
        PlayerActivity playerActivity = this.f29123a;
        if (playerActivity.isFinishing()) {
            return;
        }
        ((lh.e) playerActivity.f33403q.getValue()).postDelayed(this, 333L);
    }
}
