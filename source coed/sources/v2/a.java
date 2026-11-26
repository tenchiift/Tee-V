package v2;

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
    public static final boolean f34961d = Boolean.parseBoolean(System.getProperty("guava.concurrent.generate_cancellation_cause", "false"));

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Logger f34962e = Logger.getLogger(a.class.getName());

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final AbstractC0375a f34963f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Object f34964g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile Object f34965a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public volatile d f34966b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile h f34967c;

    /* JADX INFO: renamed from: v2.a$a, reason: collision with other inner class name */
    public static abstract class AbstractC0375a {
        public abstract boolean a(a<?> aVar, d dVar, d dVar2);

        public abstract boolean b(a<?> aVar, Object obj, Object obj2);

        public abstract boolean c(a<?> aVar, h hVar, h hVar2);

        public abstract void d(h hVar, h hVar2);

        public abstract void e(h hVar, Thread thread);
    }

    public static final class b {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f34968c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final b f34969d;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f34970a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Throwable f34971b;

        static {
            if (a.f34961d) {
                f34969d = null;
                f34968c = null;
            } else {
                f34969d = new b(null, false);
                f34968c = new b(null, true);
            }
        }

        public b(Throwable th2, boolean z10) {
            this.f34970a = z10;
            this.f34971b = th2;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final c f34972b = new c(new C0376a("Failure occurred while trying to finish a future."));

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Throwable f34973a;

        /* JADX INFO: renamed from: v2.a$c$a, reason: collision with other inner class name */
        public class C0376a extends Throwable {
            @Override // java.lang.Throwable
            public final synchronized Throwable fillInStackTrace() {
                return this;
            }
        }

        public c(Throwable th2) {
            boolean z10 = a.f34961d;
            th2.getClass();
            this.f34973a = th2;
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final d f34974d = new d(null, null);

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Runnable f34975a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Executor f34976b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public d f34977c;

        public d(Runnable runnable, Executor executor) {
            this.f34975a = runnable;
            this.f34976b = executor;
        }
    }

    public static final class e extends AbstractC0375a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final AtomicReferenceFieldUpdater<h, Thread> f34978a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final AtomicReferenceFieldUpdater<h, h> f34979b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final AtomicReferenceFieldUpdater<a, h> f34980c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final AtomicReferenceFieldUpdater<a, d> f34981d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final AtomicReferenceFieldUpdater<a, Object> f34982e;

        public e(AtomicReferenceFieldUpdater<h, Thread> atomicReferenceFieldUpdater, AtomicReferenceFieldUpdater<h, h> atomicReferenceFieldUpdater2, AtomicReferenceFieldUpdater<a, h> atomicReferenceFieldUpdater3, AtomicReferenceFieldUpdater<a, d> atomicReferenceFieldUpdater4, AtomicReferenceFieldUpdater<a, Object> atomicReferenceFieldUpdater5) {
            this.f34978a = atomicReferenceFieldUpdater;
            this.f34979b = atomicReferenceFieldUpdater2;
            this.f34980c = atomicReferenceFieldUpdater3;
            this.f34981d = atomicReferenceFieldUpdater4;
            this.f34982e = atomicReferenceFieldUpdater5;
        }

        @Override // v2.a.AbstractC0375a
        public final boolean a(a<?> aVar, d dVar, d dVar2) {
            AtomicReferenceFieldUpdater<a, d> atomicReferenceFieldUpdater;
            do {
                atomicReferenceFieldUpdater = this.f34981d;
                if (atomicReferenceFieldUpdater.compareAndSet(aVar, dVar, dVar2)) {
                    return true;
                }
            } while (atomicReferenceFieldUpdater.get(aVar) == dVar);
            return false;
        }

        @Override // v2.a.AbstractC0375a
        public final boolean b(a<?> aVar, Object obj, Object obj2) {
            AtomicReferenceFieldUpdater<a, Object> atomicReferenceFieldUpdater;
            do {
                atomicReferenceFieldUpdater = this.f34982e;
                if (atomicReferenceFieldUpdater.compareAndSet(aVar, obj, obj2)) {
                    return true;
                }
            } while (atomicReferenceFieldUpdater.get(aVar) == obj);
            return false;
        }

        @Override // v2.a.AbstractC0375a
        public final boolean c(a<?> aVar, h hVar, h hVar2) {
            AtomicReferenceFieldUpdater<a, h> atomicReferenceFieldUpdater;
            do {
                atomicReferenceFieldUpdater = this.f34980c;
                if (atomicReferenceFieldUpdater.compareAndSet(aVar, hVar, hVar2)) {
                    return true;
                }
            } while (atomicReferenceFieldUpdater.get(aVar) == hVar);
            return false;
        }

        @Override // v2.a.AbstractC0375a
        public final void d(h hVar, h hVar2) {
            this.f34979b.lazySet(hVar, hVar2);
        }

        @Override // v2.a.AbstractC0375a
        public final void e(h hVar, Thread thread) {
            this.f34978a.lazySet(hVar, thread);
        }
    }

    public static final class f<V> implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final v2.c f34983a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final t9.a<? extends V> f34984b;

        public f(v2.c cVar, t9.a aVar) {
            this.f34983a = cVar;
            this.f34984b = aVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            if (this.f34983a.f34965a != this) {
                return;
            }
            if (a.f34963f.b(this.f34983a, this, a.f(this.f34984b))) {
                a.c(this.f34983a);
            }
        }
    }

    public static final class g extends AbstractC0375a {
        @Override // v2.a.AbstractC0375a
        public final boolean a(a<?> aVar, d dVar, d dVar2) {
            synchronized (aVar) {
                try {
                    if (aVar.f34966b != dVar) {
                        return false;
                    }
                    aVar.f34966b = dVar2;
                    return true;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // v2.a.AbstractC0375a
        public final boolean b(a<?> aVar, Object obj, Object obj2) {
            synchronized (aVar) {
                try {
                    if (aVar.f34965a != obj) {
                        return false;
                    }
                    aVar.f34965a = obj2;
                    return true;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // v2.a.AbstractC0375a
        public final boolean c(a<?> aVar, h hVar, h hVar2) {
            synchronized (aVar) {
                try {
                    if (aVar.f34967c != hVar) {
                        return false;
                    }
                    aVar.f34967c = hVar2;
                    return true;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // v2.a.AbstractC0375a
        public final void d(h hVar, h hVar2) {
            hVar.f34987b = hVar2;
        }

        @Override // v2.a.AbstractC0375a
        public final void e(h hVar, Thread thread) {
            hVar.f34986a = thread;
        }
    }

    public static final class h {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final h f34985c = new h();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public volatile Thread f34986a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public volatile h f34987b;

        public h() {
            a.f34963f.e(this, Thread.currentThread());
        }
    }

    static {
        AbstractC0375a gVar;
        try {
            gVar = new e(AtomicReferenceFieldUpdater.newUpdater(h.class, Thread.class, "a"), AtomicReferenceFieldUpdater.newUpdater(h.class, h.class, "b"), AtomicReferenceFieldUpdater.newUpdater(a.class, h.class, "c"), AtomicReferenceFieldUpdater.newUpdater(a.class, d.class, "b"), AtomicReferenceFieldUpdater.newUpdater(a.class, Object.class, "a"));
            th = null;
        } catch (Throwable th2) {
            th = th2;
            gVar = new g();
        }
        f34963f = gVar;
        if (th != null) {
            f34962e.log(Level.SEVERE, "SafeAtomicHelper is broken!", th);
        }
        f34964g = new Object();
    }

    public static void c(a<?> aVar) {
        d dVar;
        d dVar2;
        d dVar3 = null;
        while (true) {
            h hVar = aVar.f34967c;
            if (f34963f.c(aVar, hVar, h.f34985c)) {
                while (hVar != null) {
                    Thread thread = hVar.f34986a;
                    if (thread != null) {
                        hVar.f34986a = null;
                        LockSupport.unpark(thread);
                    }
                    hVar = hVar.f34987b;
                }
                do {
                    dVar = aVar.f34966b;
                } while (!f34963f.a(aVar, dVar, d.f34974d));
                while (true) {
                    dVar2 = dVar3;
                    dVar3 = dVar;
                    if (dVar3 == null) {
                        break;
                    }
                    dVar = dVar3.f34977c;
                    dVar3.f34977c = dVar2;
                }
                while (dVar2 != null) {
                    dVar3 = dVar2.f34977c;
                    Runnable runnable = dVar2.f34975a;
                    if (runnable instanceof f) {
                        f fVar = (f) runnable;
                        aVar = fVar.f34983a;
                        if (aVar.f34965a == fVar) {
                            if (f34963f.b(aVar, fVar, f(fVar.f34984b))) {
                            }
                        } else {
                            continue;
                        }
                    } else {
                        d(runnable, dVar2.f34976b);
                    }
                    dVar2 = dVar3;
                }
                return;
            }
        }
    }

    public static void d(Runnable runnable, Executor executor) {
        try {
            executor.execute(runnable);
        } catch (RuntimeException e10) {
            f34962e.log(Level.SEVERE, "RuntimeException while executing runnable " + runnable + " with executor " + executor, (Throwable) e10);
        }
    }

    public static Object e(Object obj) throws ExecutionException {
        if (obj instanceof b) {
            Throwable th2 = ((b) obj).f34971b;
            CancellationException cancellationException = new CancellationException("Task was cancelled.");
            cancellationException.initCause(th2);
            throw cancellationException;
        }
        if (obj instanceof c) {
            throw new ExecutionException(((c) obj).f34973a);
        }
        if (obj == f34964g) {
            return null;
        }
        return obj;
    }

    public static Object f(t9.a<?> aVar) {
        Object obj;
        if (aVar instanceof a) {
            Object obj2 = ((a) aVar).f34965a;
            if (!(obj2 instanceof b)) {
                return obj2;
            }
            b bVar = (b) obj2;
            if (bVar.f34970a) {
                return bVar.f34971b != null ? new b(bVar.f34971b, false) : b.f34969d;
            }
            return obj2;
        }
        boolean zIsCancelled = aVar.isCancelled();
        if ((!f34961d) && zIsCancelled) {
            return b.f34969d;
        }
        boolean z10 = false;
        while (true) {
            try {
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
            } catch (CancellationException e10) {
                if (zIsCancelled) {
                    return new b(e10, false);
                }
                return new c(new IllegalArgumentException("get() threw CancellationException, despite reporting isCancelled() == false: " + aVar, e10));
            } catch (ExecutionException e11) {
                return new c(e11.getCause());
            } catch (Throwable th3) {
                return new c(th3);
            }
        }
        if (z10) {
            Thread.currentThread().interrupt();
        }
        return obj == null ? f34964g : obj;
    }

    @Override // t9.a
    public final void a(Runnable runnable, Executor executor) {
        executor.getClass();
        d dVar = this.f34966b;
        d dVar2 = d.f34974d;
        if (dVar != dVar2) {
            d dVar3 = new d(runnable, executor);
            do {
                dVar3.f34977c = dVar;
                if (f34963f.a(this, dVar, dVar3)) {
                    return;
                } else {
                    dVar = this.f34966b;
                }
            } while (dVar != dVar2);
        }
        d(runnable, executor);
    }

    public final void b(StringBuilder sb2) {
        V v3;
        boolean z10 = false;
        while (true) {
            try {
                try {
                    v3 = get();
                    break;
                } catch (InterruptedException unused) {
                    z10 = true;
                } catch (Throwable th2) {
                    if (z10) {
                        Thread.currentThread().interrupt();
                    }
                    throw th2;
                }
            } catch (CancellationException unused2) {
                sb2.append("CANCELLED");
                return;
            } catch (RuntimeException e10) {
                sb2.append("UNKNOWN, cause=[");
                sb2.append(e10.getClass());
                sb2.append(" thrown from get()]");
                return;
            } catch (ExecutionException e11) {
                sb2.append("FAILURE, cause=[");
                sb2.append(e11.getCause());
                sb2.append("]");
                return;
            }
        }
        if (z10) {
            Thread.currentThread().interrupt();
        }
        sb2.append("SUCCESS, result=[");
        sb2.append(v3 == this ? "this future" : String.valueOf(v3));
        sb2.append("]");
    }

    @Override // java.util.concurrent.Future
    public final boolean cancel(boolean z10) {
        b bVar;
        Object obj = this.f34965a;
        if (!(obj == null) && !(obj instanceof f)) {
            return false;
        }
        if (f34961d) {
            bVar = new b(new CancellationException("Future.cancel() was called."), z10);
        } else {
            bVar = z10 ? b.f34968c : b.f34969d;
        }
        boolean z11 = false;
        a<V> aVar = this;
        while (true) {
            if (f34963f.b(aVar, obj, bVar)) {
                c(aVar);
                if (!(obj instanceof f)) {
                    break;
                }
                t9.a<? extends V> aVar2 = ((f) obj).f34984b;
                if (!(aVar2 instanceof a)) {
                    aVar2.cancel(z10);
                    break;
                }
                aVar = (a) aVar2;
                obj = aVar.f34965a;
                if (!(obj == null) && !(obj instanceof f)) {
                    break;
                }
                z11 = true;
            } else {
                obj = aVar.f34965a;
                if (!(obj instanceof f)) {
                    return z11;
                }
            }
        }
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final String g() {
        Object obj = this.f34965a;
        if (obj instanceof f) {
            StringBuilder sb2 = new StringBuilder("setFuture=[");
            t9.a<? extends V> aVar = ((f) obj).f34984b;
            return a0.a.c(sb2, aVar == this ? "this future" : String.valueOf(aVar), "]");
        }
        if (!(this instanceof ScheduledFuture)) {
            return null;
        }
        return "remaining delay=[" + ((ScheduledFuture) this).getDelay(TimeUnit.MILLISECONDS) + " ms]";
    }

    @Override // java.util.concurrent.Future
    public final V get() throws ExecutionException, InterruptedException {
        Object obj;
        h hVar = h.f34985c;
        if (Thread.interrupted()) {
            throw new InterruptedException();
        }
        Object obj2 = this.f34965a;
        if ((obj2 != null) && (!(obj2 instanceof f))) {
            return (V) e(obj2);
        }
        h hVar2 = this.f34967c;
        if (hVar2 != hVar) {
            h hVar3 = new h();
            do {
                AbstractC0375a abstractC0375a = f34963f;
                abstractC0375a.d(hVar3, hVar2);
                if (abstractC0375a.c(this, hVar2, hVar3)) {
                    do {
                        LockSupport.park(this);
                        if (Thread.interrupted()) {
                            h(hVar3);
                            throw new InterruptedException();
                        }
                        obj = this.f34965a;
                    } while (!((obj != null) & (!(obj instanceof f))));
                    return (V) e(obj);
                }
                hVar2 = this.f34967c;
            } while (hVar2 != hVar);
        }
        return (V) e(this.f34965a);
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
        throw new UnsupportedOperationException("Method not decompiled: v2.a.get(long, java.util.concurrent.TimeUnit):java.lang.Object");
    }

    public final void h(h hVar) {
        hVar.f34986a = null;
        while (true) {
            h hVar2 = this.f34967c;
            if (hVar2 == h.f34985c) {
                return;
            }
            h hVar3 = null;
            while (hVar2 != null) {
                h hVar4 = hVar2.f34987b;
                if (hVar2.f34986a != null) {
                    hVar3 = hVar2;
                } else if (hVar3 != null) {
                    hVar3.f34987b = hVar4;
                    if (hVar3.f34986a == null) {
                    }
                } else if (!f34963f.c(this, hVar2, hVar4)) {
                }
                hVar2 = hVar4;
            }
            return;
        }
    }

    @Override // java.util.concurrent.Future
    public final boolean isCancelled() {
        return this.f34965a instanceof b;
    }

    @Override // java.util.concurrent.Future
    public final boolean isDone() {
        Object obj = this.f34965a;
        return (!(obj instanceof f)) & (obj != null);
    }

    public final String toString() {
        String strG;
        StringBuilder sb2 = new StringBuilder();
        sb2.append(super.toString());
        sb2.append("[status=");
        if (this.f34965a instanceof b) {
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
