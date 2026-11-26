package hh;

import ah.e2;
import ah.p2;
import android.util.SparseArray;
import com.huawei.openalliance.ad.ppskit.am;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ConcurrentSkipListSet;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f24100a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f24101b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final AtomicInteger f24102c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Long f24103d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final SparseArray<a> f24104e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public a f24105f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final CopyOnWriteArrayList<cc.o<ng.e, String, String>> f24106g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AtomicInteger f24107h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CopyOnWriteArrayList<String> f24108i;
    public final ag.z<String, String> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ConcurrentSkipListSet<String> f24109k;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final List<ng.e> f24110a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final HashMap f24111b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final HashMap f24112c;

        /* JADX WARN: Type inference failed for: r4v4, types: [java.lang.Object, java.util.Map] */
        public a(List<ng.e> list, boolean z10) {
            String lowerCase;
            this.f24110a = list;
            HashMap map = new HashMap(list.size());
            HashMap map2 = new HashMap();
            boolean z11 = kg.a.f26505m;
            for (ng.e eVar : list) {
                String lowerCase2 = eVar.f29045c;
                lowerCase2 = lowerCase2.length() != 0 ? lowerCase2.toLowerCase(Locale.getDefault()) : lowerCase2;
                Object arrayList = map.get(lowerCase2);
                if (arrayList == null) {
                    arrayList = new ArrayList();
                    map.put(lowerCase2, arrayList);
                }
                ((ArrayList) arrayList).add(eVar);
                String lowerCase3 = eVar.f29046d;
                if (lowerCase3 != null) {
                    lowerCase3 = lowerCase3.length() != 0 ? lowerCase3.toLowerCase(Locale.getDefault()) : lowerCase3;
                    Object arrayList2 = map.get(lowerCase3);
                    if (arrayList2 == null) {
                        arrayList2 = new ArrayList();
                        map.put(lowerCase3, arrayList2);
                    }
                    ((ArrayList) arrayList2).add(eVar);
                }
                String lowerCase4 = (String) eVar.q().u.get("epg");
                if (lowerCase4 != null) {
                    lowerCase4 = lowerCase4.length() != 0 ? lowerCase4.toLowerCase(Locale.getDefault()) : lowerCase4;
                    Object arrayList3 = map.get(lowerCase4);
                    if (arrayList3 == null) {
                        arrayList3 = new ArrayList();
                        map.put(lowerCase4, arrayList3);
                    }
                    ((ArrayList) arrayList3).add(eVar);
                }
                if (z10 && (lowerCase = eVar.f29050h) != null) {
                    if (!z11 && lowerCase.length() != 0) {
                        lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                    }
                    Object arrayList4 = map2.get(lowerCase);
                    if (arrayList4 == null) {
                        arrayList4 = new ArrayList();
                        map2.put(lowerCase, arrayList4);
                    }
                    ((ArrayList) arrayList4).add(eVar);
                }
            }
            this.f24111b = map;
            this.f24112c = map2;
        }
    }

    public o(boolean z10) {
        this.f24100a = z10;
        cc.n nVar = ag.g0.f588c;
        this.f24101b = System.currentTimeMillis() + ag.g0.f586a;
        this.f24102c = new AtomicInteger(10);
        int iT = (int) g3.K0.t(true);
        this.f24103d = iT == -1 ? null : Long.valueOf(ag.h0.r(Integer.valueOf(iT)));
        this.f24104e = new SparseArray<>();
        this.f24105f = new a(dc.u.f21755a, false);
        this.f24106g = new CopyOnWriteArrayList<>();
        this.f24107h = new AtomicInteger();
        this.f24108i = new CopyOnWriteArrayList<>();
        this.j = new ag.z<>(2);
        this.f24109k = new ConcurrentSkipListSet<>();
    }

    public static boolean a(og.a0.a aVar) {
        e2.f761a.getClass();
        e2.f764d.getClass();
        String strE = ag.h0.E(p2.i(am.bs));
        return (strE != null ? xc.n.W(strE, new char[]{','}, 6) : dc.u.f21755a).contains(String.valueOf(aVar.f29886a));
    }
}
