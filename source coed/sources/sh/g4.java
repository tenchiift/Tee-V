package sh;

import android.app.Activity;
import com.huawei.openalliance.ad.ppskit.am;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class g4 extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f32797e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ng.c f32798f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ng.e f32799g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final pc.p<ng.e, ng.c, cc.r> f32800h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final pc.q<ng.h, ng.e, ng.c, cc.r> f32801i;
    public final pc.a<cc.r> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f32802k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final cc.n f32803l;

    public /* synthetic */ g4(ng.c cVar, ng.e eVar, pc.p pVar, pc.q qVar, int i10) {
        this(false, (i10 & 2) != 0 ? null : cVar, (i10 & 4) != 0 ? null : eVar, pVar, qVar, null, true);
    }

    public g4(boolean z10, ng.c cVar, ng.e eVar, pc.p pVar, pc.q qVar, w1 w1Var, boolean z11) {
        super(5);
        this.f32797e = z10;
        this.f32798f = cVar;
        this.f32799g = eVar;
        this.f32800h = pVar;
        this.f32801i = qVar;
        this.j = w1Var;
        this.f32802k = z11;
        this.f32803l = new cc.n(new ag.d(18));
    }

    @Override // sh.d
    public final boolean f(kg.e3 e3Var) {
        return e3Var == kg.e3.f26570m;
    }

    @Override // sh.d
    public final int h() {
        return ((Boolean) this.f32803l.getValue()).booleanValue() ? R.layout.tvg_screen_touch : R.layout.tvg_screen_rc;
    }

    @Override // sh.d
    public final int k() {
        return R.id.tv_guide_screen_root;
    }

    @Override // sh.d
    public final void m(Activity activity) {
        jg.q0 q0Var = new jg.q0(7, this, activity);
        e(activity);
        ag.g0.d(new ah.x2(activity, this, q0Var));
    }

    /* JADX WARN: Code duplicated, block: B:21:0x005e  */
    /* JADX WARN: Code duplicated, block: B:23:0x0066  */
    /* JADX WARN: Code duplicated, block: B:25:0x007a  */
    /* JADX WARN: Code duplicated, block: B:26:0x0082  */
    public final ng.c o(Activity activity) {
        cc.n nVar;
        ng.c cVar = this.f32798f;
        if (cVar != null && !ng.b.a(24, activity, cVar, null, null)) {
            return cVar;
        }
        ah.e2.f761a.getClass();
        ah.i0 i0Var = ah.e2.f765e;
        ng.c cVarG = ah.i0.g(i0Var, null, ah.p2.j(ah.e2.f764d, am.bj), 1);
        if (cVarG == null || ah.i0.l(i0Var, cVarG, false, 46).isEmpty()) {
            cVarG = ah.i0.g(i0Var, null, ah.p2.i(am.f13882bb), 1);
            if (cVarG != null && !ah.i0.l(i0Var, cVarG, false, 46).isEmpty()) {
                kg.g3.f26686i.getClass();
                if (!kg.g3.a.j() && cVarG.f29017a == og.i.Adult) {
                    if (kg.g3.L1.l(true)) {
                        cVarG = (ng.c) ng.b.f29013b.getValue();
                    } else {
                        nVar = ng.b.f29012a;
                        if (ah.i0.l(i0Var, (ng.c) nVar.getValue(), false, 46).isEmpty()) {
                            cVarG = (ng.c) ng.b.f29013b.getValue();
                        } else {
                            cVarG = (ng.c) nVar.getValue();
                        }
                    }
                }
            } else if (kg.g3.L1.l(true)) {
                nVar = ng.b.f29012a;
                if (ah.i0.l(i0Var, (ng.c) nVar.getValue(), false, 46).isEmpty()) {
                    cVarG = (ng.c) nVar.getValue();
                } else {
                    cVarG = (ng.c) ng.b.f29013b.getValue();
                }
            } else {
                cVarG = (ng.c) ng.b.f29013b.getValue();
            }
        }
        return !ng.b.a(24, activity, cVarG, null, null) ? cVarG : (ng.c) ng.b.f29013b.getValue();
    }
}
