package kg;

import android.app.Activity;
import java.util.Collections;
import java.util.HashMap;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26797a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26798b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26799c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26800d;

    public /* synthetic */ h0(Object obj, Object obj2, Object obj3, int i10) {
        this.f26797a = i10;
        this.f26798b = obj;
        this.f26799c = obj2;
        this.f26800d = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        String str;
        int i10 = 8;
        int i11 = 1;
        switch (this.f26797a) {
            case 0:
                k kVar = (k) this.f26798b;
                z0 z0Var = (z0) this.f26799c;
                z0 z0Var2 = (z0) this.f26800d;
                Activity activity = kVar.f26826a;
                ah.a.f(26431228739584L, xa.k.f36809a);
                wh.n0 n0Var = v0.f26937d;
                if (n0Var != null) {
                    n0Var.invoke(activity);
                } else {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    studio.scillarium.ottnavigator.b.a.b().b();
                    HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
                    v0.f(kVar, z0Var, z0Var2, null, 8);
                    cc.r rVar = cc.r.f5602a;
                }
                break;
            case 1:
                ng.e eVar = (ng.e) this.f26798b;
                Activity activity2 = (Activity) this.f26799c;
                pc.a aVar = (pc.a) this.f26800d;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.a3 a3Var = new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename), false, null, 14);
                sh.a3.p(a3Var, eVar.f29045c, 2);
                a3Var.q(activity2, null, new gh.g(i11, eVar, aVar));
                break;
            case 2:
                sh.r2 r2Var = (sh.r2) this.f26798b;
                String str2 = (String) this.f26799c;
                sh.r2.c cVar = (sh.r2.c) this.f26800d;
                sh.r2.c cVar2 = r2Var.f33222h;
                cVar2.f33234d = str2;
                cVar2.f33235e.setText(cVar.f33234d);
                r2Var.d(Collections.singletonList(str2), false);
                break;
            default:
                String str3 = (String) this.f26798b;
                String str4 = (String) this.f26799c;
                hh.i iVar = (hh.i) this.f26800d;
                wh.t0 t0Var = wh.a.f36431a;
                if (t0Var != null && (str = t0Var.f36539a) != null) {
                    String[] strArr = xa.j.f36808a;
                    wh.a.a(new ah.b0(iVar, i10), new zf.a(ah.a.f(3199750635520L, strArr), ah.a.f(3234110373888L, strArr), dc.b0.g(new cc.j(ah.a.f(3264175144960L, strArr), str), new cc.j(ah.a.f(3298534883328L, strArr), str3), new cc.j(ah.a.f(3315714752512L, strArr), str4)), true));
                }
                break;
        }
        return cc.r.f5602a;
    }
}
