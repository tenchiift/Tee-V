package wh;

import ah.b5;
import ah.d1;
import ah.d5;
import ah.e2;
import com.applovin.sdk.AppLovinEventTypes;
import java.util.Collection;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.g3;
import sh.s1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m0 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f36506a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f36507b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a f36508c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ pc.a f36509d;

    public /* synthetic */ m0(String str, String str2, pc.a aVar, pc.a aVar2) {
        this.f36506a = str;
        this.f36507b = str2;
        this.f36508c = aVar;
        this.f36509d = aVar2;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String str = this.f36506a;
        String str2 = this.f36507b;
        pc.a aVar = this.f36508c;
        pc.a aVar2 = this.f36509d;
        t0 t0Var = (t0) obj;
        if (t0Var != null) {
            p0.a.f36524a.e(str);
            p0.a.f36525b.e(str2);
            p0.b();
            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
            d1.b(new s1(5));
            aVar.invoke();
            String str3 = t0Var.f36544f;
            if (str3 != null) {
                cc.n nVar = ag.k.f605a;
                Map mapJ = ag.k.j(str3);
                final String strE = ag.h0.E((String) mapJ.get("type"));
                final og.v vVarP = og.a0.p(strE);
                if (vVarP != null) {
                    final String strE2 = ag.h0.E((String) mapJ.get("name"));
                    final String strE3 = ag.h0.E((String) mapJ.get("url"));
                    final String strE4 = ag.h0.E((String) mapJ.get(AppLovinEventTypes.USER_LOGGED_IN));
                    final String strE5 = ag.h0.E((String) mapJ.get("pass"));
                    final String strE6 = ag.h0.E((String) mapJ.get("token"));
                    Iterable iterable = (Iterable) og.a0.f29883b;
                    if ((iterable instanceof Collection) && ((Collection) iterable).isEmpty()) {
                        ag.g0.d(new pc.a() { // from class: wh.o0
                            @Override // pc.a
                            public final Object invoke() {
                                String strB = strE2;
                                og.v vVar = vVarP;
                                if (strB == null) {
                                    strB = vVar.b();
                                }
                                og.a0.a aVar3 = new og.a0.a(strE, strB, vVar);
                                aVar3.f29890e = strE3;
                                aVar3.f29891f = strE4;
                                aVar3.f29892g = strE5;
                                aVar3.f29893h = strE6;
                                aVar3.f29895k = true;
                                og.a0 a0Var = og.a0.f29882a;
                                og.a0.m(aVar3);
                                g3.f26686i.getClass();
                                a0Var.o(aVar3, g3.a.f());
                                e2 e2Var = e2.f761a;
                                e2Var.getClass();
                                if (ah.i0.m(e2.f765e, null, aVar3, 2)) {
                                    d5 d5Var = e2.f768h;
                                    d5Var.getClass();
                                    e2.f(e2Var, new b5(0, d5Var, new jh.c(aVar3, true)));
                                }
                                return cc.r.f5602a;
                            }
                        });
                    } else {
                        Iterator it = iterable.iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                break;
                            }
                            og.a0.a aVar3 = (og.a0.a) it.next();
                            if (!kotlin.jvm.internal.l.a(aVar3.f29888c, strE) || !kotlin.jvm.internal.l.a(aVar3.f29890e, strE3) || !kotlin.jvm.internal.l.a(aVar3.f29891f, strE4) || !kotlin.jvm.internal.l.a(aVar3.f29892g, strE5) || !kotlin.jvm.internal.l.a(aVar3.f29893h, strE6)) {
                            }
                        }
                        ag.g0.d(new pc.a() { // from class: wh.o0
                            @Override // pc.a
                            public final Object invoke() {
                                String strB = strE2;
                                og.v vVar = vVarP;
                                if (strB == null) {
                                    strB = vVar.b();
                                }
                                og.a0.a aVar4 = new og.a0.a(strE, strB, vVar);
                                aVar4.f29890e = strE3;
                                aVar4.f29891f = strE4;
                                aVar4.f29892g = strE5;
                                aVar4.f29893h = strE6;
                                aVar4.f29895k = true;
                                og.a0 a0Var = og.a0.f29882a;
                                og.a0.m(aVar4);
                                g3.f26686i.getClass();
                                a0Var.o(aVar4, g3.a.f());
                                e2 e2Var = e2.f761a;
                                e2Var.getClass();
                                if (ah.i0.m(e2.f765e, null, aVar4, 2)) {
                                    d5 d5Var = e2.f768h;
                                    d5Var.getClass();
                                    e2.f(e2Var, new b5(0, d5Var, new jh.c(aVar4, true)));
                                }
                                return cc.r.f5602a;
                            }
                        });
                    }
                }
            }
        } else if (aVar2 != null) {
            aVar2.invoke();
        }
        return cc.r.f5602a;
    }
}
