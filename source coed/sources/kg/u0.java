package kg;

import android.app.Activity;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26922a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26923b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26924c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26925d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f26926e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ Object f26927f;

    public /* synthetic */ u0(Object obj, Object obj2, Object obj3, Object obj4, Object obj5, int i10) {
        this.f26922a = i10;
        this.f26923b = obj;
        this.f26924c = obj2;
        this.f26925d = obj3;
        this.f26926e = obj4;
        this.f26927f = obj5;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f26922a) {
            case 0:
                k kVar = (k) this.f26923b;
                z0 z0Var = (z0) this.f26924c;
                z0 z0Var2 = (z0) this.f26925d;
                v0.j(kVar, z0Var, z0Var2, (Map) this.f26926e, (sh.h) this.f26927f, null, z0Var2.f26995i, 160);
                break;
            default:
                String str = (String) this.f26923b;
                String str2 = (String) this.f26924c;
                wh.e eVar = (wh.e) this.f26925d;
                String str3 = (String) this.f26926e;
                String str4 = (String) this.f26927f;
                String[] strArr = xa.j.f36808a;
                if (!str.equals(str2)) {
                    eVar.a(str3, str, str2);
                    boolean z10 = vh.m1.f35931a;
                    Activity activity = eVar.f36444a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password_does_not_match);
                    ah.a.f(9676561317888L, strArr);
                    vh.m1.B(activity, string, null);
                } else {
                    wh.t0 t0Var = wh.a.f36431a;
                    hh.i iVar = new hh.i(6, eVar, str4);
                    ah.a.f(2052994367488L, strArr);
                    ah.a.f(2087354105856L, strArr);
                    ah.a.f(2121713844224L, strArr);
                    ag.g0.d(new oh.y2(str3, str, iVar, 2));
                }
                break;
        }
        return cc.r.f5602a;
    }
}
