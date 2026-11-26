package lh;

import ag.g0;
import ah.e2;
import ah.v1;
import android.app.Activity;
import java.util.Collection;
import java.util.concurrent.Semaphore;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import vh.h0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27942a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27943b;

    public /* synthetic */ k(Object obj, int i10) {
        this.f27942a = i10;
        this.f27943b = obj;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0034  */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int i10 = this.f27942a;
        String[] strArr = xa.k.f36809a;
        Object obj3 = this.f27943b;
        switch (i10) {
            case 0:
                Activity activity = (Activity) obj;
                ah.a.f(113150913413120L, strArr);
                ah.a.f(113168093282304L, strArr);
                ng.c cVarA = LauncherButtons.a.a(LauncherButtons.f33641f, ((cg.z) obj3).c());
                if (cVarA != null) {
                    oh.u.c(cVarA, activity, null, 12);
                }
                break;
            case 1:
                pc.a aVar = (pc.a) obj3;
                Collection<ng.e> collection = (Collection) obj2;
                ah.a.f(125855426674688L, strArr);
                ah.a.f(125889786413056L, strArr);
                for (ng.e eVar : (Collection) obj) {
                    e2.f761a.getClass();
                    e2.f769i.getClass();
                    v1.i(eVar, true);
                }
                for (ng.e eVar2 : collection) {
                    e2.f761a.getClass();
                    e2.f769i.getClass();
                    v1.i(eVar2, false);
                }
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
            default:
                Activity activity2 = (Activity) obj3;
                ng.e eVar3 = (ng.e) obj;
                ng.h hVar = (ng.h) obj2;
                if (hVar.u() > eVar3.p()) {
                    long jV = hVar.v();
                    cc.n nVar = g0.f588c;
                    if (jV < System.currentTimeMillis() + g0.f586a) {
                        Semaphore semaphore = h0.f35876a;
                        h0.g(activity2, eVar3, hVar, eVar3.f29048f);
                    } else {
                        new sh.r(hVar, activity2).a();
                    }
                } else {
                    new sh.r(hVar, activity2).a();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
