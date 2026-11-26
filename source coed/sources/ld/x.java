package ld;

import dc.b0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class x implements kd.p {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final b f27765g = new b();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map<String, kd.a> f27766a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Map<String, kd.r> f27767b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final v f27768c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f27769d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f27770e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f27771f;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f27772a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f27773b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f27774c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f27775d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f27776e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f27777f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final ArrayList f27778g = new ArrayList();

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final ArrayList f27779h = new ArrayList();
    }

    public static final class b {
    }

    public x(v vVar, String str, String str2, String str3, String str4, List list, List list2) {
        Map<String, kd.a> mapN;
        this.f27768c = vVar;
        this.f27769d = str;
        this.f27770e = str2;
        this.f27771f = str3;
        m mVar = vVar.f27737f;
        List<kd.r> list3 = list2;
        ArrayList arrayList = new ArrayList(dc.m.O(list3));
        for (kd.r rVar : list3) {
            arrayList.add(new cc.j(rVar.getName(), rVar));
        }
        Map<String, kd.r> mapN2 = b0.n(arrayList);
        this.f27767b = mapN2;
        new cc.n(new e.q(this, 2));
        f27765g.getClass();
        if (!list.isEmpty()) {
            List<ld.a.C0272a> list4 = list;
            Iterator it = list4.iterator();
            while (true) {
                int i10 = 0;
                if (!it.hasNext()) {
                    ArrayList arrayList2 = new ArrayList(dc.m.O(list4));
                    for (ld.a.C0272a c0272a : list4) {
                        x xVar = c0272a.f27671a;
                        if (xVar == null) {
                            throw new IllegalStateException("service must be set.");
                        }
                        String str5 = c0272a.f27672b;
                        if (str5 == null) {
                            throw new IllegalStateException("name must be set.");
                        }
                        ArrayList arrayList3 = c0272a.f27673c;
                        ArrayList arrayList4 = new ArrayList(dc.m.O(arrayList3));
                        int size = arrayList3.size();
                        int i11 = 0;
                        while (i11 < size) {
                            Object obj = arrayList3.get(i11);
                            i11++;
                            f.a aVar = (f.a) obj;
                            String str6 = aVar.f27688a;
                            if (str6 == null) {
                                throw new IllegalStateException("name must be set.");
                            }
                            kd.r rVar2 = aVar.f27691d;
                            if (rVar2 == null) {
                                throw new IllegalStateException("related state variable must be set.");
                            }
                            arrayList4.add(new f(str6, aVar.f27689b, rVar2));
                        }
                        ArrayList arrayList5 = new ArrayList(dc.m.O(arrayList4));
                        int size2 = arrayList4.size();
                        int i12 = 0;
                        while (i12 < size2) {
                            Object obj2 = arrayList4.get(i12);
                            i12++;
                            kd.b bVar = (kd.b) obj2;
                            arrayList5.add(new cc.j(bVar.getName(), bVar));
                        }
                        arrayList2.add(new ld.a(xVar, str5, b0.n(arrayList5)));
                    }
                    ArrayList arrayList6 = new ArrayList(dc.m.O(arrayList2));
                    int size3 = arrayList2.size();
                    while (i10 < size3) {
                        Object obj3 = arrayList2.get(i10);
                        i10++;
                        ld.a aVar2 = (ld.a) obj3;
                        arrayList6.add(new cc.j(aVar2.f27669c, aVar2));
                    }
                    mapN = b0.n(arrayList6);
                    break;
                }
                ld.a.C0272a c0272a2 = (ld.a.C0272a) it.next();
                c0272a2.f27671a = this;
                ArrayList arrayList7 = c0272a2.f27673c;
                int size4 = arrayList7.size();
                while (i10 < size4) {
                    Object obj4 = arrayList7.get(i10);
                    i10++;
                    f.a aVar3 = (f.a) obj4;
                    String str7 = aVar3.f27690c;
                    if (str7 == null) {
                        throw new IllegalStateException("relatedStateVariable name is null");
                    }
                    kd.r rVar3 = mapN2.get(str7);
                    if (rVar3 == null) {
                        String string = xc.n.l0(str7).toString();
                        kd.r rVar4 = mapN2.get(string);
                        if (rVar4 == null) {
                            throw new IllegalStateException(a3.c.d(']', "There is no StateVariable [", str7));
                        }
                        aVar3.f27690c = string;
                        new y(str7);
                        rVar3 = rVar4;
                    }
                    aVar3.f27691d = rVar3;
                }
            }
        } else {
            mapN = dc.v.f21756a;
        }
        this.f27766a = mapN;
        int i13 = 1;
        new ld.b(this, i13);
        new c(this, i13);
    }

    @Override // kd.p
    public final kd.a a(String str) {
        return this.f27766a.get(str);
    }

    @Override // kd.p
    public final String b() {
        return this.f27770e;
    }

    @Override // kd.p
    public final v c() {
        return this.f27768c;
    }

    @Override // kd.p
    public final kd.r d(String str) {
        return this.f27767b.get(str);
    }

    public final boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof kd.p)) {
            return false;
        }
        kd.p pVar = (kd.p) obj;
        return kotlin.jvm.internal.l.a(this.f27768c, pVar.c()) && kotlin.jvm.internal.l.a(this.f27770e, pVar.b());
    }

    public final int hashCode() {
        return this.f27770e.hashCode() + this.f27768c.f27740i.hashCode();
    }
}
