package oh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30626a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f30627b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ng.e f30628c;

    public /* synthetic */ t0(Activity activity, ng.e eVar, int i10) {
        this.f30626a = i10;
        this.f30627b = activity;
        this.f30628c = eVar;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0047  */
    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30626a;
        ng.e eVar = this.f30628c;
        Activity activity = this.f30627b;
        switch (i10) {
            case 0:
                new i1(activity, eVar);
                break;
            default:
                ig.a aVar = new ig.a(4, eVar, activity);
                if (kg.g3.Y.l(true)) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.a().l()) {
                        cc.n nVar = ah.x3.f1092a;
                        if (ah.x3.c(2)) {
                            boolean z10 = vh.m1.f35931a;
                            vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                            ah.x3.d(activity, 2, true, new ng.a(aVar, 1));
                        } else {
                            aVar.invoke();
                        }
                    } else {
                        aVar.invoke();
                    }
                } else {
                    aVar.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
