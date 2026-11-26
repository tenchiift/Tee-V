package nh;

import ag.g0;
import ag.h0;
import ah.d1;
import ah.e2;
import ah.l5;
import ah.m1;
import ah.q5;
import ah.r0;
import ah.s4;
import ah.v1;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.Semaphore;
import kg.g3;
import og.i0;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public final class o implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PlayerActivity f29152a;

    public o(PlayerActivity playerActivity) {
        this.f29152a = playerActivity;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void a() throws IOException {
        long j;
        String str;
        String[] strArr = xa.k.f36809a;
        if (this.f29152a.isFinishing()) {
            return;
        }
        PlayerActivity playerActivity = this.f29152a;
        u uVar = playerActivity.f33401o;
        if (uVar == null) {
            uVar = null;
        }
        Integer num = uVar.f29203p;
        int iIntValue = num != null ? num.intValue() : (int) g3.f26688i1.t(true);
        if (iIntValue < 0) {
            j = 0;
        } else {
            cc.n nVar = g0.f588c;
            long jCurrentTimeMillis = ((long) iIntValue) - (((System.currentTimeMillis() + g0.f586a) - playerActivity.f33399m) / h0.t(1));
            a3.b bVar = new a3.b(this, 3);
            if (jCurrentTimeMillis == 10 && !playerActivity.D) {
                playerActivity.D = true;
                bVar.invoke(10);
            } else if (jCurrentTimeMillis != 5 || playerActivity.E) {
                if (jCurrentTimeMillis == 1) {
                    j = 0;
                    if (!playerActivity.F) {
                        playerActivity.F = true;
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        sh.h hVar = new sh.h(a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_warn_turn_off), " ", j1.g(1L, playerActivity.getResources())), (pc.a) null, 6);
                        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_live_recent_archive_archive), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new l5(this, 8), 65534);
                        Integer num2 = 60;
                        sh.h.d(hVar, a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_auto_stop_live), " ", j1.g(1L, playerActivity.getResources())), null, null, false, false, null, null, null, null, null, null, false, null, new ag.a0((long) (num2.doubleValue() * 1000)), false, new n(iIntValue, 0, this), 49150);
                        hVar.g(playerActivity);
                    }
                } else {
                    j = 0;
                }
                if (jCurrentTimeMillis < j) {
                    u uVar2 = playerActivity.f33401o;
                    og.b0.a(ah.a.f(207696028499968L, strArr), ah.a.f(207794812747776L, strArr), (uVar2 != null ? uVar2 : null).g() ? "live" : "archive", ah.a.f(207816287584256L, strArr), Integer.valueOf(iIntValue));
                    playerActivity.finish();
                    return;
                }
            } else {
                playerActivity.E = true;
                bVar.invoke(5);
            }
            j = 0;
        }
        PlayerLayerOverlayView playerLayerOverlayView = this.f29152a.f33406t;
        if (playerLayerOverlayView == null) {
            playerLayerOverlayView = null;
        }
        if (playerLayerOverlayView.getHudType() == PlayerLayerOverlayView.b.f33795e) {
            return;
        }
        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
        d1.b(new s4(this, 3));
        u uVar3 = this.f29152a.f33401o;
        if ((uVar3 != null ? uVar3 : null).f29196h == j) {
            if (uVar3 == null) {
                uVar3 = null;
            }
            cc.n nVar2 = g0.f588c;
            uVar3.f29196h = System.currentTimeMillis() + g0.f586a;
        } else {
            cc.n nVar3 = g0.f588c;
            if (uVar3 == null) {
                uVar3 = null;
            }
            if (h0.t(1) + uVar3.f29196h < System.currentTimeMillis() + g0.f586a) {
                i0 i0Var = this.f29152a.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                if (i0Var.m() == i0.c.f30026c) {
                    i0 i0Var2 = this.f29152a.f33405s;
                    if (i0Var2 == null) {
                        i0Var2 = null;
                    }
                    if (!i0Var2.q()) {
                        og.b0.a(ah.a.f(207962316472320L, strArr), new Object[0]);
                    }
                }
                u uVar4 = this.f29152a.f33401o;
                if (((uVar4 != null ? uVar4 : null).f29195g & 2) != 2) {
                    u uVar5 = uVar4 != null ? uVar4 : null;
                    if (uVar4 == null) {
                        uVar4 = null;
                    }
                    uVar5.f29195g = uVar4.f29195g | 2;
                    e2.f761a.getClass();
                    v1 v1Var = e2.f769i;
                    u uVar6 = this.f29152a.f33401o;
                    if (uVar6 == null) {
                        uVar6 = null;
                    }
                    ng.e eVar = uVar6.f29190b;
                    v1Var.getClass();
                    r0.b bVar3 = r0.f995a;
                    List listC = r0.c(eVar);
                    if (listC == null) {
                        m1 m1VarQ = eVar.q();
                        m1VarQ.getClass();
                        Integer num3 = m1VarQ.f911t;
                        m1VarQ.f911t = Integer.valueOf((num3 != null ? num3.intValue() : 0) + 1);
                        cc.r rVar = cc.r.f5602a;
                        v1Var.f1057f.a();
                    } else {
                        Iterator it = listC.iterator();
                        while (it.hasNext()) {
                            m1 m1VarQ2 = ((ng.e) it.next()).q();
                            m1VarQ2.getClass();
                            Integer num4 = m1VarQ2.f911t;
                            m1VarQ2.f911t = Integer.valueOf((num4 != null ? num4.intValue() : 0) + 1);
                            cc.r rVar2 = cc.r.f5602a;
                            e2.f761a.getClass();
                            v1 v1Var2 = e2.f769i;
                            v1Var2.getClass();
                            cc.n nVar4 = g0.f588c;
                            v1Var2.f1057f.a();
                        }
                    }
                    ng.c cVar = eVar.f29048f;
                    if (cVar != null) {
                        ah.r rVarP = cVar.p();
                        rVarP.getClass();
                        Integer num5 = rVarP.f990d;
                        rVarP.f990d = Integer.valueOf((num5 != null ? num5.intValue() : 0) + 1);
                        cc.r rVar3 = cc.r.f5602a;
                        e2.f761a.getClass();
                        e2.f769i.m();
                    }
                }
            }
        }
        e2 e2Var = e2.f761a;
        e2Var.getClass();
        cc.j<q5.a, ng.e> jVarG = e2.f767g.g();
        if (jVarG != null) {
            q5.a aVar = (q5.a) jVarG.f5588a;
            ng.e eVar2 = (ng.e) jVarG.f5589b;
            e2.f769i.getClass();
            ng.c cVar2 = v1.h(eVar2) ? (ng.c) ng.b.f29012a.getValue() : eVar2.f29048f;
            if (aVar.f986b) {
                Semaphore semaphore = vh.h0.f35876a;
                vh.h0.f(this.f29152a, eVar2, aVar, new mg.s(1, this, cVar2));
            } else {
                PlayerActivity playerActivity2 = this.f29152a;
                if (cVar2 != null) {
                    str = cVar2.f29019c;
                } else {
                    ng.c cVar3 = eVar2.f29048f;
                    str = cVar3 != null ? cVar3.f29019c : null;
                }
                PlayerActivity.B(playerActivity2, 0, null, eVar2, new Bread(str, eVar2.f29043a), 0, 0L, false, 112);
            }
        }
        u uVar7 = this.f29152a.f33401o;
        e2.f(e2Var, new lh.r(1, uVar7 != null ? uVar7 : null, new ch.m(this, 3)));
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            a();
        } catch (Exception e10) {
            cc.n nVar = g0.f588c;
            g0.b(e10, null);
        }
        PlayerActivity playerActivity = this.f29152a;
        if (playerActivity.isFinishing()) {
            return;
        }
        ((lh.e) playerActivity.f33403q.getValue()).postDelayed(this, h0.t(1));
    }
}
