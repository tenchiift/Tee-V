package wh;

import ah.j1;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Semaphore;
import sh.e2;
import vh.k1;

/* JADX INFO: loaded from: classes4.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static volatile t0 f36431a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Semaphore f36432b = new Semaphore(1);

    public static void a(pc.l lVar, zf.a aVar) {
        String[] strArr = xa.j.f36808a;
        ah.a.f(1679332212736L, strArr);
        ah.a.f(1713691951104L, strArr);
        Semaphore semaphore = f36432b;
        semaphore.acquire();
        try {
            ((zf.h.a) zf.h.f37654a.getValue()).a(aVar, new j1(lVar, aVar), new k1(lVar, aVar));
        } catch (Exception e10) {
            semaphore.release();
            throw e10;
        }
    }

    public static void b(String str, String str2, pc.l lVar) {
        String[] strArr = xa.j.f36808a;
        ah.a.f(1803886264320L, strArr);
        ah.a.f(1829656068096L, strArr);
        ah.a.f(1868310773760L, strArr);
        ag.g0.d(new kg.s0(str, str2, lVar, 5));
    }

    public static void c(pc.a aVar) {
        String[] strArr = xa.j.f36808a;
        ah.a.f(2134598746112L, strArr);
        if (f36431a == null) {
            return;
        }
        ig.b bVar = new ig.b(aVar, 1);
        ah.a.f(2147483648000L, strArr);
        ag.g0.d(new e2(bVar, 1));
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r0v3, types: [java.util.ArrayList] */
    public static void d(t0 t0Var) {
        Object arrayList;
        List<t0.b> list;
        f36431a = t0Var;
        Object obj = vh.g.f35870a;
        if (t0Var == null || (list = t0Var.f36545g) == null) {
            arrayList = dc.u.f21755a;
        } else {
            List<t0.b> list2 = list;
            arrayList = new ArrayList(dc.m.O(list2));
            for (t0.b bVar : list2) {
                arrayList.add(new vh.g.a(bVar.f36549a, bVar.f36550b));
            }
        }
        vh.g.f35870a = arrayList;
    }
}
