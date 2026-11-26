package oh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30413a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f30414b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ng.e f30415c;

    public /* synthetic */ l0(Activity activity, ng.e eVar) {
        this.f30414b = activity;
        this.f30415c = eVar;
    }

    public /* synthetic */ l0(ng.e eVar, Activity activity) {
        this.f30415c = eVar;
        this.f30414b = activity;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0048  */
    @Override // pc.a
    public final Object invoke() {
        switch (this.f30413a) {
            case 0:
                c1.b(this.f30415c, this.f30414b, null, null, null, 28);
                break;
            default:
                ah.u1 u1Var = new ah.u1(this.f30415c, 8);
                if (kg.g3.Y.l(true)) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.a().l()) {
                        cc.n nVar = ah.x3.f1092a;
                        if (ah.x3.c(2)) {
                            boolean z10 = vh.m1.f35931a;
                            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted);
                            Activity activity = this.f30414b;
                            vh.m1.B(activity, string, null);
                            ah.x3.d(activity, 2, true, new ng.a(u1Var, 1));
                        } else {
                            u1Var.invoke();
                        }
                    } else {
                        u1Var.invoke();
                    }
                } else {
                    u1Var.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
