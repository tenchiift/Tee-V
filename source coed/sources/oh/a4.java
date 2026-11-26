package oh;

import ah.d5;
import android.net.Uri;
import android.os.Handler;
import androidx.fragment.app.FragmentActivity;
import com.applovin.sdk.AppLovinEventTypes;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a4 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30127a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30128b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30129c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f30130d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Serializable f30131e;

    public /* synthetic */ a4(d4 d4Var, jh.j jVar, String str, jh.j jVar2) {
        this.f30128b = d4Var;
        this.f30129c = jVar;
        this.f30131e = str;
        this.f30130d = jVar2;
    }

    public /* synthetic */ a4(vg.e1 e1Var, HashMap map, HashMap map2, ArrayList arrayList) {
        this.f30128b = e1Var;
        this.f30129c = map;
        this.f30130d = map2;
        this.f30131e = arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:37:0x008a  */
    /* JADX WARN: Type inference failed for: r4v6, types: [java.lang.Object, java.util.List] */
    @Override // pc.l
    public final Object invoke(Object obj) {
        vg.a1.c cVar;
        Integer numValueOf;
        String strE;
        Object next;
        int i10 = this.f30127a;
        Serializable serializable = this.f30131e;
        Object obj2 = this.f30130d;
        Object obj3 = this.f30129c;
        Object obj4 = this.f30128b;
        switch (i10) {
            case 0:
                final d4 d4Var = (d4) obj4;
                final jh.j jVar = (jh.j) obj3;
                final String str = (String) serializable;
                final jh.j jVar2 = (jh.j) obj2;
                final String str2 = (String) obj;
                if (xc.n.J(str2)) {
                    boolean z10 = vh.m1.f35931a;
                    FragmentActivity fragmentActivityD = d4Var.d();
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    vh.m1.B(fragmentActivityD, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found), null);
                } else {
                    ah.e2.f(ah.e2.f761a, new pc.a() { // from class: oh.w3
                        @Override // pc.a
                        public final Object invoke() {
                            d4 d4Var2 = d4Var;
                            sh.x xVar = new sh.x(d4Var2.d());
                            jh.j jVar3 = jVar;
                            jVar3.f25968d.clear();
                            String str3 = str2;
                            jVar3.f25976m = str3;
                            ah.e2.f761a.getClass();
                            d5 d5Var = ah.e2.f768h;
                            String string = Uri.parse(str).buildUpon().appendQueryParameter(AppLovinEventTypes.USER_EXECUTED_SEARCH, str3).toString();
                            d5Var.getClass();
                            d5.n(string, jVar3);
                            jVar3.f25966b = ng.j.f29089o;
                            cc.n nVar = ag.g0.f588c;
                            Integer num = -1;
                            long jLongValue = num.longValue();
                            d4.f fVar = new d4.f(xVar, d4Var2, jVar3, jVar2);
                            if (jLongValue <= 0) {
                                ((Handler) ag.g0.f588c.getValue()).post(fVar);
                            } else {
                                ((Handler) ag.g0.f588c.getValue()).postDelayed(fVar, jLongValue);
                            }
                            return cc.r.f5602a;
                        }
                    });
                }
                break;
            default:
                vg.e1 e1Var = (vg.e1) obj4;
                HashMap map = (HashMap) obj3;
                HashMap map2 = (HashMap) obj2;
                ArrayList arrayList = (ArrayList) serializable;
                vg.e1.a aVar = (vg.e1.a) obj;
                String str3 = aVar.f35606a;
                int i11 = aVar.f35612g * 24;
                vg.e1.b bVar2 = e1Var.f35605i;
                if (!bVar2.f35616b && aVar.f35611f == 1) {
                    bVar2.f35616b = true;
                    if (bVar2.f35617c < i11) {
                        bVar2.f35617c = i11;
                    }
                }
                map.clear();
                Object obj5 = e1Var.f35605i.f35615a;
                if (obj5 != null) {
                    Iterator it = ((Iterable) obj5).iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!kotlin.jvm.internal.l.a(((vg.a1.c) next).f35526a, aVar.f35610e));
                    cVar = (vg.a1.c) next;
                } else {
                    cVar = null;
                }
                map.put(fh.g.b.f22927g, cVar != null ? cVar.f35527b : null);
                ng.c cVarD = og.m.D(map, map2);
                int i12 = cVarD.f29022f;
                if ((1 > i12 || i12 >= Integer.MAX_VALUE) && cVar != null) {
                    ?? r10 = e1Var.f35605i.f35615a;
                    if (r10 != 0) {
                        int iIndexOf = r10.indexOf(cVar);
                        numValueOf = Integer.valueOf(iIndexOf);
                        if (iIndexOf == -1) {
                            numValueOf = null;
                        }
                    } else {
                        numValueOf = null;
                    }
                    if (numValueOf != null) {
                        cVarD.f29022f = numValueOf.intValue() + 1;
                    }
                }
                ng.e eVar = new ng.e();
                og.a0.a aVar2 = e1Var.f30064a;
                if (aVar2 == null) {
                    aVar2 = null;
                }
                if (aVar2.f29887b < 1618645516000L) {
                    eVar.w(String.valueOf(aVar.f35607b), str3);
                } else {
                    eVar.w(null, str3);
                }
                if (aVar.f35613h) {
                    eVar.b("a", "1");
                }
                eVar.f29045c = str3;
                eVar.f29048f = cVarD;
                eVar.f29049g = String.valueOf(aVar.f35607b);
                String str4 = aVar.f35608c;
                if (str4 != null && !xc.n.J(str4) && xc.n.y(str4, "://", false) && xc.l.w(str4, "http", false) && (strE = ag.h0.E(str4)) != null) {
                    eVar.f29047e = strE;
                }
                eVar.f29050h = ag.h0.E(aVar.f35609d);
                eVar.f29052k = aVar.f35611f > 0;
                if (i11 > 0) {
                    eVar.f29053l = ag.h0.s(Integer.valueOf(i11));
                }
                String strN = vg.e1.N(aVar.f35614i);
                if (strN != null) {
                    eVar.b("sfl", strN);
                }
                if (kotlin.jvm.internal.l.a(aVar.j, "radio_streams")) {
                    eVar.b("type", "radio");
                }
                arrayList.add(eVar);
                break;
        }
        return cc.r.f5602a;
    }
}
