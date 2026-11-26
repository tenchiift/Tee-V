package oh;

import android.content.Context;
import sh.w4;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class z2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30730a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ h3 f30731b;

    public /* synthetic */ z2(h3 h3Var, int i10) {
        this.f30730a = i10;
        this.f30731b = h3Var;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30730a;
        h3 h3Var = this.f30731b;
        switch (i10) {
            case 0:
                boolean z10 = vh.m1.f35931a;
                w4 w4Var = h3Var.f32751b;
                if (w4Var == null) {
                    w4Var = null;
                }
                Context context = w4Var.getContext();
                ah.a.f(129922760704000L, xa.k.f36809a);
                return Integer.valueOf(vh.m1.c(R.attr.fg_highlight, context));
            default:
                h3Var.r();
                return cc.r.f5602a;
        }
    }
}
