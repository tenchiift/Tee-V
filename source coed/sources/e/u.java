package e;

import android.os.Build;
import android.window.BackEvent;
import android.window.OnBackAnimationCallback;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import java.util.Iterator;
import java.util.ListIterator;

/* JADX INFO: loaded from: classes.dex */
public final class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Runnable f21903a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final dc.i<n> f21904b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public n f21905c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final OnBackInvokedCallback f21906d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public OnBackInvokedDispatcher f21907e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f21908f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f21909g;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f21910a = new a();

        public final OnBackInvokedCallback a(final pc.a<cc.r> aVar) {
            return new OnBackInvokedCallback() { // from class: e.t
                @Override // android.window.OnBackInvokedCallback
                public final void onBackInvoked() {
                    aVar.invoke();
                }
            };
        }

        public final void b(Object obj, int i10, Object obj2) {
            ((OnBackInvokedDispatcher) obj).registerOnBackInvokedCallback(i10, (OnBackInvokedCallback) obj2);
        }

        public final void c(Object obj, Object obj2) {
            ((OnBackInvokedDispatcher) obj).unregisterOnBackInvokedCallback((OnBackInvokedCallback) obj2);
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f21911a = new b();

        public static final class a implements OnBackAnimationCallback {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ pc.l<e.b, cc.r> f21912a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ pc.l<e.b, cc.r> f21913b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ pc.a<cc.r> f21914c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ pc.a<cc.r> f21915d;

            /* JADX WARN: Multi-variable type inference failed */
            public a(pc.l<? super e.b, cc.r> lVar, pc.l<? super e.b, cc.r> lVar2, pc.a<cc.r> aVar, pc.a<cc.r> aVar2) {
                this.f21912a = lVar;
                this.f21913b = lVar2;
                this.f21914c = aVar;
                this.f21915d = aVar2;
            }

            @Override // android.window.OnBackAnimationCallback
            public final void onBackCancelled() {
                this.f21915d.invoke();
            }

            @Override // android.window.OnBackInvokedCallback
            public final void onBackInvoked() {
                this.f21914c.invoke();
            }

            @Override // android.window.OnBackAnimationCallback
            public final void onBackProgressed(BackEvent backEvent) {
                this.f21913b.invoke(new e.b(backEvent));
            }

            @Override // android.window.OnBackAnimationCallback
            public final void onBackStarted(BackEvent backEvent) {
                this.f21912a.invoke(new e.b(backEvent));
            }
        }

        public final OnBackInvokedCallback a(pc.l<? super e.b, cc.r> lVar, pc.l<? super e.b, cc.r> lVar2, pc.a<cc.r> aVar, pc.a<cc.r> aVar2) {
            return new a(lVar, lVar2, aVar, aVar2);
        }
    }

    public final class c implements androidx.lifecycle.p, e.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final androidx.lifecycle.k f21916a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final n f21917b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public d f21918c;

        public c(androidx.lifecycle.k kVar, n nVar) {
            this.f21916a = kVar;
            this.f21917b = nVar;
            kVar.a(this);
        }

        @Override // e.c
        public final void cancel() {
            this.f21916a.c(this);
            this.f21917b.f21892b.remove(this);
            d dVar = this.f21918c;
            if (dVar != null) {
                dVar.cancel();
            }
            this.f21918c = null;
        }

        @Override // androidx.lifecycle.p
        public final void onStateChanged(androidx.lifecycle.r rVar, androidx.lifecycle.k.a aVar) {
            if (aVar == androidx.lifecycle.k.a.ON_START) {
                u uVar = u.this;
                dc.i<n> iVar = uVar.f21904b;
                n nVar = this.f21917b;
                iVar.addLast(nVar);
                d dVar = uVar.new d(nVar);
                nVar.f21892b.add(dVar);
                uVar.e();
                nVar.f21893c = new v(0, uVar, u.class, "updateEnabledCallbacks", "updateEnabledCallbacks()V", 0);
                this.f21918c = dVar;
                return;
            }
            if (aVar != androidx.lifecycle.k.a.ON_STOP) {
                if (aVar == androidx.lifecycle.k.a.ON_DESTROY) {
                    cancel();
                }
            } else {
                d dVar2 = this.f21918c;
                if (dVar2 != null) {
                    dVar2.cancel();
                }
            }
        }
    }

    public final class d implements e.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final n f21920a;

        public d(n nVar) {
            this.f21920a = nVar;
        }

        /* JADX WARN: Type inference failed for: r0v2, types: [kotlin.jvm.internal.k, pc.a] */
        @Override // e.c
        public final void cancel() {
            u uVar = u.this;
            dc.i<n> iVar = uVar.f21904b;
            n nVar = this.f21920a;
            iVar.remove(nVar);
            if (kotlin.jvm.internal.l.a(uVar.f21905c, nVar)) {
                nVar.a();
                uVar.f21905c = null;
            }
            nVar.f21892b.remove(this);
            ?? r10 = nVar.f21893c;
            if (r10 != 0) {
                r10.invoke();
            }
            nVar.f21893c = null;
        }
    }

    public /* synthetic */ class e extends kotlin.jvm.internal.k implements pc.a<cc.r> {
        @Override // pc.a
        public final Object invoke() {
            ((u) this.receiver).e();
            return cc.r.f5602a;
        }
    }

    public u() {
        this(null);
    }

    public u(Runnable runnable) {
        OnBackInvokedCallback onBackInvokedCallbackA;
        this.f21903a = runnable;
        this.f21904b = new dc.i();
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 33) {
            if (i10 >= 34) {
                onBackInvokedCallbackA = b.f21911a.a(new o(this), new p(this), new q(this, 0), new r(this, 0));
            } else {
                onBackInvokedCallbackA = a.f21910a.a(new s(this, 0));
            }
            this.f21906d = onBackInvokedCallbackA;
        }
    }

    public final void a(androidx.lifecycle.r rVar, n nVar) {
        androidx.lifecycle.k lifecycle = rVar.getLifecycle();
        if (lifecycle.b() == androidx.lifecycle.k.b.f2956a) {
            return;
        }
        nVar.f21892b.add(new c(lifecycle, nVar));
        e();
        nVar.f21893c = new e(0, this, u.class, "updateEnabledCallbacks", "updateEnabledCallbacks()V", 0);
    }

    public final void b() {
        Object objPrevious;
        n nVar = this.f21905c;
        if (nVar == null) {
            dc.i<n> iVar = this.f21904b;
            ListIterator<E> listIterator = iVar.listIterator(iVar.size());
            do {
                if (!listIterator.hasPrevious()) {
                    objPrevious = null;
                    break;
                }
                objPrevious = listIterator.previous();
            } while (!((n) objPrevious).f21891a);
            nVar = (n) objPrevious;
        }
        this.f21905c = null;
        if (nVar != null) {
            nVar.a();
        }
    }

    public final void c() {
        Object objPrevious;
        n nVar = this.f21905c;
        if (nVar == null) {
            dc.i<n> iVar = this.f21904b;
            ListIterator listIterator = iVar.listIterator(iVar.v());
            do {
                if (!listIterator.hasPrevious()) {
                    objPrevious = null;
                    break;
                }
                objPrevious = listIterator.previous();
            } while (!((n) objPrevious).f21891a);
            nVar = (n) objPrevious;
        }
        this.f21905c = null;
        if (nVar != null) {
            nVar.b();
            return;
        }
        Runnable runnable = this.f21903a;
        if (runnable != null) {
            runnable.run();
        }
    }

    public final void d(boolean z10) {
        OnBackInvokedDispatcher onBackInvokedDispatcher = this.f21907e;
        OnBackInvokedCallback onBackInvokedCallback = this.f21906d;
        if (onBackInvokedDispatcher == null || onBackInvokedCallback == null) {
            return;
        }
        a aVar = a.f21910a;
        if (z10 && !this.f21908f) {
            aVar.b(onBackInvokedDispatcher, 0, onBackInvokedCallback);
            this.f21908f = true;
        } else {
            if (z10 || !this.f21908f) {
                return;
            }
            aVar.c(onBackInvokedDispatcher, onBackInvokedCallback);
            this.f21908f = false;
        }
    }

    public final void e() {
        boolean z10 = this.f21909g;
        boolean z11 = false;
        dc.i<n> iVar = this.f21904b;
        if (iVar == null || !iVar.isEmpty()) {
            Iterator it = iVar.iterator();
            while (it.hasNext()) {
                if (((n) it.next()).f21891a) {
                    z11 = true;
                    break;
                }
            }
        }
        this.f21909g = z11;
        if (z11 == z10 || Build.VERSION.SDK_INT < 33) {
            return;
        }
        d(z11);
    }
}
