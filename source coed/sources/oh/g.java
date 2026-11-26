package oh;

import android.app.Activity;
import android.os.Handler;
import android.util.LruCache;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.ui.views.ListWDesc;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30296a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ng.c f30297b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30298c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f30299d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f30300e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ Object f30301f;

    public /* synthetic */ g(Activity activity, lh.f fVar, ng.c cVar, cc.n nVar, pc.a aVar) {
        this.f30298c = activity;
        this.f30299d = fVar;
        this.f30297b = cVar;
        this.f30300e = nVar;
        this.f30301f = aVar;
    }

    public /* synthetic */ g(sh.p3 p3Var, ng.e eVar, sh.p3.j jVar, sh.p3.d dVar, ng.c cVar) {
        this.f30298c = p3Var;
        this.f30299d = eVar;
        this.f30300e = jVar;
        this.f30301f = dVar;
        this.f30297b = cVar;
    }

    /* JADX WARN: Type inference failed for: r3v12, types: [T, ng.h] */
    /* JADX WARN: Type inference failed for: r3v6, types: [T, ng.h] */
    @Override // pc.a
    public final Object invoke() {
        long jDoubleValue;
        int i10 = this.f30296a;
        Object obj = this.f30301f;
        Object obj2 = this.f30300e;
        Object obj3 = this.f30299d;
        Object obj4 = this.f30298c;
        switch (i10) {
            case 0:
                Activity activity = (Activity) obj4;
                lh.f fVar = (lh.f) obj3;
                vh.m1.i(activity, fVar, new jh.i(this.f30297b, fVar, activity, (cc.n) obj2, (pc.a) obj, 1));
                break;
            default:
                sh.p3 p3Var = (sh.p3) obj4;
                ng.e eVar = (ng.e) obj3;
                sh.p3.j jVar = (sh.p3.j) obj2;
                sh.p3.d dVar = (sh.p3.d) obj;
                cc.n nVar = p3Var.f33093h;
                if (((Number) nVar.getValue()).intValue() == 0 || !eVar.f29052k) {
                    jDoubleValue = 0;
                } else {
                    cc.n nVar2 = ag.g0.f588c;
                    jDoubleValue = (long) (((Number) nVar.getValue()).doubleValue() * 3600000);
                }
                kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                ah.e2.f761a.getClass();
                ah.i0 i0Var = ah.e2.f765e;
                ?? U = ah.i0.u(i0Var, eVar, false, jDoubleValue, 2);
                a0Var.f27018a = U;
                if (U.f29073k == null && ah.j2.c(0L, eVar)) {
                    a0Var.f27018a = ah.i0.u(i0Var, eVar, false, jDoubleValue, 2);
                }
                LruCache<String, cc.j<Long, ng.h>> lruCache = sh.p3.f33085v;
                String str = eVar.f29043a;
                cc.n nVar3 = ag.g0.f588c;
                lruCache.put(str, new cc.j(Long.valueOf(System.currentTimeMillis() + ag.g0.f586a), a0Var.f27018a));
                ListWDesc listWDesc = p3Var.f33087b;
                Integer num = -1;
                long jLongValue = num.longValue();
                sh.v3 v3Var = new sh.v3(listWDesc != null ? new WeakReference(listWDesc) : null, jVar, eVar, dVar, a0Var, this.f30297b);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(v3Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(v3Var, jLongValue);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
