package x;

import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import java.util.concurrent.locks.LockSupport;
import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes.dex */
public abstract class a<V> implements t9.a<V> {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final boolean f36577d = Boolean.parseBoolean(System.getProperty("guava.concurrent.generate_cancellation_cause", "false"));

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Logger f36578e = Logger.getLogger(a.class.getName());

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final AbstractC0387a f36579f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Object f36580g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile Object f36581a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public volatile d f36582b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile h f36583c;

    /* JADX INFO: renamed from: x.a$a, reason: collision with other inner class name */
    public static abstract class AbstractC0387a {
        public abstract boolean a(a<?> aVar, d dVar, d dVar2);

        public abstract boolean b(a<?> aVar, Object obj, Object obj2);

        public abstract boolean c(a<?> aVar, h hVar, h hVar2);

        public abstract void d(h hVar, h hVar2);

        public abstract void e(h hVar, Thread thread);
    }

    public static final class b {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f36584b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f36585c;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Throwable f36586a;

        static {
            if (a.f36577d) {
                f36585c = null;
                f36584b = null;
            } else {
                f36585c = new b(null, false);
                f36584b = new b(null, true);
            }
        }

        public b(Throwable th2, boolean z10) {
            this.f36586a = th2;
        }
    }

    public static final class c {
    }

    public static final class d {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final d f36587d = new d(null, null);

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Runnable f36588a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Executor f36589b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public d f36590c;

        public d(Runnable runnable, Executor executor) {
            this.f36588a = runnable;
            this.f36589b = executor;
        }
    }

    public static final class e extends AbstractC0387a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final AtomicReferenceFieldUpdater<h, Thread> f36591a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final AtomicReferenceFieldUpdater<h, h> f36592b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final AtomicReferenceFieldUpdater<a, h> f36593c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final AtomicReferenceFieldUpdater<a, d> f36594d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final AtomicReferenceFieldUpdater<a, Object> f36595e;

        public e(AtomicReferenceFieldUpdater<h, Thread> atomicReferenceFieldUpdater, AtomicReferenceFieldUpdater<h, h> atomicReferenceFieldUpdater2, AtomicReferenceFieldUpdater<a, h> atomicReferenceFieldUpdater3, AtomicReferenceFieldUpdater<a, d> atomicReferenceFieldUpdater4, AtomicReferenceFieldUpdater<a, Object> atomicReferenceFieldUpdater5) {
            this.f36591a = atomicReferenceFieldUpdater;
            this.f36592b = atomicReferenceFieldUpdater2;
            this.f36593c = atomicReferenceFieldUpdater3;
            this.f36594d = atomicReferenceFieldUpdater4;
            this.f36595e = atomicReferenceFieldUpdater5;
        }

        @Override // x.a.AbstractC0387a
        public final boolean a(a<?> aVar, d dVar, d dVar2) {
            AtomicReferenceFieldUpdater<a, d> atomicReferenceFieldUpdater;
            do {
                atomicReferenceFieldUpdater = this.f36594d;
                if (atomicReferenceFieldUpdater.compareAndSet(aVar, dVar, dVar2)) {
                    return true;
                }
            } while (atomicReferenceFieldUpdater.get(aVar) == dVar);
            return false;
        }

        @Override // x.a.AbstractC0387a
        public final boolean b(a<?> aVar, Object obj, Object obj2) {
            AtomicReferenceFieldUpdater<a, Object> atomicReferenceFieldUpdater;
            do {
                atomicReferenceFieldUpdater = this.f36595e;
                if (atomicReferenceFieldUpdater.compareAndSet(aVar, obj, obj2)) {
                    return true;
                }
            } while (atomicReferenceFieldUpdater.get(aVar) == obj);
            return false;
        }

        @Override // x.a.AbstractC0387a
        public final boolean c(a<?> aVar, h hVar, h hVar2) {
            AtomicReferenceFieldUpdater<a, h> atomicReferenceFieldUpdater;
            do {
                atomicReferenceFieldUpdater = this.f36593c;
                if (atomicReferenceFieldUpdater.compareAndSet(aVar, hVar, hVar2)) {
                    return true;
                }
            } while (atomicReferenceFieldUpdater.get(aVar) == hVar);
            return false;
        }

        @Override // x.a.AbstractC0387a
        public final void d(h hVar, h hVar2) {
            this.f36592b.lazySet(hVar, hVar2);
        }

        @Override // x.a.AbstractC0387a
        public final void e(h hVar, Thread thread) {
            this.f36591a.lazySet(hVar, thread);
        }
    }

    public static final class f<V> implements Runnable {
    }

    public static final class g extends AbstractC0387a {
        @Override // x.a.AbstractC0387a
        public final boolean a(a<?> aVar, d dVar, d dVar2) {
            synchronized (aVar) {
                try {
                    if (aVar.f36582b != dVar) {
                        return false;
                    }
                    aVar.f36582b = dVar2;
                    return true;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // x.a.AbstractC0387a
        public final boolean b(a<?> aVar, Object obj, Object obj2) {
            synchronized (aVar) {
                try {
                    if (aVar.f36581a != obj) {
                        return false;
                    }
                    aVar.f36581a = obj2;
                    return true;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // x.a.AbstractC0387a
        public final boolean c(a<?> aVar, h hVar, h hVar2) {
            synchronized (aVar) {
                try {
                    if (aVar.f36583c != hVar) {
                        return false;
                    }
                    aVar.f36583c = hVar2;
                    return true;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // x.a.AbstractC0387a
        public final void d(h hVar, h hVar2) {
            hVar.f36598b = hVar2;
        }

        @Override // x.a.AbstractC0387a
        public final void e(h hVar, Thread thread) {
            hVar.f36597a = thread;
        }
    }

    public static final class h {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final h f36596c = new h();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public volatile Thread f36597a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public volatile h f36598b;

        public h() {
            a.f36579f.e(this, Thread.currentThread());
        }
    }

    static {
        AbstractC0387a gVar;
        try {
            gVar = new e(AtomicReferenceFieldUpdater.newUpdater(h.class, Thread.class, "a"), AtomicReferenceFieldUpdater.newUpdater(h.class, h.class, "b"), AtomicReferenceFieldUpdater.newUpdater(a.class, h.class, "c"), AtomicReferenceFieldUpdater.newUpdater(a.class, d.class, "b"), AtomicReferenceFieldUpdater.newUpdater(a.class, Object.class, "a"));
            th = null;
        } catch (Throwable th2) {
            th = th2;
            gVar = new g();
        }
        f36579f = gVar;
        if (th != null) {
            f36578e.log(Level.SEVERE, "SafeAtomicHelper is broken!", th);
        }
        f36580g = new Object();
    }

    public static void c(a<?> aVar) {
        h hVar;
        d dVar;
        do {
            hVar = aVar.f36583c;
        } while (!f36579f.c(aVar, hVar, h.f36596c));
        while (hVar != null) {
            Thread thread = hVar.f36597a;
            if (thread != null) {
                hVar.f36597a = null;
                LockSupport.unpark(thread);
            }
            hVar = hVar.f36598b;
        }
        do {
            dVar = aVar.f36582b;
        } while (!f36579f.a(aVar, dVar, d.f36587d));
        d dVar2 = null;
        while (dVar != null) {
            d dVar3 = dVar.f36590c;
            dVar.f36590c = dVar2;
            dVar2 = dVar;
            dVar = dVar3;
        }
        while (dVar2 != null) {
            d dVar4 = dVar2.f36590c;
            Runnable runnable = dVar2.f36588a;
            if (runnable instanceof f) {
                throw null;
            }
            d(runnable, dVar2.f36589b);
            dVar2 = dVar4;
        }
    }

    public static void d(Runnable runnable, Executor executor) {
        try {
            executor.execute(runnable);
        } catch (RuntimeException e10) {
            f36578e.log(Level.SEVERE, "RuntimeException while executing runnable " + runnable + " with executor " + executor, (Throwable) e10);
        }
    }

    public static Object e(Object obj) throws ExecutionException {
        if (obj instanceof b) {
            Throwable th2 = ((b) obj).f36586a;
            CancellationException cancellationException = new CancellationException("Task was cancelled.");
            cancellationException.initCause(th2);
            throw cancellationException;
        }
        if (obj instanceof c) {
            throw new ExecutionException((Throwable) null);
        }
        if (obj == f36580g) {
            return null;
        }
        return obj;
    }

    public static Object f(a aVar) throws ExecutionException {
        Object obj;
        boolean z10 = false;
        while (true) {
            try {
                obj = aVar.get();
                break;
            } catch (InterruptedException unused) {
                z10 = true;
            } catch (Throwable th2) {
                if (z10) {
                    Thread.currentThread().interrupt();
                }
                throw th2;
            }
        }
        if (z10) {
            Thread.currentThread().interrupt();
        }
        return obj;
    }

    @Override // t9.a
    public final void a(Runnable runnable, Executor executor) {
        executor.getClass();
        d dVar = this.f36582b;
        d dVar2 = d.f36587d;
        if (dVar != dVar2) {
            d dVar3 = new d(runnable, executor);
            do {
                dVar3.f36590c = dVar;
                if (f36579f.a(this, dVar, dVar3)) {
                    return;
                } else {
                    dVar = this.f36582b;
                }
            } while (dVar != dVar2);
        }
        d(runnable, executor);
    }

    public final void b(StringBuilder sb2) {
        try {
            Object objF = f(this);
            sb2.append("SUCCESS, result=[");
            sb2.append(objF == this ? "this future" : String.valueOf(objF));
            sb2.append("]");
        } catch (CancellationException unused) {
            sb2.append("CANCELLED");
        } catch (RuntimeException e10) {
            sb2.append("UNKNOWN, cause=[");
            sb2.append(e10.getClass());
            sb2.append(" thrown from get()]");
        } catch (ExecutionException e11) {
            sb2.append("FAILURE, cause=[");
            sb2.append(e11.getCause());
            sb2.append("]");
        }
    }

    @Override // java.util.concurrent.Future
    public final boolean cancel(boolean z10) {
        b bVar;
        Object obj = this.f36581a;
        if ((obj == null) | (obj instanceof f)) {
            if (f36577d) {
                bVar = new b(new CancellationException("Future.cancel() was called."), z10);
            } else {
                bVar = z10 ? b.f36584b : b.f36585c;
            }
            while (!f36579f.b(this, obj, bVar)) {
                obj = this.f36581a;
                if (!(obj instanceof f)) {
                }
            }
            c(this);
            if (obj instanceof f) {
                throw null;
            }
            return true;
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final String g() {
        if (this.f36581a instanceof f) {
            return a0.a.b("setFuture=[", "null", "]");
        }
        if (!(this instanceof ScheduledFuture)) {
            return null;
        }
        return "remaining delay=[" + ((ScheduledFuture) this).getDelay(TimeUnit.MILLISECONDS) + " ms]";
    }

    @Override // java.util.concurrent.Future
    public final V get() throws ExecutionException, InterruptedException {
        Object obj;
        h hVar = h.f36596c;
        if (Thread.interrupted()) {
            throw new InterruptedException();
        }
        Object obj2 = this.f36581a;
        if ((obj2 != null) && (!(obj2 instanceof f))) {
            return (V) e(obj2);
        }
        h hVar2 = this.f36583c;
        if (hVar2 != hVar) {
            h hVar3 = new h();
            do {
                AbstractC0387a abstractC0387a = f36579f;
                abstractC0387a.d(hVar3, hVar2);
                if (abstractC0387a.c(this, hVar2, hVar3)) {
                    do {
                        LockSupport.park(this);
                        if (Thread.interrupted()) {
                            h(hVar3);
                            throw new InterruptedException();
                        }
                        obj = this.f36581a;
                    } while (!((obj != null) & (!(obj instanceof f))));
                    return (V) e(obj);
                }
                hVar2 = this.f36583c;
            } while (hVar2 != hVar);
        }
        return (V) e(this.f36581a);
    }

    /* JADX WARN: Code duplicated, block: B:47:0x0095  */
    /* JADX WARN: Code duplicated, block: B:49:0x0099  */
    /* JADX WARN: Code duplicated, block: B:50:0x009b  */
    /* JADX WARN: Code duplicated, block: B:55:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:57:0x00ae A[EDGE_INSN: B:57:0x00ae->B:36:0x0077 BREAK  A[LOOP:0: B:21:0x0043->B:87:?]] */
    /* JADX WARN: Code duplicated, block: B:60:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:62:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:64:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:68:0x0104  */
    /* JADX WARN: Code duplicated, block: B:70:0x0108  */
    /* JADX WARN: Code duplicated, block: B:72:0x011f  */
    /* JADX WARN: Code duplicated, block: B:75:0x012b  */
    /* JADX WARN: Code duplicated, block: B:79:0x014b  */
    /* JADX WARN: Code duplicated, block: B:81:0x0157  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:57:0x00ae -> B:36:0x0077). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // java.util.concurrent.Future
    public final V get(long r19, java.util.concurrent.TimeUnit r21) throws java.lang.InterruptedException, java.util.concurrent.TimeoutException, java.util.concurrent.ExecutionException {
        /*
            Method dump skipped, instruction units count: 361
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: x.a.get(long, java.util.concurrent.TimeUnit):java.lang.Object");
    }

    public final void h(h hVar) {
        hVar.f36597a = null;
        while (true) {
            h hVar2 = this.f36583c;
            if (hVar2 == h.f36596c) {
                return;
            }
            h hVar3 = null;
            while (hVar2 != null) {
                h hVar4 = hVar2.f36598b;
                if (hVar2.f36597a != null) {
                    hVar3 = hVar2;
                } else if (hVar3 != null) {
                    hVar3.f36598b = hVar4;
                    if (hVar3.f36597a == null) {
                    }
                } else if (!f36579f.c(this, hVar2, hVar4)) {
                }
                hVar2 = hVar4;
            }
            return;
        }
    }

    @Override // java.util.concurrent.Future
    public final boolean isCancelled() {
        return this.f36581a instanceof b;
    }

    @Override // java.util.concurrent.Future
    public final boolean isDone() {
        Object obj = this.f36581a;
        return (!(obj instanceof f)) & (obj != null);
    }

    public final String toString() {
        String strG;
        StringBuilder sb2 = new StringBuilder();
        sb2.append(super.toString());
        sb2.append("[status=");
        if (this.f36581a instanceof b) {
            sb2.append("CANCELLED");
        } else if (isDone()) {
            b(sb2);
        } else {
            try {
                strG = g();
            } catch (RuntimeException e10) {
                strG = "Exception thrown from implementation: " + e10.getClass();
            }
            if (strG != null && !strG.isEmpty()) {
                sb2.append("PENDING, info=[");
                sb2.append(strG);
                sb2.append("]");
            } else if (isDone()) {
                b(sb2);
            } else {
                sb2.append("PENDING");
            }
        }
        sb2.append("]");
        return sb2.toString();
    }
}
