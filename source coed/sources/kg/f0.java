package kg;

import android.os.Handler;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26596a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ z0 f26597b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ k f26598c;

    public /* synthetic */ f0(k kVar, z0 z0Var) {
        this.f26598c = kVar;
        this.f26597b = z0Var;
    }

    public /* synthetic */ f0(z0 z0Var, k kVar) {
        this.f26597b = z0Var;
        this.f26598c = kVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f26596a;
        int i11 = 1;
        k kVar = this.f26598c;
        z0 z0Var = this.f26597b;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_search), false, null, 14).q(kVar.f26826a, null, new ag.j(i11, z0Var, kVar));
                break;
            default:
                cg.z zVar = z0Var.f26995i;
                zVar.e(Boolean.valueOf(true ^ zVar.a()));
                pc.l<k, cc.r> lVar = z0Var.f27000o;
                if (lVar != null) {
                    lVar.invoke(kVar);
                }
                if (kVar.f26826a instanceof MainActivity) {
                    cc.n nVar = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    v0.d dVar = new v0.d(kVar);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(dVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(dVar, jLongValue);
                    }
                }
                break;
        }
        return cc.r.f5602a;
    }
}
