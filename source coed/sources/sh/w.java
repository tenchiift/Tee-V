package sh;

import android.app.Activity;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class w extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final th.o<RecyclerView.d0, Object> f33331e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final pc.p<ng.e, ng.h, cc.r> f33332f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final pc.l<ng.e, cc.r> f33333g;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(th.o oVar, pc.p pVar, pc.l lVar, int i10) {
        super(20);
        pVar = (i10 & 2) != 0 ? null : pVar;
        lVar = (i10 & 4) != 0 ? null : lVar;
        this.f33331e = oVar;
        this.f33332f = pVar;
        this.f33333g = lVar;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.d_list_browser;
    }

    @Override // sh.d
    public final int k() {
        return R.id.root_layer;
    }

    @Override // sh.d
    public final void m(Activity activity) {
        super.m(activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        ViewGroup viewGroup = (ViewGroup) w4Var.findViewById(R.id.root_layer);
        w4 w4Var2 = this.f32751b;
        (w4Var2 != null ? w4Var2 : null).show();
        jh.e eVar = new jh.e(this, 4);
        th.o<RecyclerView.d0, Object> oVar = this.f33331e;
        oVar.f34531c = eVar;
        oVar.f34532d = new hh.e0(this, 3);
        oVar.f34533e = new ch.f(this, 13);
        cc.r rVar = cc.r.f5602a;
        new th.m(viewGroup, activity, oVar, true);
    }
}
