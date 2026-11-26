package ef;

import ag.h0;
import android.util.Log;
import cc.h;
import cc.r;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import dc.l;
import dc.s;
import dc.u;
import java.io.File;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import sc.d;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final File f22582a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final File f22583b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final File f22584c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final File f22585d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile c f22586e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Object f22587f;

    /* JADX INFO: renamed from: ef.a$a, reason: collision with other inner class name */
    public static final class C0221a {
        public static List a(List list, Collection collection) {
            if (list.isEmpty()) {
                return s.r0(collection, b.f22588a);
            }
            if (collection.isEmpty()) {
                return list;
            }
            ec.b bVarL = h0.l();
            bVarL.addAll(list);
            Iterator it = collection.iterator();
            while (it.hasNext()) {
                b(bVarL, (ef.b) it.next());
            }
            if (bVarL.v() > 15) {
                sc.c cVar = new sc.c(d.f32657a);
                int i10 = 0;
                while (bVarL.v() > 14) {
                    i10 += ((ef.b) bVarL.w(cVar.nextInt(bVarL.v()))).f22594c;
                }
                b(bVarL, new ef.b("unknown", "max_size_exceeded", i10));
            }
            return h0.j(bVarL);
        }

        public static void b(ec.b bVar, ef.b bVar2) {
            int i10;
            int iV = bVar.v();
            l.L(bVar.v(), iV);
            int i11 = iV - 1;
            int i12 = 0;
            while (true) {
                if (i12 > i11) {
                    i10 = -(i12 + 1);
                    break;
                }
                i10 = (i12 + i11) >>> 1;
                ef.b bVar3 = (ef.b) bVar.get(i10);
                String str = bVar2.f22592a;
                String str2 = bVar2.f22593b;
                int iCompareTo = bVar3.f22592a.compareTo(str);
                if (iCompareTo == 0 && (iCompareTo = bVar3.f22593b.compareTo(str2)) == 0) {
                    iCompareTo = 0;
                }
                if (iCompareTo >= 0) {
                    if (iCompareTo <= 0) {
                        break;
                    } else {
                        i11 = i10 - 1;
                    }
                } else {
                    i12 = i10 + 1;
                }
            }
            if (i10 < 0) {
                bVar.add((-i10) - 1, bVar2);
            } else {
                ef.b bVar4 = (ef.b) bVar.get(i10);
                bVar.set(i10, new ef.b(bVar4.f22592a, bVar4.f22593b, bVar4.f22594c + bVar2.f22594c));
            }
        }
    }

    public static final class b implements Comparator<ef.b> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f22588a = new b();

        @Override // java.util.Comparator
        public final int compare(ef.b bVar, ef.b bVar2) {
            ef.b bVar3 = bVar;
            ef.b bVar4 = bVar2;
            String str = bVar4.f22592a;
            String str2 = bVar4.f22593b;
            int iCompareTo = bVar3.f22592a.compareTo(str);
            if (iCompareTo != 0) {
                return iCompareTo;
            }
            int iCompareTo2 = bVar3.f22593b.compareTo(str2);
            if (iCompareTo2 != 0) {
                return iCompareTo2;
            }
            return 0;
        }
    }

    public static abstract class c {

        /* JADX INFO: renamed from: ef.a$c$a, reason: collision with other inner class name */
        public static final class C0222a extends c {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final List<ef.b> f22589a;

            public C0222a(List<ef.b> list) {
                this.f22589a = list;
            }
        }

        public static final class b extends c {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final b f22590a = new b();
        }

        /* JADX INFO: renamed from: ef.a$c$c, reason: collision with other inner class name */
        public static final class C0223c extends c {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final WeakReference<List<ef.b>> f22591a;

            public C0223c(List<ef.b> list) {
                this.f22591a = new WeakReference<>(list);
            }
        }
    }

    public a(File file) {
        this.f22582a = file;
        File parentFile = file.getParentFile();
        if (parentFile == null) {
            throw new IllegalStateException(("File " + file + " not in directory").toString());
        }
        this.f22583b = parentFile;
        this.f22584c = nc.d.B(parentFile, file.getName() + ".tmp");
        this.f22585d = nc.d.B(parentFile, file.getName() + ".taken");
        this.f22586e = c.b.f22590a;
        this.f22587f = new Object();
    }

    public final void a(Collection<ef.b> collection) {
        List<ef.b> listB;
        if (collection.isEmpty()) {
            return;
        }
        synchronized (this.f22587f) {
            c cVar = this.f22586e;
            if ((cVar instanceof c.C0223c) && collection == ((c.C0223c) cVar).f22591a.get()) {
                this.f22583b.mkdirs();
                this.f22585d.renameTo(this.f22582a);
                this.f22586e = new c.C0222a((List) collection);
                return;
            }
            c cVar2 = this.f22586e;
            if (cVar2 instanceof c.b) {
                listB = b();
            } else if (cVar2 instanceof c.C0222a) {
                listB = ((c.C0222a) cVar2).f22589a;
            } else {
                if (!(cVar2 instanceof c.C0223c)) {
                    throw new h();
                }
                listB = u.f21755a;
            }
            List<ef.b> listA = C0221a.a(listB, collection);
            c(listA);
            this.f22586e = new c.C0222a(listA);
            r rVar = r.f5602a;
        }
    }

    public final List<ef.b> b() {
        File file = this.f22582a;
        boolean zExists = file.exists();
        u uVar = u.f21755a;
        if (zExists) {
            try {
                JSONArray jSONArray = new JSONArray(nc.d.A(file));
                ec.b bVarL = h0.l();
                int length = jSONArray.length();
                for (int i10 = 0; i10 < length; i10++) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i10);
                    bVarL.add(new ef.b(jSONObject.getString(fv.j), jSONObject.getString("reason"), jSONObject.getInt("count")));
                }
                return h0.j(bVarL);
            } catch (IOException e10) {
                Log.e("Tracer", "Couldn't read " + file, e10);
                return uVar;
            } catch (JSONException e11) {
                Log.e("Tracer", "Couldn't read " + file, e11);
                try {
                    gf.a.a(file);
                } catch (IOException unused) {
                    Log.e("Tracer", "Couldn't delete " + file);
                }
            }
        }
        return uVar;
    }

    public final void c(List<ef.b> list) throws JSONException {
        File file = this.f22584c;
        File file2 = this.f22582a;
        JSONArray jSONArray = new JSONArray();
        for (ef.b bVar : list) {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(fv.j, bVar.f22592a);
            jSONObject.put("reason", bVar.f22593b);
            jSONObject.put("count", bVar.f22594c);
            jSONArray.put(jSONObject);
        }
        String string = jSONArray.toString();
        try {
            gf.a.b(this.f22583b);
            nc.d.D(file, string);
            gf.a.c(file, file2);
        } catch (IOException e10) {
            Log.e("Tracer", "Couldn't write " + file2, e10);
            try {
                gf.a.a(file2);
            } catch (IOException unused) {
                Log.e("Tracer", "Couldn't delete " + file2);
            }
        }
    }

    public final Collection<ef.b> d() {
        List<ef.b> listB;
        c cVar = this.f22586e;
        if ((!(cVar instanceof c.C0222a) || !((c.C0222a) cVar).f22589a.isEmpty()) && !(cVar instanceof c.C0223c)) {
            synchronized (this.f22587f) {
                try {
                    c cVar2 = this.f22586e;
                    if (cVar2 instanceof c.b) {
                        listB = b();
                    } else {
                        if (!(cVar2 instanceof c.C0222a)) {
                            if (!(cVar2 instanceof c.C0223c)) {
                                throw new h();
                            }
                            return u.f21755a;
                        }
                        listB = ((c.C0222a) cVar2).f22589a;
                    }
                    if (listB.isEmpty()) {
                        this.f22586e = new c.C0222a(u.f21755a);
                    } else {
                        this.f22582a.renameTo(this.f22585d);
                        this.f22586e = new c.C0223c(listB);
                    }
                    return listB;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return u.f21755a;
    }
}
