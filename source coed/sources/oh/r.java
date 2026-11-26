package oh;

import android.app.Activity;
import android.net.Uri;
import android.os.Handler;
import java.lang.ref.WeakReference;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30577a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30578b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30579c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f30580d;

    public /* synthetic */ r(Activity activity, ng.e eVar, pc.a aVar) {
        this.f30577a = 1;
        this.f30578b = activity;
        this.f30580d = eVar;
        this.f30579c = aVar;
    }

    public /* synthetic */ r(Activity activity, pc.a aVar, pc.a aVar2) {
        this.f30577a = 3;
        this.f30579c = aVar;
        this.f30578b = activity;
        this.f30580d = aVar2;
    }

    public /* synthetic */ r(Object obj, Object obj2, Object obj3, int i10) {
        this.f30577a = i10;
        this.f30580d = obj;
        this.f30578b = obj2;
        this.f30579c = obj3;
    }

    public /* synthetic */ r(jh.j jVar, pc.a aVar, Activity activity) {
        this.f30577a = 2;
        this.f30580d = jVar;
        this.f30579c = aVar;
        this.f30578b = activity;
    }

    /* JADX WARN: Code duplicated, block: B:42:0x0123  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30577a;
        int i11 = 2;
        int i12 = 1;
        Object obj = this.f30579c;
        Object obj2 = this.f30578b;
        Object obj3 = this.f30580d;
        switch (i10) {
            case 0:
                ng.c cVar = (ng.c) obj3;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename);
                ah.a.f(125344325566464L, xa.k.f36809a);
                sh.a3 a3Var = new sh.a3(string, false, null, 14);
                sh.a3.p(a3Var, cVar.f29018b, 2);
                a3Var.q((Activity) obj2, null, new ah.n2(i12, cVar, (pc.a) obj));
                break;
            case 1:
                Activity activity = (Activity) obj2;
                kg.h0 h0Var = new kg.h0((ng.e) obj3, activity, (pc.a) obj, i12);
                if (kg.g3.Y.l(true)) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.a().l()) {
                        cc.n nVar = ah.x3.f1092a;
                        if (ah.x3.c(2)) {
                            boolean z10 = vh.m1.f35931a;
                            vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                            ah.x3.d(activity, 2, true, new ng.a(h0Var, 1));
                        } else {
                            h0Var.invoke();
                        }
                    } else {
                        h0Var.invoke();
                    }
                } else {
                    h0Var.invoke();
                }
                break;
            case 2:
                jh.j jVar = (jh.j) obj3;
                pc.a aVar = (pc.a) obj;
                Activity activity2 = (Activity) obj2;
                ah.e2.f761a.getClass();
                ah.e2.f768h.x(jVar, true);
                if (aVar != null) {
                    aVar.invoke();
                }
                new n1(activity2, null, jVar, aVar, null, 50);
                break;
            case 3:
                pc.a aVar2 = (pc.a) obj;
                Activity activity3 = (Activity) obj2;
                pc.a aVar3 = (pc.a) obj3;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                new sh.w(new th.b(activity3, new ah.w0(5, activity3, aVar3)), new lh.o(activity3, i11), null, 4).m(activity3);
                break;
            case 4:
                sh.x xVar = (sh.x) obj2;
                kg.k kVar = (kg.k) obj;
                kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
                for (cc.o oVar : (List) obj3) {
                    try {
                        if (vh.y.d(kVar.f26826a, (Uri) oVar.f5599b, (String) oVar.f5598a) != null) {
                            yVar.f27029a++;
                        }
                    } catch (Exception e10) {
                        ag.g0.b(e10, null);
                    }
                }
                xVar.b();
                cc.n nVar2 = ag.g0.f588c;
                Activity activity4 = kVar.f26826a;
                Integer num = -1;
                long jLongValue = num.longValue();
                vh.v vVar = new vh.v(activity4 != null ? new WeakReference(activity4) : null, yVar, kVar);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(vVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(vVar, jLongValue);
                }
                break;
            default:
                wh.a.c(new kg.b0((String) obj3, (String) obj2, (pc.l) obj, 7, false));
                break;
        }
        return cc.r.f5602a;
    }
}
