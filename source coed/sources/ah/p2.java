package ah;

import android.os.Handler;
import android.util.SparseArray;
import com.huawei.openalliance.ad.ppskit.am;
import defpackage.nl;
import java.io.IOException;
import java.net.Authenticator;
import java.net.InetSocketAddress;
import java.net.PasswordAuthentication;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.SocketAddress;
import java.net.URI;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class p2 extends p {

    public static final class a implements Runnable {
        @Override // java.lang.Runnable
        public final void run() {
            try {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                dh.j jVar = studio.scillarium.ottnavigator.b.a.a().f33464a;
                if (jVar != null) {
                    jVar.f21854c.getValue();
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class b extends ProxySelector {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Proxy f960a;

        public b(Proxy proxy) {
            this.f960a = proxy;
        }

        @Override // java.net.ProxySelector
        public final void connectFailed(URI uri, SocketAddress socketAddress, IOException iOException) {
        }

        @Override // java.net.ProxySelector
        public final List<Proxy> select(URI uri) {
            return Collections.singletonList(this.f960a);
        }
    }

    public static final class c extends Authenticator {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ cc.j<String, String> f961a;

        public c(cc.j<String, String> jVar) {
            this.f961a = jVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.net.Authenticator
        public final PasswordAuthentication getPasswordAuthentication() {
            cc.j<String, String> jVar = this.f961a;
            return new PasswordAuthentication((String) jVar.f5588a, ((String) jVar.f5589b).toCharArray());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static int e(ng.e eVar) {
        int iIntValue;
        Integer num = eVar.q().f908q;
        if (num != null) {
            int iIntValue2 = num.intValue();
            kg.g3.f26686i.getClass();
            Collection collectionValues = kg.g3.a.g().values();
            ArrayList arrayList = new ArrayList(dc.m.O(collectionValues));
            Iterator it = collectionValues.iterator();
            while (it.hasNext()) {
                arrayList.add(Integer.valueOf(((Number) ((cc.j) it.next()).f5588a).intValue()));
            }
            if (!arrayList.contains(Integer.valueOf(iIntValue2))) {
                num = null;
            }
            if (num != null && ((iIntValue = num.intValue()) != 3 || hg.b.b())) {
                return iIntValue;
            }
        }
        String strA = eVar.a("cdc");
        if (strA != null) {
            for (String str : xc.n.X(strA, new String[]{","}, 0, 6)) {
                kg.g3.f26686i.getClass();
                cc.j jVar = (cc.j) kg.g3.a.g().get(str);
                if (jVar != null) {
                    Number number = (Number) jVar.f5588a;
                    if (number.intValue() != 3 || hg.b.b()) {
                        return number.intValue();
                    }
                }
            }
        }
        return 0;
    }

    public static int[] f() {
        List<og.a0.a> list = og.a0.f29884c;
        if (list.isEmpty()) {
            return new int[0];
        }
        String strC = kg.f3.f26608e.c();
        if (strC == null || xc.n.J(strC) || strC.equals("0")) {
            return new int[0];
        }
        List listW = xc.n.W(strC, new char[]{','}, 6);
        ArrayList arrayList = new ArrayList(dc.m.O(listW));
        Iterator it = listW.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(androidx.lifecycle.s.t(0, (String) it.next())));
        }
        if (!arrayList.isEmpty()) {
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                int iIntValue = ((Number) obj).intValue();
                List<og.a0.a> list2 = list;
                if (!(list2 instanceof Collection) || !list2.isEmpty()) {
                    Iterator<T> it2 = list2.iterator();
                    while (it2.hasNext()) {
                        if (((og.a0.a) it2.next()).f29886a == iIntValue) {
                            List listW2 = xc.n.W(strC, new char[]{','}, 6);
                            ArrayList arrayList2 = new ArrayList(dc.m.O(listW2));
                            Iterator it3 = listW2.iterator();
                            while (it3.hasNext()) {
                                arrayList2.add(Integer.valueOf(androidx.lifecycle.s.t(0, (String) it3.next())));
                            }
                            return dc.s.w0(arrayList2);
                        }
                    }
                }
            }
        }
        return new int[0];
    }

    public static int g() {
        String strI = i(am.f13885be);
        if (strI == null) {
            return 100;
        }
        return androidx.lifecycle.s.t(100, strI);
    }

    public static long h(p2 p2Var, String str) {
        p2Var.getClass();
        String strI = i(str);
        if (strI == null) {
            return 0L;
        }
        try {
            return Long.parseLong(strI);
        } catch (NumberFormatException unused) {
            return 0L;
        }
    }

    public static String i(String str) {
        ag.x<SparseArray<String>> xVar = lg.a.f27900a;
        String strG = cg.k.g(nl.f29247a.p(str));
        if (strG == null) {
            return null;
        }
        return strG;
    }

    public static /* synthetic */ String j(p2 p2Var, String str) {
        p2Var.getClass();
        return i(str);
    }

    public static void k(boolean z10) {
        vh.j1.f35898a = kg.g3.Z3.l(z10);
        e2 e2Var = e2.f761a;
        boolean zL = kg.g3.f26745s0.l(z10);
        e2Var.getClass();
        e2.f762b = zL;
        cc.n nVar = ag.g0.f588c;
        ag.g0.f586a = ((long) ((int) kg.g3.f26650a4.t(z10))) * 60000;
        ag.g0.f587b = ((long) ((int) kg.g3.f26655b4.t(z10))) * 60000;
        u.f1033a = kg.g3.f26682h1.y(z10);
        vh.c0.f35792a = kg.g3.f26740r1.l(z10);
        vh.c0.f35793b = kg.g3.K.l(z10);
        String strE = ag.h0.E(kg.g3.f26708l4.y(true));
        if (strE != null) {
            bg.f.f4685g = new m2(strE, 0);
        }
        vh.c0.f35794c = kg.g3.f26649a3.l(z10);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void l() {
        String strE = ag.h0.E(kg.g3.f26702k4.y(true));
        if (strE == null) {
            return;
        }
        try {
            bg.f fVar = bg.f.f4679a;
            cc.o oVarK = bg.f.k(strE);
            Proxy.Type type = (Proxy.Type) oVarK.f5598a;
            InetSocketAddress inetSocketAddress = (InetSocketAddress) oVarK.f5599b;
            cc.j<String, String> jVar = (cc.j) oVarK.f5600c;
            Proxy proxy = new Proxy(type, inetSocketAddress);
            bg.f.f4687i = proxy;
            hg.b.f24015d = proxy;
            hg.b.f24016e = jVar;
            bg.f.f4686h.add(new n2(0, proxy, jVar));
            ProxySelector.setDefault(new b(proxy));
            if (type != Proxy.Type.SOCKS || jVar == null) {
                return;
            }
            Authenticator.setDefault(new c(jVar));
        } catch (Exception e10) {
            e10.printStackTrace();
        }
    }

    public static void m(boolean z10) {
        cc.n nVar = ag.g0.f588c;
        long jR = ag.h0.r(7);
        long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
        if (!z10) {
            jR = 0;
        }
        cg.k.l(am.aU, Long.valueOf(jCurrentTimeMillis + jR).toString());
    }

    /* JADX WARN: Code duplicated, block: B:5:0x000e  */
    public static void n(ng.e eVar, Integer num) {
        if (num != null) {
            if (num.intValue() == kg.g3.f26698k0.p()) {
                num = null;
            }
        } else {
            num = null;
        }
        m1 m1VarQ = eVar.q();
        m1VarQ.getClass();
        m1VarQ.f908q = num;
        cc.r rVar = cc.r.f5602a;
        e2.f761a.getClass();
        v1 v1Var = e2.f769i;
        v1Var.getClass();
        cc.n nVar = ag.g0.f588c;
        v1Var.f1057f.a();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v1, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r3v12, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r3v2, types: [java.lang.Object] */
    @Override // ah.p
    public final void a() {
        ?? arrayList;
        int i10 = 0;
        try {
            k(false);
            l();
        } catch (Exception e10) {
            og.b0.b(e10);
        }
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        a aVar = new a();
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(aVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar, jLongValue);
        }
        int i11 = jg.a.f25653b | 8;
        if (i11 != jg.a.f25653b) {
            jg.a.f25653b = i11;
            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
            d1.b(new bg.d(2));
        }
        androidx.lifecycle.x<List<String>> xVar = studio.scillarium.ottnavigator.a.f33451d;
        String strE = ag.h0.E(i(am.bo));
        if (strE != null) {
            List listX = xc.n.X(strE, new String[]{","}, 0, 6);
            arrayList = new ArrayList();
            Iterator it = listX.iterator();
            while (it.hasNext()) {
                String strE2 = ag.h0.E((String) it.next());
                if (strE2 != null) {
                    arrayList.add(strE2);
                }
            }
        } else {
            arrayList = dc.u.f21755a;
        }
        xVar.j(arrayList);
        vh.h1.f35887a.getClass();
        if (vh.h1.f35888b >= 0) {
            a4 a4Var = new a4();
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            int[] iArrG = studio.scillarium.ottnavigator.b.a.a().g();
            cc.n nVar2 = ag.g0.f588c;
            Integer num2 = 7;
            double d10 = 1000L;
            Integer num3 = 15;
            ag.g0.c(ag.h0.m((long) (num2.doubleValue() * d10), (long) (num3.doubleValue() * d10)), new z3(i10, a4Var, iArrG));
        }
    }

    @Override // ah.p
    public final void c() {
    }
}
