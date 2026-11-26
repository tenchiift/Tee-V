package androidx.lifecycle;

import android.os.Looper;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class w<T> {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Object f3002k = new Object();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f3003a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final p.b<y<? super T>, w<T>.d> f3004b = new p.b<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f3005c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f3006d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile Object f3007e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public volatile Object f3008f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f3009g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f3010h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f3011i;
    public final a j;

    public class a implements Runnable {
        public a() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public final void run() {
            Object obj;
            synchronized (w.this.f3003a) {
                obj = w.this.f3008f;
                w.this.f3008f = w.f3002k;
            }
            w.this.i(obj);
        }
    }

    public class b extends w<T>.d {
        @Override // androidx.lifecycle.w.d
        public final boolean h() {
            return true;
        }
    }

    public class c extends w<T>.d implements p {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final r f3013e;

        public c(r rVar, studio.scillarium.ottnavigator.c.k kVar) {
            super(kVar);
            this.f3013e = rVar;
        }

        @Override // androidx.lifecycle.w.d
        public final void e() {
            this.f3013e.getLifecycle().c(this);
        }

        @Override // androidx.lifecycle.w.d
        public final boolean f(r rVar) {
            return this.f3013e == rVar;
        }

        @Override // androidx.lifecycle.w.d
        public final boolean h() {
            return this.f3013e.getLifecycle().b().a(k.b.f2959d);
        }

        @Override // androidx.lifecycle.p
        public final void onStateChanged(r rVar, k.a aVar) {
            r rVar2 = this.f3013e;
            k.b bVarB = rVar2.getLifecycle().b();
            if (bVarB == k.b.f2956a) {
                w.this.h(this.f3015a);
                return;
            }
            k.b bVar = null;
            while (bVar != bVarB) {
                d(h());
                bVar = bVarB;
                bVarB = rVar2.getLifecycle().b();
            }
        }
    }

    public abstract class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final y<? super T> f3015a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f3016b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3017c = -1;

        public d(y<? super T> yVar) {
            this.f3015a = yVar;
        }

        public final void d(boolean z10) {
            if (z10 == this.f3016b) {
                return;
            }
            this.f3016b = z10;
            int i10 = z10 ? 1 : -1;
            w wVar = w.this;
            int i11 = wVar.f3005c;
            wVar.f3005c = i10 + i11;
            if (!wVar.f3006d) {
                wVar.f3006d = true;
                while (true) {
                    try {
                        int i12 = wVar.f3005c;
                        if (i11 == i12) {
                            break;
                        }
                        boolean z11 = i11 == 0 && i12 > 0;
                        boolean z12 = i11 > 0 && i12 == 0;
                        if (z11) {
                            wVar.f();
                        } else if (z12) {
                            wVar.g();
                        }
                        i11 = i12;
                    } catch (Throwable th2) {
                        wVar.f3006d = false;
                        throw th2;
                    }
                }
                wVar.f3006d = false;
            }
            if (this.f3016b) {
                wVar.c(this);
            }
        }

        public void e() {
        }

        public boolean f(r rVar) {
            return false;
        }

        public abstract boolean h();
    }

    public w() {
        Object obj = f3002k;
        this.f3008f = obj;
        this.j = new a();
        this.f3007e = obj;
        this.f3009g = -1;
    }

    public static void a(String str) {
        o.b.s().f29250a.getClass();
        if (Looper.getMainLooper().getThread() != Thread.currentThread()) {
            throw new IllegalStateException(a0.a.b("Cannot invoke ", str, " on a background thread"));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void b(w<T>.d dVar) {
        if (dVar.f3016b) {
            if (!dVar.h()) {
                dVar.d(false);
                return;
            }
            int i10 = dVar.f3017c;
            int i11 = this.f3009g;
            if (i10 >= i11) {
                return;
            }
            dVar.f3017c = i11;
            dVar.f3015a.a(this.f3007e);
        }
    }

    public final void c(w<T>.d dVar) {
        if (this.f3010h) {
            this.f3011i = true;
            return;
        }
        this.f3010h = true;
        do {
            this.f3011i = false;
            if (dVar != null) {
                b(dVar);
                dVar = null;
            } else {
                p.b<y<? super T>, w<T>.d> bVar = this.f3004b;
                bVar.getClass();
                p.b.d dVar2 = new p.b.d();
                bVar.f30745c.put(dVar2, Boolean.FALSE);
                while (dVar2.hasNext()) {
                    b((d) ((Map.Entry) dVar2.next()).getValue());
                    if (this.f3011i) {
                        break;
                    }
                }
            }
        } while (this.f3011i);
        this.f3010h = false;
    }

    public final T d() {
        T t10 = (T) this.f3007e;
        if (t10 != f3002k) {
            return t10;
        }
        return null;
    }

    public final void e(j1.t tVar, studio.scillarium.ottnavigator.c.k kVar) {
        w<T>.d dVar;
        a("observe");
        tVar.b();
        if (tVar.f25487d.f2990d == k.b.f2956a) {
            return;
        }
        c cVar = new c(tVar, kVar);
        p.b<y<? super T>, w<T>.d> bVar = this.f3004b;
        p.b.c<y<? super T>, w<T>.d> cVarA = bVar.a(kVar);
        if (cVarA != null) {
            dVar = cVarA.f30748b;
        } else {
            p.b.c<K, V> cVar2 = new p.b.c<>(kVar, cVar);
            bVar.f30746d++;
            p.b.c<y<? super T>, w<T>.d> cVar3 = bVar.f30744b;
            if (cVar3 == 0) {
                bVar.f30743a = cVar2;
                bVar.f30744b = cVar2;
            } else {
                cVar3.f30749c = cVar2;
                cVar2.f30750d = cVar3;
                bVar.f30744b = cVar2;
            }
            dVar = null;
        }
        w<T>.d dVar2 = dVar;
        if (dVar2 != null && !dVar2.f(tVar)) {
            throw new IllegalArgumentException("Cannot add the same observer with different lifecycles");
        }
        if (dVar2 != null) {
            return;
        }
        tVar.b();
        tVar.f25487d.a(cVar);
    }

    public void f() {
    }

    public void g() {
    }

    public void h(y<? super T> yVar) {
        a("removeObserver");
        w<T>.d dVarB = this.f3004b.b(yVar);
        if (dVarB == null) {
            return;
        }
        dVarB.e();
        dVarB.d(false);
    }

    public abstract void i(T t10);
}
