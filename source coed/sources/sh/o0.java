package sh;

import android.app.Activity;
import android.view.View;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final class o0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final nh.u f33058a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f33059b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ng.c f33060c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ng.c f33061d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ng.e f33062e;

    public o0(nh.u uVar, int i10, ng.c cVar, ng.e eVar, int i11) {
        Bread bread;
        i10 = (i11 & 2) != 0 ? 1 : i10;
        ng.c cVarG = ((i11 & 4) == 0 || (bread = uVar.f29193e) == null) ? null : bread.G();
        cVar = (i11 & 8) != 0 ? cVarG : cVar;
        eVar = (i11 & 16) != 0 ? null : eVar;
        this.f33058a = uVar;
        this.f33059b = i10;
        this.f33060c = cVarG;
        this.f33061d = cVar;
        this.f33062e = eVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v1, types: [sh.n0] */
    public final void a(Activity activity) {
        ng.e eVar;
        final boolean z10 = kg.g3.f26781y3.l(true) && kg.f3.S.a();
        if (z10) {
            cc.n nVar = ag.g0.f588c;
            View view = this.f33058a.f29189a.f33408w;
            if (view != null) {
                view.setVisibility(0);
            }
            og.i0 i0Var = this.f33058a.f29189a.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            i0Var.z(true);
        }
        ng.c cVar = this.f33061d;
        if (cVar == null) {
            ng.e eVar2 = this.f33062e;
            cVar = eVar2 != null ? eVar2.f29048f : null;
            if (cVar == null) {
                cVar = this.f33060c;
            }
        }
        ng.c cVar2 = cVar;
        Object objU = this.f33062e;
        if (objU == null) {
            eVar = this.f33059b != 1 ? this.f33058a.f29190b : null;
        } else {
            eVar = objU;
        }
        if (this.f33059b != 1) {
            objU = this.f33058a.f29192d;
            if (objU == null) {
                ah.e2.f761a.getClass();
                objU = ah.i0.u(ah.e2.f765e, this.f33058a.f29190b, false, 0L, 6);
            }
        } else if (objU == null) {
            objU = this.f33058a.f29190b;
        }
        new c4(cVar2, eVar, objU, new pc.p() { // from class: sh.l0
            @Override // pc.p
            public final Object invoke(Object obj, Object obj2) {
                String str;
                View view2;
                o0 o0Var = this;
                nh.u uVar = o0Var.f33058a;
                ng.c cVar3 = (ng.c) obj;
                ng.e eVar3 = (ng.e) obj2;
                if (z10 && (view2 = uVar.f29189a.f33408w) != null) {
                    view2.setVisibility(8);
                }
                boolean zG = uVar.g();
                PlayerActivity playerActivity = uVar.f29189a;
                if (zG && uVar.f29190b.equals(eVar3)) {
                    return cc.r.f5602a;
                }
                og.b0.m("live_channel", eVar3.f29045c);
                cc.n nVar2 = playerActivity.A;
                if (((lh.v) nVar2.getValue()).c()) {
                    playerActivity.w(false);
                    h hVar = new h(eVar3.f29045c, (pc.a) null, 6);
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    int i10 = 6;
                    h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_select_screen_main), uVar.f29190b.f29045c, null, false, false, null, null, null, null, null, null, false, null, null, false, new kg.q0(o0Var, eVar3, cVar3, 4), 65532);
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_pip_title);
                    ng.e eVarB = ((lh.v) nVar2.getValue()).b();
                    if (eVarB == null || (str = eVarB.f29045c) == null) {
                        str = "";
                    }
                    h.d(hVar, string, str, null, false, false, null, null, null, null, null, null, false, null, null, false, new lh.r(i10, o0Var, eVar3), 65532);
                    hVar.g(playerActivity);
                } else {
                    playerActivity.w(true);
                    if (cVar3 == null) {
                        cVar3 = eVar3.f29048f;
                    }
                    String str2 = null;
                    if (cVar3 != null) {
                        str2 = cVar3.f29019c;
                    } else {
                        ng.c cVar4 = eVar3.f29048f;
                        if (cVar4 != null) {
                            str2 = cVar4.f29019c;
                        }
                    }
                    PlayerActivity.B(playerActivity, 0, null, eVar3, new Bread(str2, eVar3.f29043a), 0, 0L, false, 112);
                }
                return cc.r.f5602a;
            }
        }, new pc.q() { // from class: sh.m0
            @Override // pc.q
            public final Object invoke(Object obj, Object obj2, Object obj3) {
                String str;
                View view2;
                nh.u uVar = this.f33058a;
                ng.c cVar3 = (ng.c) obj;
                ng.e eVar3 = (ng.e) obj2;
                ng.h hVar = (ng.h) obj3;
                if (z10 && (view2 = uVar.f29189a.f33408w) != null) {
                    view2.setVisibility(8);
                }
                og.b0.m("archive_channel", eVar3.f29045c);
                og.b0.m("archive_show", hVar.k());
                PlayerActivity playerActivity = uVar.f29189a;
                if (cVar3 == null) {
                    cVar3 = eVar3.f29048f;
                }
                if (cVar3 != null) {
                    str = cVar3.f29019c;
                } else {
                    ng.c cVar4 = eVar3.f29048f;
                    str = cVar4 != null ? cVar4.f29019c : null;
                }
                PlayerActivity.B(playerActivity, 1, hVar, eVar3, new Bread(str, eVar3.f29043a), 0, 0L, false, 112);
                return cc.r.f5602a;
            }
        }, new pc.a() { // from class: sh.n0
            @Override // pc.a
            public final Object invoke() {
                boolean z11 = z10;
                o0 o0Var = this;
                if (z11) {
                    cc.n nVar2 = ag.g0.f588c;
                    View view2 = o0Var.f33058a.f29189a.f33408w;
                    if (view2 != null) {
                        view2.setVisibility(8);
                    }
                    og.i0 i0Var2 = o0Var.f33058a.f29189a.f33405s;
                    if (i0Var2 == null) {
                        i0Var2 = null;
                    }
                    i0Var2.z(false);
                }
                return cc.r.f5602a;
            }
        }, !z10, 4).m(activity);
    }
}
