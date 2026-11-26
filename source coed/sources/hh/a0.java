package hh;

import ah.a1;
import og.i0;
import sh.q1;
import sh.r2;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import wh.t0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a0 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24026a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24027b;

    public /* synthetic */ a0(Object obj, int i10) {
        this.f24026a = i10;
        this.f24027b = obj;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f24026a) {
            case 0:
                ag.a0 a0Var = (ag.a0) this.f24027b;
                fg.c cVar = (fg.c) obj;
                return a0Var != null ? fg.c.b(cVar, null, a0Var, 1) : cVar;
            case 1:
                ((sh.a) this.f24027b).p((String) obj);
                return cc.r.f5602a;
            case 2:
                i0 i0Var = ((q1) this.f24027b).f33159e.f29189a.f33405s;
                (i0Var != null ? i0Var : null).w(true);
                return cc.r.f5602a;
            case 3:
                ShowDescriptionView showDescriptionView = ((r2) this.f24027b).f33222h.f33238h;
                if (showDescriptionView != null) {
                    ShowDescriptionView.b(showDescriptionView, obj, null, 14);
                }
                return cc.r.f5602a;
            default:
                a1 a1Var = (a1) this.f24027b;
                t0 t0Var = wh.a.f36431a;
                wh.a.d(t0.c.a((String) obj));
                a1Var.invoke();
                return cc.r.f5602a;
        }
    }
}
