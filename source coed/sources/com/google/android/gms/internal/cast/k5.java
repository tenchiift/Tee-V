package com.google.android.gms.internal.cast;

import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import java.util.concurrent.locks.LockSupport;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.annotation.CheckForNull;

/* JADX INFO: loaded from: classes.dex */
public abstract class k5 extends m5 implements t9.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final boolean f11049d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Logger f11050e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final x4 f11051f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Object f11052g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @CheckForNull
    public volatile Object f11053a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @CheckForNull
    public volatile a5 f11054b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @CheckForNull
    public volatile j5 f11055c;

    static {
        boolean z10;
        Throwable th2;
        x4 d5Var;
        Throwable th3;
        try {
            z10 = Boolean.parseBoolean(System.getProperty("guava.concurrent.generate_cancellation_cause", "false"));
        } catch (SecurityException unused) {
            z10 = false;
        }
        f11049d = z10;
        f11050e = Logger.getLogger(k5.class.getName());
        Throwable th4 = null;
        try {
            d5Var = new i5();
            th3 = null;
            th2 = null;
        } catch (Throwable th5) {
            th2 = th5;
            try {
                d5Var = new b5(AtomicReferenceFieldUpdater.newUpdater(j5.class, Thread.class, "a"), AtomicReferenceFieldUpdater.newUpdater(j5.class, j5.class, "b"), AtomicReferenceFieldUpdater.newUpdater(k5.class, j5.class, "c"), AtomicReferenceFieldUpdater.newUpdater(k5.class, a5.class, "b"), AtomicReferenceFieldUpdater.newUpdater(k5.class, Object.class, "a"));
            } catch (Throwable th6) {
                th4 = th6;
                d5Var = new d5();
            }
            th3 = th4;
        }
        f11051f = d5Var;
        if (th3 != null) {
            Logger logger = f11050e;
            Level level = Level.SEVERE;
            logger.logp(level, "com.google.common.util.concurrent.AbstractFuture", "<clinit>", "UnsafeAtomicHelper is broken!", th2);
            logger.logp(level, "com.google.common.util.concurrent.AbstractFuture", "<clinit>", "SafeAtomicHelper is broken!", th3);
        }
        f11052g = new Object();
    }

    public static Object b(k5 k5Var) throws ExecutionException {
        Object obj;
        boolean z10 = false;
        while (true) {
            try {
                obj = k5Var.get();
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

    public static void d(k5<?> k5Var) {
        j5 j5Var;
        a5 a5Var;
        do {
            j5Var = k5Var.f11055c;
        } while (!f11051f.e(k5Var, j5Var, j5.f11035c));
        while (j5Var != null) {
            Thread thread = j5Var.f11036a;
            if (thread != null) {
                j5Var.f11036a = null;
                LockSupport.unpark(thread);
            }
            j5Var = j5Var.f11037b;
        }
        do {
            a5Var = k5Var.f11054b;
        } while (!f11051f.c(k5Var, a5Var, a5.f10898d));
        a5 a5Var2 = null;
        while (a5Var != null) {
            a5 a5Var3 = a5Var.f10901c;
            a5Var.f10901c = a5Var2;
            a5Var2 = a5Var;
            a5Var = a5Var3;
        }
        while (a5Var2 != null) {
            a5 a5Var4 = a5Var2.f10901c;
            Runnable runnable = a5Var2.f10899a;
            runnable.getClass();
            if (runnable instanceof c5) {
                throw null;
            }
            Executor executor = a5Var2.f10900b;
            executor.getClass();
            e(runnable, executor);
            a5Var2 = a5Var4;
        }
    }

    public static void e(Runnable runnable, Executor executor) {
        try {
            executor.execute(runnable);
        } catch (RuntimeException e10) {
            Level level = Level.SEVERE;
            String strValueOf = String.valueOf(runnable);
            String strValueOf2 = String.valueOf(executor);
            f11050e.logp(level, "com.google.common.util.concurrent.AbstractFuture", "executeListener", androidx.transition.j.g(new StringBuilder(strValueOf.length() + 57 + strValueOf2.length()), "RuntimeException while executing runnable ", strValueOf, " with executor ", strValueOf2), (Throwable) e10);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final V g(Object obj) throws ExecutionException {
        if (obj instanceof y4) {
            Throwable th2 = ((y4) obj).f11238a;
            CancellationException cancellationException = new CancellationException("Task was cancelled.");
            cancellationException.initCause(th2);
            throw cancellationException;
        }
        if (obj instanceof z4) {
            throw new ExecutionException((Throwable) null);
        }
        if (obj == f11052g) {
            return null;
        }
        return obj;
    }

    @Override // t9.a
    public final void a(Runnable runnable, Executor executor) {
        a5 a5Var;
        if (executor == null) {
            throw new NullPointerException("Executor was null.");
        }
        if (!isDone() && (a5Var = this.f11054b) != a5.f10898d) {
            a5 a5Var2 = new a5(runnable, executor);
            do {
                a5Var2.f10901c = a5Var;
                if (f11051f.c(this, a5Var, a5Var2)) {
                    return;
                } else {
                    a5Var = this.f11054b;
                }
            } while (a5Var != a5.f10898d);
        }
        e(runnable, executor);
    }

    public final void c(StringBuilder sb2) {
        try {
            Object objB = b(this);
            sb2.append("SUCCESS, result=[");
            if (objB == null) {
                sb2.append("null");
            } else if (objB == this) {
                sb2.append("this future");
            } else {
                sb2.append(objB.getClass().getName());
                sb2.append("@");
                sb2.append(Integer.toHexString(System.identityHashCode(objB)));
            }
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
        y4 y4Var;
        Object obj = this.f11053a;
        if ((obj == null) | (obj instanceof c5)) {
            if (f11049d) {
                y4Var = new y4(new CancellationException("Future.cancel() was called."), z10);
            } else {
                y4Var = z10 ? y4.f11236b : y4.f11237c;
                y4Var.getClass();
            }
            while (!f11051f.d(this, obj, y4Var)) {
                obj = this.f11053a;
                if (!(obj instanceof c5)) {
                }
            }
            d(this);
            if (obj instanceof c5) {
                throw null;
            }
            return true;
        }
        return false;
    }

    public final void f(j5 j5Var) {
        j5Var.f11036a = null;
        while (true) {
            j5 j5Var2 = this.f11055c;
            if (j5Var2 != j5.f11035c) {
                j5 j5Var3 = null;
                while (j5Var2 != null) {
                    j5 j5Var4 = j5Var2.f11037b;
                    if (j5Var2.f11036a != null) {
                        j5Var3 = j5Var2;
                    } else if (j5Var3 != null) {
                        j5Var3.f11037b = j5Var4;
                        if (j5Var3.f11036a == null) {
                        }
                    } else if (!f11051f.e(this, j5Var2, j5Var4)) {
                    }
                    j5Var2 = j5Var4;
                }
                return;
            }
            return;
        }
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [V, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r0v7, types: [V, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r0v8, types: [V, java.lang.Object] */
    @Override // java.util.concurrent.Future
    public final V get() throws ExecutionException, InterruptedException {
        Object obj;
        j5 j5Var = j5.f11035c;
        if (Thread.interrupted()) {
            throw new InterruptedException();
        }
        Object obj2 = this.f11053a;
        if ((obj2 != null) && (!(obj2 instanceof c5))) {
            return g(obj2);
        }
        j5 j5Var2 = this.f11055c;
        if (j5Var2 != j5Var) {
            j5 j5Var3 = new j5();
            do {
                x4 x4Var = f11051f;
                x4Var.a(j5Var3, j5Var2);
                if (x4Var.e(this, j5Var2, j5Var3)) {
                    do {
                        LockSupport.park(this);
                        if (Thread.interrupted()) {
                            f(j5Var3);
                            throw new InterruptedException();
                        }
                        obj = this.f11053a;
                    } while (!((obj != null) & (!(obj instanceof c5))));
                    return g(obj);
                }
                j5Var2 = this.f11055c;
            } while (j5Var2 != j5Var);
        }
        Object obj3 = this.f11053a;
        obj3.getClass();
        return g(obj3);
    }

    /* JADX WARN: Code duplicated, block: B:50:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:52:0x00af  */
    /* JADX WARN: Code duplicated, block: B:53:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:58:0x00be  */
    /* JADX WARN: Code duplicated, block: B:60:0x00c4 A[EDGE_INSN: B:60:0x00c4->B:37:0x0082 BREAK  A[LOOP:0: B:21:0x0043->B:44:0x0096]] */
    /* JADX WARN: Code duplicated, block: B:63:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:65:0x0110  */
    /* JADX WARN: Code duplicated, block: B:67:0x0126  */
    /* JADX WARN: Code duplicated, block: B:72:0x012f  */
    /* JADX WARN: Code duplicated, block: B:74:0x0159  */
    /* JADX WARN: Code duplicated, block: B:77:0x0169  */
    /* JADX WARN: Code duplicated, block: B:81:0x0197  */
    /* JADX WARN: Code duplicated, block: B:83:0x01a7  */
    /* JADX WARN: Type inference failed for: r1v10, types: [V, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r1v12, types: [V, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r1v14, types: [V, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r1v15, types: [V, java.lang.Object] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:60:0x00c4 -> B:37:0x0082). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // java.util.concurrent.Future
    public final V get(long r20, java.util.concurrent.TimeUnit r22) throws java.lang.InterruptedException, java.util.concurrent.TimeoutException, java.util.concurrent.ExecutionException {
        /*
            Method dump skipped, instruction units count: 461
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.gms.internal.cast.k5.get(long, java.util.concurrent.TimeUnit):java.lang.Object");
    }

    @Override // java.util.concurrent.Future
    public final boolean isCancelled() {
        return this.f11053a instanceof y4;
    }

    @Override // java.util.concurrent.Future
    public final boolean isDone() {
        Object obj = this.f11053a;
        return (!(obj instanceof c5)) & (obj != null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final String toString() {
        String string;
        StringBuilder sb2 = new StringBuilder();
        if (getClass().getName().startsWith("com.google.common.util.concurrent.")) {
            sb2.append(getClass().getSimpleName());
        } else {
            sb2.append(getClass().getName());
        }
        sb2.append('@');
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append("[status=");
        if (this.f11053a instanceof y4) {
            sb2.append("CANCELLED");
        } else if (isDone()) {
            c(sb2);
        } else {
            int length = sb2.length();
            sb2.append("PENDING");
            String strConcat = null;
            if (this.f11053a instanceof c5) {
                sb2.append(", setFuture=[");
                try {
                    sb2.append((Object) null);
                } catch (RuntimeException | StackOverflowError e10) {
                    sb2.append("Exception thrown from implementation: ");
                    sb2.append(e10.getClass());
                }
                sb2.append("]");
            } else {
                try {
                    if (this instanceof ScheduledFuture) {
                        long delay = ((ScheduledFuture) this).getDelay(TimeUnit.MILLISECONDS);
                        StringBuilder sb3 = new StringBuilder(41);
                        sb3.append("remaining delay=[");
                        sb3.append(delay);
                        sb3.append(" ms]");
                        string = sb3.toString();
                    } else {
                        string = null;
                    }
                    int i10 = k0.f11045a;
                    if (string != null && !string.isEmpty()) {
                        strConcat = string;
                    }
                } catch (RuntimeException e11) {
                    e = e11;
                    strConcat = "Exception thrown from implementation: ".concat(String.valueOf(e.getClass()));
                } catch (StackOverflowError e12) {
                    e = e12;
                    strConcat = "Exception thrown from implementation: ".concat(String.valueOf(e.getClass()));
                }
                if (strConcat != null) {
                    sb2.append(", info=[");
                    sb2.append(strConcat);
                    sb2.append("]");
                }
            }
            if (isDone()) {
                sb2.delete(length, sb2.length());
                c(sb2);
            }
        }
        sb2.append("]");
        return sb2.toString();
    }
}
