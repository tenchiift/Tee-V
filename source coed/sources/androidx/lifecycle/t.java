package androidx.lifecycle;

import android.annotation.SuppressLint;
import android.os.Looper;
import java.lang.ref.WeakReference;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class t extends k {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f2988b = true;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public p.a<q, a> f2989c = new p.a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public k.b f2990d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final WeakReference<r> f2991e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f2992f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f2993g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f2994h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList<k.b> f2995i;
    public final cd.s0 j;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public k.b f2996a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public p f2997b;

        public final void a(r rVar, k.a aVar) {
            k.b bVarK = aVar.k();
            k.b bVar = this.f2996a;
            if (bVarK.compareTo(bVar) < 0) {
                bVar = bVarK;
            }
            this.f2996a = bVar;
            this.f2997b.onStateChanged(rVar, aVar);
            this.f2996a = bVarK;
        }
    }

    public t(r rVar) {
        k.b bVar = k.b.f2957b;
        this.f2990d = bVar;
        this.f2995i = new ArrayList<>();
        this.f2991e = new WeakReference<>(rVar);
        this.j = cd.t0.a(bVar);
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // androidx.lifecycle.k
    public final void a(q qVar) {
        p c0Var;
        Object obj;
        r rVar;
        k.a aVar;
        e("addObserver");
        k.b bVar = this.f2990d;
        k.b bVar2 = k.b.f2956a;
        if (bVar != bVar2) {
            bVar2 = k.b.f2957b;
        }
        a aVar2 = new a();
        HashMap map = v.f3000a;
        boolean z10 = qVar instanceof p;
        boolean z11 = qVar instanceof d;
        if (z10 && z11) {
            c0Var = new e((d) qVar, (p) qVar);
        } else if (z11) {
            c0Var = new e((d) qVar, null);
        } else if (z10) {
            c0Var = (p) qVar;
        } else {
            Class<?> cls = qVar.getClass();
            if (v.b(cls) == 2) {
                List list = (List) v.f3001b.get(cls);
                if (list.size() == 1) {
                    c0Var = new o0(v.a((Constructor) list.get(0), qVar));
                } else {
                    int size = list.size();
                    g[] gVarArr = new g[size];
                    for (int i10 = 0; i10 < size; i10++) {
                        gVarArr[i10] = v.a((Constructor) list.get(i10), qVar);
                    }
                    c0Var = new c(gVarArr);
                }
            } else {
                c0Var = new c0(qVar);
            }
        }
        aVar2.f2997b = c0Var;
        aVar2.f2996a = bVar2;
        p.a<q, a> aVar3 = this.f2989c;
        p.b.c cVarA = aVar3.a(qVar);
        if (cVarA != null) {
            obj = cVarA.f30748b;
        } else {
            HashMap<K, p.b.c<K, V>> map2 = aVar3.f30742e;
            p.b.c<K, V> cVar = new p.b.c<>(qVar, aVar2);
            aVar3.f30746d++;
            p.b.c<K, V> cVar2 = aVar3.f30744b;
            if (cVar2 == 0) {
                aVar3.f30743a = cVar;
                aVar3.f30744b = cVar;
            } else {
                cVar2.f30749c = cVar;
                cVar.f30750d = cVar2;
                aVar3.f30744b = cVar;
            }
            map2.put((K) qVar, cVar);
            obj = null;
        }
        if (((a) obj) == null && (rVar = this.f2991e.get()) != null) {
            boolean z12 = this.f2992f != 0 || this.f2993g;
            k.b bVarD = d(qVar);
            this.f2992f++;
            while (aVar2.f2996a.compareTo(bVarD) < 0 && this.f2989c.f30742e.containsKey(qVar)) {
                k.b bVar3 = aVar2.f2996a;
                ArrayList<k.b> arrayList = this.f2995i;
                arrayList.add(bVar3);
                k.a.C0026a c0026a = k.a.Companion;
                k.b bVar4 = aVar2.f2996a;
                c0026a.getClass();
                int iOrdinal = bVar4.ordinal();
                if (iOrdinal == 1) {
                    aVar = k.a.ON_CREATE;
                } else if (iOrdinal != 2) {
                    aVar = iOrdinal != 3 ? null : k.a.ON_RESUME;
                } else {
                    aVar = k.a.ON_START;
                }
                if (aVar == null) {
                    throw new IllegalStateException("no event up from " + aVar2.f2996a);
                }
                aVar2.a(rVar, aVar);
                arrayList.remove(arrayList.size() - 1);
                bVarD = d(qVar);
            }
            if (!z12) {
                h();
            }
            this.f2992f--;
        }
    }

    @Override // androidx.lifecycle.k
    public final k.b b() {
        return this.f2990d;
    }

    @Override // androidx.lifecycle.k
    public final void c(q qVar) {
        e("removeObserver");
        this.f2989c.b(qVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final k.b d(q qVar) {
        a aVar;
        HashMap<K, p.b.c<K, V>> map = this.f2989c.f30742e;
        p.b.c cVar = map.containsKey(qVar) ? ((p.b.c) map.get(qVar)).f30750d : null;
        k.b bVar = (cVar == null || (aVar = (a) cVar.f30748b) == null) ? null : aVar.f2996a;
        ArrayList<k.b> arrayList = this.f2995i;
        k.b bVar2 = arrayList.isEmpty() ? null : (k.b) a9.b.b(1, arrayList);
        k.b bVar3 = this.f2990d;
        if (bVar == null || bVar.compareTo(bVar3) >= 0) {
            bVar = bVar3;
        }
        return (bVar2 == null || bVar2.compareTo(bVar) >= 0) ? bVar : bVar2;
    }

    @SuppressLint({"RestrictedApi"})
    public final void e(String str) {
        if (this.f2988b) {
            o.b.s().f29250a.getClass();
            if (Looper.getMainLooper().getThread() != Thread.currentThread()) {
                throw new IllegalStateException(a0.a.b("Method ", str, " must be called on the main thread").toString());
            }
        }
    }

    public final void f(k.a aVar) {
        e("handleLifecycleEvent");
        g(aVar.k());
    }

    public final void g(k.b bVar) {
        k.b bVar2 = this.f2990d;
        if (bVar2 == bVar) {
            return;
        }
        k.b bVar3 = k.b.f2957b;
        k.b bVar4 = k.b.f2956a;
        if (bVar2 == bVar3 && bVar == bVar4) {
            throw new IllegalStateException(("no event down from " + this.f2990d + " in component " + this.f2991e.get()).toString());
        }
        this.f2990d = bVar;
        if (this.f2993g || this.f2992f != 0) {
            this.f2994h = true;
            return;
        }
        this.f2993g = true;
        h();
        this.f2993g = false;
        if (this.f2990d == bVar4) {
            this.f2989c = new p.a();
        }
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    public final void h() {
        k.b bVar;
        k.b bVar2;
        k.a aVar;
        k.a aVar2;
        r rVar = this.f2991e.get();
        if (rVar == null) {
            throw new IllegalStateException("LifecycleOwner of this LifecycleRegistry is already garbage collected. It is too late to change lifecycle state.");
        }
        while (true) {
            p.a<q, a> aVar3 = this.f2989c;
            if (aVar3.f30746d == 0 || ((bVar = ((a) aVar3.f30743a.f30748b).f2996a) == (bVar2 = ((a) aVar3.f30744b.f30748b).f2996a) && this.f2990d == bVar2)) {
                break;
            }
            this.f2994h = false;
            int iCompareTo = this.f2990d.compareTo(bVar);
            ArrayList<k.b> arrayList = this.f2995i;
            if (iCompareTo < 0) {
                p.a<q, a> aVar4 = this.f2989c;
                p.b.C0300b c0300b = new p.b.C0300b(aVar4.f30744b, aVar4.f30743a);
                aVar4.f30745c.put(c0300b, Boolean.FALSE);
                while (c0300b.hasNext() && !this.f2994h) {
                    Map.Entry entry = (Map.Entry) c0300b.next();
                    q qVar = (q) entry.getKey();
                    a aVar5 = (a) entry.getValue();
                    while (aVar5.f2996a.compareTo(this.f2990d) > 0 && !this.f2994h && this.f2989c.f30742e.containsKey(qVar)) {
                        k.a.C0026a c0026a = k.a.Companion;
                        k.b bVar3 = aVar5.f2996a;
                        c0026a.getClass();
                        int iOrdinal = bVar3.ordinal();
                        if (iOrdinal == 2) {
                            aVar2 = k.a.ON_DESTROY;
                        } else if (iOrdinal != 3) {
                            aVar2 = iOrdinal != 4 ? null : k.a.ON_PAUSE;
                        } else {
                            aVar2 = k.a.ON_STOP;
                        }
                        if (aVar2 == null) {
                            throw new IllegalStateException("no event down from " + aVar5.f2996a);
                        }
                        arrayList.add(aVar2.k());
                        aVar5.a(rVar, aVar2);
                        arrayList.remove(arrayList.size() - 1);
                    }
                }
            }
            p.b.c<K, V> cVar = this.f2989c.f30744b;
            if (!this.f2994h && cVar != 0 && this.f2990d.compareTo(((a) cVar.f30748b).f2996a) > 0) {
                p.a<q, a> aVar6 = this.f2989c;
                aVar6.getClass();
                p.b.d dVar = new p.b.d();
                aVar6.f30745c.put(dVar, Boolean.FALSE);
                while (dVar.hasNext() && !this.f2994h) {
                    Map.Entry entry2 = (Map.Entry) dVar.next();
                    q qVar2 = (q) entry2.getKey();
                    a aVar7 = (a) entry2.getValue();
                    while (aVar7.f2996a.compareTo(this.f2990d) < 0 && !this.f2994h && this.f2989c.f30742e.containsKey(qVar2)) {
                        arrayList.add(aVar7.f2996a);
                        k.a.C0026a c0026a2 = k.a.Companion;
                        k.b bVar4 = aVar7.f2996a;
                        c0026a2.getClass();
                        int iOrdinal2 = bVar4.ordinal();
                        if (iOrdinal2 == 1) {
                            aVar = k.a.ON_CREATE;
                        } else if (iOrdinal2 != 2) {
                            aVar = iOrdinal2 != 3 ? null : k.a.ON_RESUME;
                        } else {
                            aVar = k.a.ON_START;
                        }
                        if (aVar == null) {
                            throw new IllegalStateException("no event up from " + aVar7.f2996a);
                        }
                        aVar7.a(rVar, aVar);
                        arrayList.remove(arrayList.size() - 1);
                    }
                }
            }
        }
        this.f2994h = false;
        this.j.setValue(this.f2990d);
    }
}
