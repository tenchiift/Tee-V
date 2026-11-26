package og;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Looper;
import android.util.Base64;
import android.util.JsonReader;
import android.util.JsonWriter;
import android.util.SparseArray;
import com.applovin.sdk.AppLovinEventTypes;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import defpackage.nl;
import java.io.File;
import java.io.IOException;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import vh.f1;

/* JADX INFO: loaded from: classes4.dex */
public final class a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a0 f29882a = new a0();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile Object f29883b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static List<a> f29884c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final cc.n f29885d;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f29886a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f29887b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f29888c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f29889d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f29890e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f29891f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public String f29892g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f29893h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public String f29894i;
        public transient m j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f29895k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public transient v f29896l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final ag.z<String, String> f29897m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public boolean f29898n;

        public a() {
            cc.n nVar = ag.g0.f588c;
            this.f29887b = System.currentTimeMillis() + ag.g0.f586a;
            this.f29888c = "";
            this.f29889d = aw.f3do;
            this.f29897m = new ag.z<>(3);
        }

        public a(String str, String str2, v vVar) {
            this();
            cc.n nVar = ag.g0.f588c;
            this.f29886a = Math.abs(((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))) - 1562871850);
            this.f29888c = str;
            this.f29889d = str2;
            this.f29890e = null;
            this.f29891f = null;
            this.f29892g = null;
            this.f29893h = null;
            this.f29894i = null;
            if (vVar != null) {
                this.f29896l = vVar;
            }
        }

        /* JADX WARN: Type inference failed for: r0v5, types: [java.lang.Object, java.util.List] */
        public final boolean a() {
            if (!kotlin.jvm.internal.l.a(this.f29897m.d("noed"), "1")) {
                return true;
            }
            a0 a0Var = a0.f29882a;
            return !a0.f29883b.contains(this);
        }

        public final boolean b() {
            return kotlin.jvm.internal.l.a(this.f29888c, "_file");
        }

        public final boolean c() {
            if (kotlin.jvm.internal.l.a(this.f29897m.d("womlv"), "1")) {
                return true;
            }
            v vVar = this.f29896l;
            if (vVar == null) {
                vVar = null;
            }
            return vVar.a();
        }

        public final String d(String str) {
            return this.f29897m.d("pp:".concat(str));
        }

        public final void e(String str, String str2) {
            String strConcat = "pp:".concat(str);
            ag.z<String, String> zVar = this.f29897m;
            if (str2 == null) {
                zVar.i(strConcat, null);
            } else {
                zVar.i(strConcat, str2);
            }
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return a.class.equals(obj != null ? obj.getClass() : null) && this.f29886a == ((a) obj).f29886a;
        }

        public final int hashCode() {
            return this.f29886a;
        }

        public final String toString() {
            return this.f29889d + " {" + this.f29888c + com.huawei.openalliance.ad.constant.w.aG + this.f29886a + "}";
        }
    }

    static {
        dc.u uVar = dc.u.f21755a;
        f29883b = uVar;
        f29884c = uVar;
        f29885d = new cc.n(new ah.m0(17));
    }

    public static m a(ng.e eVar) {
        a aVarD;
        m mVar;
        if (eVar == null || (aVarD = d(eVar.f29054m, true)) == null || (mVar = aVarD.j) == null) {
            return null;
        }
        return mVar;
    }

    public static m b(jh.j jVar) {
        a aVarD;
        m mVar;
        if (jVar == null || (aVarD = d(jVar.f25969e, true)) == null || (mVar = aVarD.j) == null) {
            return null;
        }
        return mVar;
    }

    public static ArrayList c(String str) throws IOException {
        ArrayList arrayList = new ArrayList();
        cc.n nVar = ag.k.f605a;
        JsonReader jsonReaderF = ag.k.f(str);
        try {
            arrayList.addAll(ag.k.a(jsonReaderF, new eg.a(jsonReaderF, 6)));
            jsonReaderF.close();
            return arrayList;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(jsonReaderF, th2);
                throw th3;
            }
        }
    }

    public static a d(int i10, boolean z10) {
        Object obj = null;
        if (z10) {
            for (Object obj2 : f29884c) {
                if (i10 == ((a) obj2).f29886a) {
                    obj = obj2;
                    break;
                }
            }
            return (a) obj;
        }
        for (Object obj3 : (Iterable) f29883b) {
            if (i10 == ((a) obj3).f29886a) {
                obj = obj3;
                break;
            }
        }
        return (a) obj;
    }

    public static boolean e() {
        return !f29884c.isEmpty();
    }

    public static boolean f() {
        List<a> list = f29884c;
        if ((list instanceof Collection) && list.isEmpty()) {
            return false;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            m mVar = ((a) it.next()).j;
            if (mVar == null) {
                mVar = null;
            }
            if (mVar.s()) {
                return true;
            }
        }
        return false;
    }

    public static boolean g() {
        if (f29884c.size() <= 1) {
            List<a> list = f29884c;
            if ((list instanceof Collection) && list.isEmpty()) {
                return false;
            }
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                m mVar = ((a) it.next()).j;
                if (mVar == null) {
                    mVar = null;
                }
                if (mVar.w() > 1) {
                }
            }
            return false;
        }
        return true;
    }

    public static boolean h() {
        return f29884c.size() > 1;
    }

    public static void j(a aVar) {
        v vVar = aVar.f29896l;
        if (vVar == null) {
            vVar = null;
        }
        vVar.f30102l.getClass();
        v.a aVar2 = v.f30088p;
        for (Map.Entry entry : dc.w.f21757a) {
            String str = (String) entry.getKey();
            String str2 = (String) entry.getValue();
            ag.z<String, String> zVar = aVar.f29897m;
            if (zVar.f627a == 0 || zVar.d(str) == null) {
                aVar.f29897m.i(str, str2);
            }
        }
    }

    public static void k(SharedPreferences sharedPreferences, String str) throws IOException {
        sharedPreferences.edit().putString((String) f1.E.getValue(), Base64.encodeToString(ag.w.m(ag.r.f615a, ag.w.m(ag.q.f614a, str.getBytes(xc.a.f36811b))), 11)).apply();
    }

    public static a l(ng.e eVar) {
        if (eVar != null) {
            return d(eVar.f29054m, true);
        }
        return null;
    }

    public static void m(a aVar) {
        boolean z10;
        String str;
        v vVarP;
        v vVarP2 = p(aVar.f29888c);
        if (vVarP2 == null) {
            return;
        }
        Iterable iterable = (Iterable) f29883b;
        if (!(iterable instanceof Collection) || !((Collection) iterable).isEmpty()) {
            Iterator it = iterable.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z10 = true;
                    break;
                } else if (((a) it.next()).f29886a == aVar.f29886a) {
                    z10 = false;
                    break;
                }
            }
        } else {
            z10 = true;
            break;
        }
        if (kotlin.jvm.internal.l.a(aVar.f29888c, "_playlist") && (str = aVar.f29890e) != null && xc.l.w(str, "portal::", false) && (vVarP = p("vportal")) != null) {
            aVar.f29888c = vVarP.f30092a;
            aVar.f29896l = vVarP;
            aVar.f29889d = xc.l.t(aVar.f29889d, vVarP2.b(), vVarP.b(), false);
        } else if ((vVarP2.f30095d & 64) == 64 && z10) {
            aVar.f29896l = vVarP2;
            j(aVar);
            m mVar = (m) vVarP2.f30096e.invoke(aVar);
            aVar.j = mVar;
            (mVar != null ? mVar : null).f30064a = aVar;
            if (mVar == null) {
                mVar = null;
            }
            mVar.E(null);
            cc.n nVar = ag.g0.f588c;
        }
    }

    public static v p(String str) {
        if (str == null) {
            return null;
        }
        ag.x<SparseArray<String>> xVar = lg.a.f27900a;
        String strQ = nl.f29247a.q(str);
        v vVar = (v) ((Map) f29885d.getValue()).get(strQ);
        return vVar == null ? v.f30088p.c().get(strQ) : vVar;
    }

    public static String q(List list) throws IOException {
        StringWriter stringWriter = new StringWriter();
        JsonWriter jsonWriter = new JsonWriter(stringWriter);
        try {
            jsonWriter.beginArray();
            Iterator it = list.iterator();
            while (it.hasNext()) {
                a aVar = (a) it.next();
                jsonWriter.beginObject();
                jsonWriter.name("id").value(Integer.valueOf(aVar.f29886a));
                jsonWriter.name("type").value(aVar.f29888c);
                jsonWriter.name("added").value(Integer.valueOf(((int) (aVar.f29887b / 1000)) - 1562871850));
                jsonWriter.name("name").value(aVar.f29889d);
                String str = aVar.f29890e;
                if (str != null) {
                    jsonWriter.name("url").value(str);
                }
                String str2 = aVar.f29891f;
                if (str2 != null) {
                    jsonWriter.name(AppLovinEventTypes.USER_LOGGED_IN).value(str2);
                }
                String str3 = aVar.f29892g;
                if (str3 != null) {
                    jsonWriter.name("pass").value(str3);
                }
                String str4 = aVar.f29893h;
                if (str4 != null) {
                    jsonWriter.name("token").value(str4);
                }
                String str5 = aVar.f29894i;
                if (str5 != null) {
                    jsonWriter.name("server").value(str5);
                }
                if (aVar.f29895k) {
                    jsonWriter.name("active").value(aVar.f29895k);
                }
                if (aVar.f29897m.f627a != 0) {
                    jsonWriter.name("attrs");
                    jsonWriter.beginObject();
                    aVar.f29897m.c(new a3.b(jsonWriter, 4));
                    jsonWriter.endObject();
                }
                jsonWriter.endObject();
            }
            jsonWriter.endArray();
            jsonWriter.close();
            return stringWriter.toString();
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(jsonWriter, th2);
                throw th3;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:4:0x000f  */
    public final void i(SharedPreferences sharedPreferences) {
        byte[] bArrV;
        v vVar;
        String string = sharedPreferences.getString((String) f1.E.getValue(), null);
        if (string == null) {
            string = null;
        } else if (!xc.n.Z(string, '[')) {
            byte[] bArrV2 = ag.w.v(ag.r.f615a, Base64.decode(string, 11));
            if (bArrV2 == null || (bArrV = ag.w.v(ag.q.f614a, bArrV2)) == null) {
                string = null;
            } else {
                string = new String(bArrV, xc.a.f36811b);
            }
        }
        synchronized (this) {
            try {
                if (string != null) {
                    ArrayList arrayListC = c(string);
                    ArrayList<a> arrayList = new ArrayList<>();
                    cc.n nVar = new cc.n(new ah.z(12));
                    int size = arrayListC.size();
                    int i10 = 0;
                    while (i10 < size) {
                        Object obj = arrayListC.get(i10);
                        i10++;
                        a aVar = (a) obj;
                        String str = aVar.f29888c;
                        if (str == null) {
                            vVar = null;
                        } else {
                            ag.x<SparseArray<String>> xVar = lg.a.f27900a;
                            String strQ = nl.f29247a.q(str);
                            vVar = (v) ((Map) f29885d.getValue()).get(strQ);
                            if (vVar == null) {
                                vVar = (v) ((Map) nVar.getValue()).get(strQ);
                            }
                        }
                        if (vVar != null) {
                            aVar.f29896l = vVar;
                            j(aVar);
                            m mVar = (m) vVar.f30096e.invoke(aVar);
                            aVar.j = mVar;
                            if (mVar == null) {
                                mVar = null;
                            }
                            mVar.f30064a = aVar;
                            arrayList.add(aVar);
                        }
                    }
                    r(arrayList, null);
                } else {
                    r(new ArrayList<>(), null);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final synchronized boolean n(a aVar, SharedPreferences sharedPreferences) {
        ArrayList<a> arrayList = new ArrayList<>();
        arrayList.addAll((Collection) f29883b);
        int i10 = 0;
        if (!arrayList.remove(aVar)) {
            return false;
        }
        int i11 = aVar.f29886a;
        Context context = cg.k.f5863a;
        String str = "fs/knch/" + i11;
        cg.k.f5864b.remove(str);
        if (kotlin.jvm.internal.l.a(Looper.getMainLooper(), Looper.myLooper())) {
            ag.g0.d(new cg.h(str, i10));
        } else {
            eg.d dVarA = cg.k.a();
            if (dVarA != null) {
                dVarA.j(str, null, null);
            }
        }
        mg.t.c cVar = new mg.t.c(aVar.f29886a);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), cVar.f28443a).delete();
        String str2 = "plml" + aVar.f29886a;
        new mg.t.d.a(str2);
        new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), str2).delete();
        r(arrayList, sharedPreferences);
        return true;
    }

    /* JADX WARN: Type inference failed for: r1v0, types: [java.lang.Object, java.util.List] */
    public final synchronized void o(a aVar, SharedPreferences sharedPreferences) {
        try {
            v vVarP = p(aVar.f29888c);
            if (vVarP == null) {
                return;
            }
            aVar.f29896l = vVarP;
            j(aVar);
            m mVar = (m) vVarP.f30096e.invoke(aVar);
            aVar.j = mVar;
            if (mVar == null) {
                mVar = null;
            }
            mVar.f30064a = aVar;
            ArrayList<a> arrayList = new ArrayList<>();
            for (a aVar2 : f29883b) {
                if (kotlin.jvm.internal.l.a(aVar2, aVar)) {
                    arrayList.add(aVar);
                } else {
                    arrayList.add(aVar2);
                }
            }
            if (!arrayList.contains(aVar)) {
                arrayList.add(aVar);
            }
            r(arrayList, sharedPreferences);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final synchronized void r(ArrayList<a> arrayList, SharedPreferences sharedPreferences) {
        try {
            final fh.b0 b0Var = new fh.b0(3);
            dc.p.S(arrayList, new Comparator() { // from class: og.x
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    return ((Number) b0Var.invoke(obj, obj2)).intValue();
                }
            });
            f29883b = arrayList;
            if (sharedPreferences != null) {
                k(sharedPreferences, q(arrayList));
            }
            ArrayList arrayList2 = new ArrayList();
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                a aVar = arrayList.get(i10);
                i10++;
                if (aVar.f29895k) {
                    arrayList2.add(aVar);
                }
            }
            f29884c = dc.s.x0(arrayList2);
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
