package lh;

import ah.e2;
import ah.i0;
import ah.v0;
import android.app.Activity;
import java.util.Collection;
import java.util.List;
import oh.c1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27944a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27945b;

    public /* synthetic */ l(Object obj, int i10) {
        this.f27944a = i10;
        this.f27945b = obj;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        switch (this.f27944a) {
            case 0:
                cg.z zVar = (cg.z) this.f27945b;
                Activity activity = (Activity) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(115972706926592L, strArr);
                ah.a.f(115989886795776L, strArr);
                e2.f761a.getClass();
                ng.e eVarH = i0.h(e2.f765e, zVar.c());
                if (eVarH != null) {
                    c1.b(eVarH, activity, null, null, null, 28);
                }
                break;
            default:
                Integer num = (Integer) this.f27945b;
                String[] strArr2 = xa.k.f36809a;
                ah.a.f(127423089737728L, strArr2);
                ah.a.f(127457449476096L, strArr2);
                e2.f761a.getClass();
                v0 v0Var = e2.f766f;
                List listX0 = dc.s.x0((Collection) obj);
                v0Var.getClass();
                v0.e(listX0, num);
                break;
        }
        return cc.r.f5602a;
    }
}
