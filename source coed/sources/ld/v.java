package ld;

import dc.b0;
import java.io.IOException;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public final class v implements kd.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public kd.q f27732a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f27733b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f27734c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f27735d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f27736e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final m f27737f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final kd.f f27738g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinkedHashSet f27739h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f27740i;
    public final String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f27741k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f27742l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final List<kd.m> f27743m;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f27744a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f27745b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f27746c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f27747d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f27748e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f27749f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public String f27750g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f27751h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final ArrayList f27752i = new ArrayList();
        public final ArrayList j = new ArrayList();

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public Object f27753k = dc.u.f21755a;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final LinkedHashMap f27754l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final m f27755m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public kd.q f27756n;

        public a(m mVar, kd.q qVar) {
            this.f27755m = mVar;
            this.f27756n = qVar;
            String location = this.f27756n.getLocation();
            if (location == null) {
                throw new IllegalArgumentException();
            }
            this.f27744a = location;
            this.f27754l = b0.h(new cc.j("", new LinkedHashMap()));
        }

        public static void b(a aVar, LinkedHashSet linkedHashSet) {
            String str = aVar.f27746c;
            if (str != null) {
                linkedHashSet.add(str);
            }
            Iterator it = ((Iterable) aVar.f27753k).iterator();
            while (it.hasNext()) {
                b((a) it.next(), linkedHashSet);
            }
        }

        /* JADX WARN: Type inference failed for: r15v0, types: [java.lang.Object, java.util.List] */
        public final v a(v vVar) {
            if (this.f27745b == null) {
                throw new IllegalStateException("description must be set.");
            }
            String str = this.f27747d;
            if (str == null) {
                throw new IllegalStateException("deviceType must be set.");
            }
            String str2 = this.f27748e;
            if (str2 == null) {
                throw new IllegalStateException("friendlyName must be set.");
            }
            if (this.f27749f == null) {
                throw new IllegalStateException("manufacturer must be set.");
            }
            if (this.f27750g == null) {
                throw new IllegalStateException("modelName must be set.");
            }
            String str3 = this.f27746c;
            if (str3 == null) {
                throw new IllegalStateException("UDN must be set.");
            }
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            b(this, linkedHashSet);
            if (vVar == null) {
                kd.q qVar = this.f27756n;
                String strG = qVar.g();
                if ((strG.length() != 0 || !(qVar instanceof nd.a)) && !linkedHashSet.contains(strG)) {
                    throw new IllegalStateException(("uuid and udn does not match! uuid=" + strG + " udn=" + linkedHashSet).toString());
                }
            }
            return new v(this.f27755m, vVar, linkedHashSet, this.f27756n, this.f27744a, str3, str, str2, this.f27751h, this.f27754l, this.f27752i, this.j, this.f27753k);
        }

        public final void c(kd.q qVar) {
            this.f27756n.a();
            String location = qVar.getLocation();
            if (location == null) {
                throw new IllegalArgumentException();
            }
            this.f27744a = location;
            this.f27756n = qVar;
            Iterator it = ((Iterable) this.f27753k).iterator();
            while (it.hasNext()) {
                ((a) it.next()).c(qVar);
            }
        }
    }

    public v(m mVar, kd.f fVar, LinkedHashSet linkedHashSet, kd.q qVar, String str, String str2, String str3, String str4, String str5, LinkedHashMap linkedHashMap, ArrayList arrayList, ArrayList arrayList2, List list) {
        this.f27737f = mVar;
        this.f27738g = fVar;
        this.f27739h = linkedHashSet;
        this.f27740i = str2;
        this.j = str3;
        this.f27741k = str4;
        this.f27742l = str5;
        this.f27743m = arrayList;
        this.f27732a = qVar;
        this.f27733b = str;
        ArrayList arrayList3 = new ArrayList(dc.m.O(arrayList2));
        int size = arrayList2.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList2.get(i10);
            i10++;
            x.a aVar = (x.a) obj;
            aVar.getClass();
            String str6 = aVar.f27772a;
            if (str6 == null) {
                throw new IllegalStateException("serviceType must be set.");
            }
            String str7 = aVar.f27773b;
            if (str7 == null) {
                throw new IllegalStateException("serviceId must be set.");
            }
            if (aVar.f27774c == null) {
                throw new IllegalStateException("SCPDURL must be set.");
            }
            String str8 = aVar.f27775d;
            if (str8 == null) {
                throw new IllegalStateException("controlURL must be set.");
            }
            String str9 = aVar.f27776e;
            if (str9 == null) {
                throw new IllegalStateException("eventSubURL must be set.");
            }
            arrayList3.add(new x(this, str6, str7, str8, str9, aVar.f27778g, aVar.f27779h));
        }
        this.f27734c = arrayList3;
        this.f27735d = this.f27738g != null;
        List list2 = list;
        ArrayList arrayList4 = new ArrayList(dc.m.O(list2));
        Iterator it = list2.iterator();
        while (it.hasNext()) {
            arrayList4.add(((a) it.next()).a(this));
        }
        this.f27736e = arrayList4;
    }

    @Override // kd.f
    public final boolean a() {
        this.f27732a.a();
        return false;
    }

    @Override // kd.f
    public final long b() {
        return this.f27732a.b();
    }

    @Override // kd.f
    public final int c() {
        return this.f27732a.c();
    }

    @Override // kd.f
    public final void d(kd.q qVar) {
        this.f27732a.a();
        if (!this.f27735d) {
            String strG = qVar.g();
            LinkedHashSet linkedHashSet = this.f27739h;
            if (!linkedHashSet.contains(strG)) {
                throw new IllegalArgumentException(("uuid and udn does not match! uuid=" + qVar.g() + " udn=" + linkedHashSet).toString());
            }
        }
        String location = qVar.getLocation();
        if (location == null) {
            throw new IllegalArgumentException();
        }
        this.f27733b = location;
        this.f27732a = qVar;
        ArrayList arrayList = this.f27736e;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            ((kd.f) obj).d(qVar);
        }
    }

    @Override // kd.f
    public final String e() {
        String str = this.f27742l;
        return str != null ? str : this.f27733b;
    }

    public final boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof kd.f)) {
            return false;
        }
        return kotlin.jvm.internal.l.a(this.f27740i, ((kd.f) obj).i());
    }

    @Override // kd.f
    public final String f() {
        try {
            return new URL(this.f27733b).getHost();
        } catch (MalformedURLException unused) {
            return "";
        }
    }

    @Override // kd.f
    public final List<kd.m> g() {
        return this.f27743m;
    }

    @Override // kd.f
    public final ArrayList h() {
        return this.f27736e;
    }

    public final int hashCode() {
        return this.f27740i.hashCode();
    }

    @Override // kd.f
    public final String i() {
        return this.f27740i;
    }

    @Override // kd.f
    public final String j() {
        return this.f27741k;
    }

    @Override // kd.f
    public final kd.q k() {
        return this.f27732a;
    }

    @Override // kd.f
    public final ArrayList l() {
        return this.f27734c;
    }

    public final void m(kd.h hVar) {
        androidx.appcompat.app.m mVar = m.f27698n;
        List<kd.m> list = this.f27743m;
        if (list.isEmpty()) {
            return;
        }
        List<kd.m> list2 = (List) ((pc.l) mVar.f1439a).invoke(list);
        ArrayList arrayList = new ArrayList();
        for (kd.m mVar2 : list2) {
            if (!(mVar2 instanceof w)) {
                mVar2 = null;
            }
            w wVar = (w) mVar2;
            if (wVar != null) {
                arrayList.add(wVar);
            }
        }
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            w wVar2 = (w) obj;
            try {
                String strE = e();
                int iC = this.f27732a.c();
                wVar2.getClass();
                int i11 = kd.g.f26444a;
                hVar.b(kd.g.a(iC, strE, wVar2.f27759c));
            } catch (IOException unused) {
            }
        }
    }

    public final String toString() {
        return this.f27741k;
    }
}
