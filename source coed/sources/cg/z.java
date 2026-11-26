package cg;

import android.content.Context;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class z {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final ag.z<String, z> f5923m = new ag.z<>(3);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final cc.n f5924n = new cc.n(new y(0));

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final HashMap<String, String> f5925o = new HashMap<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f5926a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f5927b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final pc.a<String> f5928c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f5929d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f5930e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f5931f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final pc.a<Map<String, String>> f5932g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f5933h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f5934i;
    public final boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final pc.a<String> f5935k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f5936l;

    public static final class a {
        /* JADX WARN: Multi-variable type inference failed */
        public static List a(pc.l lVar) {
            if (lVar == null) {
                List<ag.z<String, z>.a> listE = z.f5923m.e();
                ArrayList arrayList = new ArrayList(dc.m.O(listE));
                Iterator<T> it = listE.iterator();
                while (it.hasNext()) {
                    arrayList.add((z) ((ag.z.a) it.next()).f631b);
                }
                return dc.s.x0(arrayList);
            }
            List<ag.z<String, z>.a> listE2 = z.f5923m.e();
            ArrayList arrayList2 = new ArrayList(dc.m.O(listE2));
            Iterator<T> it2 = listE2.iterator();
            while (it2.hasNext()) {
                arrayList2.add((z) ((ag.z.a) it2.next()).f631b);
            }
            List listX0 = dc.s.x0(arrayList2);
            ArrayList arrayList3 = new ArrayList();
            for (Object obj : listX0) {
                if (((Boolean) lVar.invoke(obj)).booleanValue()) {
                    arrayList3.add(obj);
                }
            }
            return arrayList3;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static void b(z... zVarArr) {
            List<ag.z<String, z>.a> listE = z.f5923m.e();
            ArrayList arrayList = new ArrayList(dc.m.O(listE));
            Iterator<T> it = listE.iterator();
            while (it.hasNext()) {
                arrayList.add((String) ((ag.z.a) it.next()).f630a);
            }
            Set setA0 = dc.s.A0(arrayList);
            ArrayList arrayList2 = new ArrayList(zVarArr.length);
            for (z zVar : zVarArr) {
                arrayList2.add(zVar.f5926a);
            }
            if (!setA0.containsAll(dc.s.A0(arrayList2))) {
                throw new IllegalArgumentException();
            }
        }
    }

    public z() {
        throw null;
    }

    public z(String str, boolean z10, pc.a aVar, boolean z11, pc.a aVar2, boolean z12, pc.a aVar3, int i10) {
        boolean z13 = (i10 & 2) != 0 ? true : z10;
        pc.a aVar4 = (i10 & 4) != 0 ? null : aVar;
        boolean z14 = (i10 & 8) == 0;
        boolean z15 = (i10 & 16) != 0 ? false : z11;
        boolean z16 = (i10 & 32) == 0;
        pc.a aVar5 = (i10 & 64) != 0 ? null : aVar2;
        boolean z17 = aVar5 != null;
        boolean z18 = (i10 & 256) == 0;
        pc.a aVar6 = (i10 & 1024) == 0 ? aVar3 : null;
        boolean z19 = (i10 & 2048) == 0;
        this.f5926a = str;
        this.f5927b = z13;
        this.f5928c = aVar4;
        this.f5929d = z14;
        this.f5930e = z15;
        this.f5931f = z16;
        this.f5932g = aVar5;
        this.f5933h = z17;
        this.f5934i = z18;
        this.j = z12;
        this.f5935k = aVar6;
        this.f5936l = z19;
        f5923m.i(str, this);
    }

    public final boolean a() {
        return dc.s.U((Iterable) f5924n.getValue(), c());
    }

    public final String b() {
        String str = f5925o.get(this.f5926a);
        if (str != null) {
            return str;
        }
        pc.a<String> aVar = this.f5928c;
        if (aVar != null) {
            return (String) aVar.invoke();
        }
        return null;
    }

    public final String c() {
        String strD = k.d(this, null);
        return strD == null ? b() : strD;
    }

    public final int d() {
        Integer numN;
        String strC = c();
        if (strC == null || (numN = xc.k.n(10, strC)) == null) {
            return 0;
        }
        return numN.intValue();
    }

    public final void e(Object obj) {
        String string;
        Context context = k.f5863a;
        if (obj == null) {
            string = null;
        } else if (obj instanceof Boolean) {
            string = ((Boolean) obj).booleanValue() ? (String) dc.s.b0((List) f5924n.getValue()) : "0";
        } else {
            string = obj.toString();
        }
        k.k(this, string, null);
    }
}
