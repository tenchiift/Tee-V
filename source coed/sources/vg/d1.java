package vg;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f35588a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ vh.r0 f35589b;

    public /* synthetic */ d1(int i10, vh.r0 r0Var) {
        this.f35588a = i10;
        this.f35589b = r0Var;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f35588a;
        vh.r0 r0Var = this.f35589b;
        switch (i10) {
            case 0:
                r0Var.e();
                break;
            case 1:
                Activity activity = r0Var.f35981a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.action_can_not_undo_continue);
                ah.a.f(10526964842496L, xa.k.f36809a);
                sh.h.a.a(activity, string, null, null, null, new vh.o0(0, r0Var), new vh.p0(0, r0Var), 28);
                break;
            default:
                r0Var.c();
                break;
        }
        return cc.r.f5602a;
    }
}
