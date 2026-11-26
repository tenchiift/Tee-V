package sh;

import android.app.Activity;
import android.view.View;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ListWDesc;

/* JADX INFO: loaded from: classes4.dex */
public final class c4 extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ng.c f32743e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ng.e f32744f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Object f32745g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final pc.p<ng.c, ng.e, cc.r> f32746h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final pc.q<ng.c, ng.e, ng.h, cc.r> f32747i;
    public final pc.a<cc.r> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f32748k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f32749l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c4(ng.c cVar, ng.e eVar, Object obj, pc.p pVar, pc.q qVar, n0 n0Var, boolean z10, int i10) {
        super(14);
        cVar = (i10 & 1) != 0 ? null : cVar;
        eVar = (i10 & 2) != 0 ? null : eVar;
        if ((i10 & 8) != 0) {
            obj = eVar == null ? cVar : eVar;
        }
        qVar = (i10 & 32) != 0 ? null : qVar;
        n0Var = (i10 & 64) != 0 ? null : n0Var;
        z10 = (i10 & 128) != 0 ? true : z10;
        this.f32743e = cVar;
        this.f32744f = eVar;
        this.f32745g = obj;
        this.f32746h = pVar;
        this.f32747i = qVar;
        this.j = n0Var;
        this.f32748k = z10;
    }

    @Override // sh.d
    public final boolean f(kg.e3 e3Var) {
        int iOrdinal = e3Var.ordinal();
        return iOrdinal == 1 || iOrdinal == 2 || iOrdinal == 3 || iOrdinal == 27 || iOrdinal == 42;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.player_ch_browse_widget;
    }

    @Override // sh.d
    public final void i() {
        pc.a<cc.r> aVar;
        if (this.f32749l || (aVar = this.j) == null) {
            return;
        }
        aVar.invoke();
    }

    @Override // sh.d
    public final void m(Activity activity) {
        super.m(activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        ListWDesc listWDesc = (ListWDesc) w4Var.findViewById(R.id.list_holder);
        og.b0.k("player", "select");
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        w4Var2.show();
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        View viewFindViewById = w4Var3.findViewById(R.id.hide_button);
        if (viewFindViewById != null) {
            viewFindViewById.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.c(this, 5));
        }
        if (!vh.m1.p(null)) {
            w4 w4Var4 = this.f32751b;
            View viewFindViewById2 = (w4Var4 != null ? w4Var4 : null).findViewById(R.id.hide_button);
            if (viewFindViewById2 != null) {
                viewFindViewById2.setVisibility(8);
            }
        }
        new p3(activity, listWDesc, true, this.f32743e, this.f32744f, this.f32745g, new ah.g1(this, 1), new pc.r() { // from class: sh.b4
            @Override // pc.r
            public final Object a(Object obj, Object obj2, Object obj3, Object obj4) {
                ng.c cVar = (ng.c) obj;
                ng.e eVar = (ng.e) obj2;
                ng.h hVar = (ng.h) obj3;
                ((Long) obj4).getClass();
                c4 c4Var = this.f32729a;
                pc.q<ng.c, ng.e, ng.h, cc.r> qVar = c4Var.f32747i;
                if (qVar == null) {
                    return cc.r.f5602a;
                }
                c4Var.f32749l = true;
                w4 w4Var5 = c4Var.f32751b;
                if (w4Var5 == null) {
                    w4Var5 = null;
                }
                w4Var5.dismiss();
                qVar.invoke(cVar, eVar, hVar);
                return cc.r.f5602a;
            }
        }, new ah.v2(this, 12), this.f32748k);
    }
}
