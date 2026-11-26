package jh;

import ag.h0;
import android.util.JsonToken;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f25926a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f25927b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap<String, j> f25928c;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f25929a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f25930b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Object f25931c;
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f25932a = "";
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f25933a = "";
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f25934a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f25935b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f25936c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f25937d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f25938e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f25939f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public String f25940g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f25941h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public String f25942i;
        public String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f25943k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public boolean f25944l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public Object f25945m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public Object f25946n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public Object f25947o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public Integer f25948p;
    }

    public static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f25949a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f25950b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Object f25951c;
    }

    public static final /* synthetic */ class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f25952a;

        static {
            int[] iArr = new int[JsonToken.values().length];
            try {
                iArr[JsonToken.BEGIN_ARRAY.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[JsonToken.BEGIN_OBJECT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            f25952a = iArr;
        }
    }

    public g() {
        ng.j jVar = ng.j.f29081f;
        j jVar2 = new j(null, jVar);
        this.f25926a = jVar2;
        j jVar3 = new j(null, jVar);
        this.f25927b = jVar3;
        this.f25928c = new HashMap<>();
        jVar2.k(b0.d());
        jVar2.b("_bt", "root_vod");
        jVar2.f25971g = 559;
        jVar3.k(b0.c());
        jVar3.b("_bt", "root_series");
        jVar3.f25971g = 817;
    }

    public static void a(j jVar, d dVar) {
        List<String> listV;
        List<String> listV2;
        List<String> listV3;
        Double dL;
        String strJ0;
        Integer numN;
        Integer numN2;
        Integer numN3;
        jVar.f25967c.f22882p = h0.E(dVar.f25936c);
        fg.c cVar = jVar.f25967c;
        Object obj = dVar.f25945m;
        List<String> listV4 = null;
        if (obj != null) {
            ArrayList arrayList = new ArrayList();
            Iterator it = ((Iterable) obj).iterator();
            while (it.hasNext()) {
                String strE = h0.E(((c) it.next()).f25933a);
                if (strE != null) {
                    arrayList.add(strE);
                }
            }
            listV = dc.s.V(arrayList);
        } else {
            listV = null;
        }
        cVar.f22870c = listV;
        jVar.f25967c.f22869b = h0.E(dVar.f25935b);
        fg.c cVar2 = jVar.f25967c;
        String strE2 = h0.E(dVar.f25941h);
        int iIntValue = 0;
        if (strE2 != null) {
            List listW = xc.n.W(strE2, new char[]{','}, 6);
            ArrayList arrayList2 = new ArrayList();
            Iterator it2 = listW.iterator();
            while (it2.hasNext()) {
                String strE3 = h0.E((String) it2.next());
                if (strE3 != null) {
                    arrayList2.add(strE3);
                }
            }
            listV2 = dc.s.V(arrayList2);
        } else {
            listV2 = null;
        }
        cVar2.f22871d = listV2;
        fg.c cVar3 = jVar.f25967c;
        String strE4 = h0.E(dVar.f25940g);
        if (strE4 != null) {
            List listW2 = xc.n.W(strE4, new char[]{','}, 6);
            ArrayList arrayList3 = new ArrayList();
            Iterator it3 = listW2.iterator();
            while (it3.hasNext()) {
                String strE5 = h0.E((String) it3.next());
                if (strE5 != null) {
                    arrayList3.add(strE5);
                }
            }
            listV3 = dc.s.V(arrayList3);
        } else {
            listV3 = null;
        }
        cVar3.f22872e = listV3;
        fg.c cVar4 = jVar.f25967c;
        String strE6 = h0.E(dVar.j);
        if (strE6 != null) {
            List listW3 = xc.n.W(strE6, new char[]{','}, 6);
            ArrayList arrayList4 = new ArrayList();
            Iterator it4 = listW3.iterator();
            while (it4.hasNext()) {
                String strE7 = h0.E((String) it4.next());
                if (strE7 != null) {
                    arrayList4.add(strE7);
                }
            }
            listV4 = dc.s.V(arrayList4);
        }
        cVar4.f22880n = listV4;
        fg.c cVar5 = jVar.f25967c;
        String strE8 = h0.E(dVar.f25938e);
        cVar5.f22873f = (strE8 == null || (numN3 = xc.k.n(10, strE8)) == null) ? 0 : numN3.intValue();
        fg.c cVar6 = jVar.f25967c;
        Integer num = dVar.f25948p;
        cVar6.f22884r = num != null ? num.intValue() : 0;
        fg.c cVar7 = jVar.f25967c;
        String strE9 = h0.E(dVar.f25937d);
        cVar7.f22875h = ((long) ((strE9 == null || (numN2 = xc.k.n(10, strE9)) == null) ? 0 : numN2.intValue())) * 60000;
        fg.c cVar8 = jVar.f25967c;
        String strE10 = h0.E(dVar.f25939f);
        if (strE10 != null && (strJ0 = xc.n.j0('+', strE10, strE10)) != null && (numN = xc.k.n(10, strJ0)) != null) {
            iIntValue = numN.intValue();
        }
        cVar8.f22881o = iIntValue;
        fg.c cVar9 = jVar.f25967c;
        String strE11 = h0.E(dVar.f25942i);
        cVar9.f22883q = (strE11 == null || (dL = xc.k.l(strE11)) == null) ? 0.0d : dL.doubleValue();
    }

    /* JADX WARN: Code duplicated, block: B:17:0x003f  */
    public static void b(j jVar) {
        ag.y<j> yVar = jVar.f25968d;
        ag.y<j> yVar2 = yVar.f624b > 0 ? yVar : null;
        if (yVar2 != null) {
            List<j> listX0 = dc.s.x0(yVar2);
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            yVar.clear();
            for (j jVar2 : listX0) {
                List<String> listG = jVar2.f25967c.g();
                if (listG == null) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    listG = Collections.singletonList(studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default));
                } else {
                    if (listG.isEmpty()) {
                        listG = null;
                    }
                    if (listG == null) {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        listG = Collections.singletonList(studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default));
                    }
                }
                int i10 = 0;
                for (Object obj : dc.s.x0(listG)) {
                    int i11 = i10 + 1;
                    if (i10 < 0) {
                        dc.l.N();
                        throw null;
                    }
                    String str = (String) obj;
                    String lowerCase = str.length() == 0 ? str : str.toLowerCase(Locale.getDefault());
                    Object obj2 = linkedHashMap.get(lowerCase);
                    Object obj3 = obj2;
                    if (obj2 == null) {
                        j jVar3 = new j(jVar, ng.j.f29081f);
                        yVar.add(jVar3);
                        jVar3.k(str);
                        linkedHashMap.put(lowerCase, jVar3);
                        obj3 = jVar3;
                    }
                    j jVar4 = (j) obj3;
                    if (i10 == 0) {
                        jVar2.f25965a = jVar4;
                        jVar4.f25968d.add(jVar2);
                    } else {
                        b0.a(jVar4, jVar2);
                    }
                    i10 = i11;
                }
            }
        }
    }
}
