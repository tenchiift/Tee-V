package oh;

import android.app.Activity;
import android.view.KeyEvent;
import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o3 implements View.OnKeyListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30476a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30477b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30478c;

    public /* synthetic */ o3(int i10, Object obj, Object obj2) {
        this.f30476a = i10;
        this.f30477b = obj;
        this.f30478c = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0060  */
    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
        int i11 = this.f30476a;
        Object obj = this.f30478c;
        Object obj2 = this.f30477b;
        switch (i11) {
            case 0:
                ng.h hVar = (ng.h) obj2;
                p3.a aVar = (p3.a) obj;
                if (keyEvent.getAction() != 0 || keyEvent.getRepeatCount() <= 0 || !vh.k0.f35915a.contains(Integer.valueOf(i10))) {
                    return false;
                }
                ah.e2.f761a.getClass();
                ng.e eVarH = ah.i0.h(ah.e2.f765e, hVar.f29064a);
                if (eVarH == null) {
                    return false;
                }
                c1.b(eVarH, aVar.f30541i, null, null, null, 28);
                return true;
            default:
                sh.q1 q1Var = (sh.q1) obj2;
                nh.u uVar = q1Var.f33159e;
                Activity activity = (Activity) obj;
                if (vh.k0.f35916b.contains(Integer.valueOf(i10))) {
                    cc.n nVar = ag.g0.f588c;
                    q1Var.f33163i = System.currentTimeMillis() + ag.g0.f586a;
                }
                if (keyEvent.getAction() == 1 && !keyEvent.isCanceled() && keyEvent.getRepeatCount() == 0 && !vh.k0.f35915a.contains(Integer.valueOf(i10))) {
                    if (sh.q1.e.f33191a[vh.h0.d(i10, null).ordinal()] != 1) {
                        return keyEvent.getAction() == 0 ? false : false;
                    }
                    q1Var.d();
                    uVar.j(kg.e3.Q);
                } else {
                    if (keyEvent.getAction() == 0 || keyEvent.isCanceled() || keyEvent.getRepeatCount() != 1 || !vh.k0.f35915a.contains(Integer.valueOf(i10))) {
                        return false;
                    }
                    mh.p<Object> pVar = q1Var.f33162h;
                    Object objH = (pVar != null ? pVar : null).h();
                    if (objH == null) {
                        return false;
                    }
                    if (objH instanceof sh.q1.c) {
                        ((sh.q1.c) objH).f33187k.invoke(uVar, q1Var);
                    } else if (objH instanceof ng.e) {
                        c1.b((ng.e) objH, activity, null, null, null, 28);
                    }
                }
                return true;
        }
    }
}
