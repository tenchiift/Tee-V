package studio.scillarium.ottnavigator;

import ag.g0;
import ag.h0;
import androidx.lifecycle.x;
import cc.n;
import cg.w;
import dc.s;
import hh.o;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.jvm.internal.l;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static long f33448a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final HashMap<String, String> f33449b = new HashMap<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final x<o> f33450c = new x();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final x<List<String>> f33451d = new x();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final boolean f33452e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final boolean f33453f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final boolean f33454g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static WeakReference<ng.e> f33455h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static Integer f33456i;
    public static long j;

    /* JADX INFO: renamed from: studio.scillarium.ottnavigator.a$a, reason: collision with other inner class name */
    public static final class C0347a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final CopyOnWriteArrayList<C0348a> f33457a = new CopyOnWriteArrayList<>();

        /* JADX INFO: renamed from: studio.scillarium.ottnavigator.a$a$a, reason: collision with other inner class name */
        public static final class C0348a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final String f33458a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final long f33459b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final Object f33460c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public long f33461d;

            public C0348a(Object obj, String str, long j) {
                String[] strArr = k.f36809a;
                ah.a.f(20096151977984L, strArr);
                ah.a.f(20113331847168L, strArr);
                this.f33458a = str;
                this.f33459b = j;
                this.f33460c = obj;
                n nVar = g0.f588c;
                this.f33461d = System.currentTimeMillis() + g0.f586a + j;
            }

            public final boolean equals(Object obj) {
                if (this == obj) {
                    return true;
                }
                if (!(obj instanceof C0348a)) {
                    return false;
                }
                return l.a(this.f33458a, ((C0348a) obj).f33458a);
            }

            public final int hashCode() {
                return this.f33458a.hashCode();
            }
        }

        public static Object a(String str) {
            C0348a next;
            ah.a.f(27006754357248L, k.f36809a);
            Iterator<C0348a> it = f33457a.iterator();
            while (true) {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                C0348a c0348a = next;
                if (l.a(c0348a.f33458a, str)) {
                    long j = c0348a.f33461d;
                    n nVar = g0.f588c;
                    if (j >= System.currentTimeMillis() + g0.f586a) {
                        break;
                    }
                }
            }
            C0348a c0348a2 = next;
            if (c0348a2 == null) {
                return null;
            }
            n nVar2 = g0.f588c;
            c0348a2.f33461d = System.currentTimeMillis() + g0.f586a + c0348a2.f33459b;
            return c0348a2.f33460c;
        }

        public static void b(String str) {
            ah.a.f(27023934226432L, k.f36809a);
            ArrayList arrayList = new ArrayList();
            CopyOnWriteArrayList<C0348a> copyOnWriteArrayList = f33457a;
            for (C0348a c0348a : copyOnWriteArrayList) {
                if (l.a(c0348a.f33458a, str)) {
                    arrayList.add(c0348a);
                }
            }
            if (arrayList.isEmpty()) {
                arrayList = null;
            }
            if (arrayList != null) {
                copyOnWriteArrayList.removeAll(s.A0(arrayList));
            }
        }

        public static void c(Object obj, String str) {
            long jT = h0.t(5);
            String[] strArr = k.f36809a;
            ah.a.f(26968099651584L, strArr);
            ah.a.f(26985279520768L, strArr);
            b(str);
            f33457a.add(new C0348a(obj, str, jT));
        }
    }

    static {
        b bVar = b.f33462g;
        String strH = b.a.a().h();
        String[] strArr = k.f36809a;
        f33452e = strH.equals(ah.a.f(20499878903808L, strArr));
        b.a.a().getClass();
        f33453f = false;
        f33454g = b.a.a().h().equals(ah.a.f(20512763805696L, strArr));
    }

    public static boolean a(String str) {
        Map<String, String> map;
        String str2;
        String[] strArr = k.f36809a;
        ah.a.f(20151986552832L, strArr);
        cg.l lVar = cg.l.f5874k;
        lVar.getClass();
        String strH0 = null;
        w wVarB = cg.k.b(lVar, null);
        if (wVarB != null && (map = wVarB.f5919c) != null && (str2 = map.get(ah.a.f(20186346291200L, strArr))) != null) {
            strH0 = xc.n.h0(str2, '/');
        }
        return str.equalsIgnoreCase(strH0);
    }
}
