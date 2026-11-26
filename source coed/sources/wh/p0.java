package wh;

import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class p0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static s0 f36523a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final cg.z f36524a = new cg.z("account/login", false, null, false, null, false, null, 1534);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final cg.z f36525b = new cg.z("account/pass", false, null, false, null, false, null, 1534);

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final cg.z f36526c = new cg.z("account/pst", false, null, false, null, false, null, 1534);
    }

    public static boolean a(boolean z10) {
        t0 t0Var = wh.a.f36431a;
        t0 t0Var2 = wh.a.f36431a;
        if (t0Var2 == null) {
            if (z10 && (a.f36524a.c() != null || a.f36525b.c() != null)) {
                int iD = a.f36526c.d() + ((int) (ag.h0.r(3) / 1000));
                cc.n nVar = ag.g0.f588c;
                if (iD > ((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000)))) {
                    return true;
                }
            }
        } else if (t0Var2.f36541c > 0 && !t0Var2.f36540b.isEmpty() && t0Var2.f36543e < t0Var2.f36541c) {
            cc.n nVar2 = vh.b0.f35783a;
            String strA = vh.b0.a(vh.k.f());
            List listS0 = dc.s.s0(t0Var2.f36540b, Math.max(0, t0Var2.f36541c - t0Var2.f36543e));
            if (!(listS0 instanceof Collection) || !listS0.isEmpty()) {
                Iterator it = listS0.iterator();
                while (it.hasNext()) {
                    if (kotlin.jvm.internal.l.a(((t0.d) it.next()).f36551a, strA)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public static void b() {
        cc.n nVar = ag.g0.f588c;
        a.f36526c.e(a(false) ? Integer.valueOf((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))) : null);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        dh.j jVar = studio.scillarium.ottnavigator.b.a.a().f33464a;
        if (jVar != null) {
            jVar.g();
        }
    }
}
