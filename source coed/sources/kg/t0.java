package kg;

import ah.d5;
import android.net.Uri;
import android.os.Handler;
import com.applovin.sdk.AppLovinEventTypes;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import oh.d4;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26914a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26915b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26916c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26917d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f26918e;

    public /* synthetic */ t0(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f26914a = i10;
        this.f26915b = obj;
        this.f26916c = obj2;
        this.f26917d = obj3;
        this.f26918e = obj4;
    }

    @Override // pc.a
    public final Object invoke() {
        Object next;
        int i10 = this.f26914a;
        Object obj = null;
        Object obj2 = this.f26918e;
        Object obj3 = this.f26917d;
        Object obj4 = this.f26916c;
        Object obj5 = this.f26915b;
        switch (i10) {
            case 0:
                k kVar = (k) obj5;
                kVar.f26827b.add((z0) obj4);
                v0.f(kVar, (z0) obj3, null, (sh.h) obj2, 4);
                break;
            case 1:
                List list = (List) obj5;
                jh.j jVar = (jh.j) obj4;
                sh.x xVar = (sh.x) obj3;
                d4 d4Var = (d4) obj2;
                ah.e2.f761a.getClass();
                jh.j jVar2 = ah.e2.f768h.f741b;
                Iterator it = dc.s.t0(list.size() - 1, list).iterator();
                while (it.hasNext()) {
                    List listX = xc.n.X((String) it.next(), new String[]{"🗀"}, 0, 6);
                    Iterator it2 = jVar2.f25968d.iterator();
                    do {
                        ag.y.a aVar = (ag.y.a) it2;
                        if (!aVar.hasNext()) {
                            next = null;
                            break;
                        }
                        next = aVar.next();
                    } while (!kotlin.jvm.internal.l.a(((jh.j) next).f25967c.e(), listX.get(0)));
                    jh.j jVar3 = (jh.j) next;
                    if (jVar3 == null) {
                        break;
                    }
                    if (listX.size() == 2) {
                        jVar3.f25968d.clear();
                        jVar3.f25976m = (String) listX.get(1);
                        ah.e2.f761a.getClass();
                        d5 d5Var = ah.e2.f768h;
                        String str = jVar3.f25975l;
                        if (str == null) {
                            str = "";
                        }
                        String string = Uri.parse(str).buildUpon().appendQueryParameter(AppLovinEventTypes.USER_EXECUTED_SEARCH, (String) listX.get(1)).toString();
                        d5Var.getClass();
                        d5.n(string, jVar3);
                        jVar3.f25966b = ng.j.f29089o;
                    } else if (jVar3.f25966b == ng.j.f29079d) {
                        ah.e2.f761a.getClass();
                        ah.e2.f768h.getClass();
                        d5.n(null, jVar3);
                    }
                    jVar2 = jVar3;
                }
                Iterator it3 = jVar2.f25968d.iterator();
                while (true) {
                    ag.y.a aVar2 = (ag.y.a) it3;
                    if (!aVar2.hasNext()) {
                        break;
                    }
                    Object next2 = aVar2.next();
                    if (kotlin.jvm.internal.l.a(((jh.j) next2).f25967c.e(), jVar.f25967c.e())) {
                        obj = next2;
                        break;
                    }
                }
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                d4.g gVar = new d4.g(xVar, (jh.j) obj, d4Var);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(gVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(gVar, jLongValue);
                }
                break;
            default:
                ArrayList arrayList = (ArrayList) obj5;
                th.m mVar = (th.m) obj4;
                th.m.a aVar3 = mVar.f34520d;
                Map map = (Map) obj3;
                String str2 = (String) obj2;
                if (arrayList.size() == 1) {
                    mh.p<Object> pVar = aVar3.f34528h;
                    if (pVar == null) {
                        pVar = null;
                    }
                    pVar.f(map.get(dc.s.b0(arrayList)), null);
                    mh.p<Object> pVar2 = aVar3.f34528h;
                    (pVar2 != null ? pVar2 : null).e();
                } else {
                    mVar.b(map, str2, arrayList);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
