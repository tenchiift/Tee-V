package oh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class v implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30650a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ b0 f30651b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f30652c;

    public /* synthetic */ v(Activity activity, b0 b0Var) {
        this.f30652c = activity;
        this.f30651b = b0Var;
    }

    public /* synthetic */ v(b0 b0Var, Activity activity) {
        this.f30651b = b0Var;
        this.f30652c = activity;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30650a;
        Activity activity = this.f30652c;
        b0 b0Var = this.f30651b;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_categories), new ah.z3(6, b0Var, activity), 4);
                ah.e2.f761a.getClass();
                for (ng.c cVar : ah.i0.j(ah.e2.f765e, 5)) {
                    String str = cVar.f29018b;
                    og.i iVar = cVar.f29017a;
                    iVar.getClass();
                    sh.h.d(hVar, str, null, null, false, false, null, Integer.valueOf(iVar.f29994b), null, null, null, null, false, null, null, false, new lh.f(b0Var, activity, cVar, 2), 65438);
                }
                hVar.g(activity);
                break;
            default:
                b0Var.q(activity);
                break;
        }
        return cc.r.f5602a;
    }
}
