package ah;

import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1088a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1089b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1090c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f1091d;

    public /* synthetic */ x2(Activity activity, ng.e eVar, pc.a aVar) {
        this.f1088a = 4;
        this.f1089b = eVar;
        this.f1091d = aVar;
        this.f1090c = activity;
    }

    public /* synthetic */ x2(Activity activity, sh.g4 g4Var, jg.q0 q0Var) {
        this.f1088a = 6;
        this.f1090c = activity;
        this.f1089b = g4Var;
        this.f1091d = q0Var;
    }

    public /* synthetic */ x2(Object obj, Object obj2, Object obj3, int i10) {
        this.f1088a = i10;
        this.f1089b = obj;
        this.f1090c = obj2;
        this.f1091d = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f1088a;
        int i11 = 1;
        int i12 = 0;
        Object obj = this.f1091d;
        Object obj2 = this.f1089b;
        Object obj3 = this.f1090c;
        switch (i10) {
            case 0:
                dg.a aVar = (dg.a) obj2;
                Activity activity = (Activity) obj3;
                pc.a aVar2 = (pc.a) obj;
                if (aVar.f21827e != null) {
                    new sh.e0(aVar.f21824b, new s2(aVar, activity, aVar2, i12)).m(activity);
                } else {
                    CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
                    b3.f(activity, aVar, aVar2);
                }
                return cc.r.f5602a;
            case 1:
                cc.n nVar = ag.k.f605a;
                return xc.n.l0(ag.k.b((JsonReader) obj2, (String) obj3, ((jh.a0) obj).f25837k)).toString();
            case 2:
                lh.v vVar = (lh.v) obj3;
                kg.g3.a.c(kg.g3.f26686i, kg.g3.U1, ((Map.Entry) obj2).getKey());
                vVar.f();
                vVar.e((sh.x0) obj);
                return cc.r.f5602a;
            case 3:
                mg.h hVar = (mg.h) obj2;
                String str = (String) obj3;
                sh.x xVar = (sh.x) obj;
                if (hVar.f28376b) {
                    new ch.o();
                    kg.j1 j1Var = new kg.j1(hVar, str, xVar, i11);
                    String[] strArr = xa.k.f36809a;
                    a.f(144199231995904L, strArr);
                    a.f(144220706832384L, strArr);
                    ch.o.a(new zf.a((String) null, a.f(144233591734272L, strArr), Collections.singletonMap(a.f(144285131341824L, strArr), str), false), new ch.d(j1Var, i12), new ch.h(j1Var, i12));
                } else {
                    hVar.c(hVar.f28375a, null, hVar.f28377c ? bg.f.a(str, null, null, 62) : null, xVar);
                }
                return cc.r.f5602a;
            case 4:
                ng.e eVar = (ng.e) obj2;
                pc.a aVar3 = (pc.a) obj;
                Activity activity2 = (Activity) obj3;
                e2.f761a.getClass();
                i0.w(e2.f765e, null, eVar, true, 1);
                if (aVar3 != null) {
                    aVar3.invoke();
                }
                new oh.n1(activity2, eVar.f29048f, eVar, aVar3, null, 48);
                return cc.r.f5602a;
            case 5:
                m1 m1VarQ = ((ng.e) obj2).q();
                m1VarQ.getClass();
                m1VarQ.e(dc.s.x0(new LinkedHashSet(dc.s.m0(m1VarQ.b(), (String) obj))));
                cc.r rVar = cc.r.f5602a;
                e2.f761a.getClass();
                v1 v1Var = e2.f769i;
                v1Var.getClass();
                cc.n nVar2 = ag.g0.f588c;
                v1Var.f1057f.a();
                i0.q(e2.f765e);
                ((ng.a) obj3).invoke();
                return cc.r.f5602a;
            default:
                Activity activity3 = (Activity) obj3;
                sh.g4 g4Var = (sh.g4) obj2;
                jg.q0 q0Var = (jg.q0) obj;
                LayoutInflater layoutInflater = activity3.getLayoutInflater();
                boolean z10 = vh.m1.f35931a;
                View viewInflate = layoutInflater.inflate(vh.m1.y(activity3) ? g4Var.h() : g4Var.h(), (ViewGroup) null);
                cc.n nVar3 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                sh.c cVar = new sh.c(g4Var, viewInflate, activity3, q0Var);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(cVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar, jLongValue);
                }
                return cc.r.f5602a;
        }
    }
}
