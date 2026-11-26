package kg;

import android.app.Activity;
import java.util.HashMap;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26845a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ k f26846b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ z0 f26847c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ z0 f26848d;

    public /* synthetic */ l0(k kVar, z0 z0Var, z0 z0Var2, int i10) {
        this.f26845a = i10;
        this.f26846b = kVar;
        this.f26847c = z0Var;
        this.f26848d = z0Var2;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f26845a;
        z0 z0Var = this.f26848d;
        z0 z0Var2 = this.f26847c;
        k kVar = this.f26846b;
        switch (i10) {
            case 0:
                Activity activity = kVar.f26826a;
                ah.a.f(26431228739584L, xa.k.f36809a);
                wh.n0 n0Var = v0.f26937d;
                if (n0Var != null) {
                    n0Var.invoke(activity);
                } else {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    studio.scillarium.ottnavigator.b.a.b().b();
                    HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
                    v0.f(kVar, z0Var2, z0Var, null, 8);
                    cc.r rVar = cc.r.f5602a;
                }
                break;
            default:
                v0.f(kVar, z0Var2, z0Var, null, 8);
                break;
        }
        return cc.r.f5602a;
    }
}
