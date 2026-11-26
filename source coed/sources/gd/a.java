package gd;

import androidx.appcompat.app.s;
import androidx.appcompat.widget.p;
import androidx.appcompat.widget.q;
import cc.r;
import com.huawei.hms.framework.common.NetworkUtil;
import ed.v;
import ed.z;
import java.io.Closeable;
import java.util.ArrayList;
import java.util.concurrent.Executor;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import java.util.concurrent.atomic.AtomicLongFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import java.util.concurrent.locks.LockSupport;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.l;
import zc.g0;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements Executor, Closeable {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ AtomicLongFieldUpdater f23469h = AtomicLongFieldUpdater.newUpdater(a.class, "parkedWorkersStack$volatile");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ AtomicLongFieldUpdater f23470i = AtomicLongFieldUpdater.newUpdater(a.class, "controlState$volatile");
    public static final /* synthetic */ AtomicIntegerFieldUpdater j = AtomicIntegerFieldUpdater.newUpdater(a.class, "_isTerminated$volatile");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final z f23471k = new z("NOT_IN_STACK", 0);
    private volatile /* synthetic */ int _isTerminated$volatile;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f23472a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f23473b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f23474c;
    private volatile /* synthetic */ long controlState$volatile;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f23475d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d f23476e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final d f23477f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final v<C0233a> f23478g;
    private volatile /* synthetic */ long parkedWorkersStack$volatile;

    /* JADX INFO: renamed from: gd.a$a, reason: collision with other inner class name */
    public final class C0233a extends Thread {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public static final /* synthetic */ AtomicIntegerFieldUpdater f23479i = AtomicIntegerFieldUpdater.newUpdater(C0233a.class, "workerCtl$volatile");

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final k f23480a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final a0<g> f23481b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public b f23482c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f23483d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f23484e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f23485f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f23486g;
        private volatile int indexInArray;
        private volatile Object nextParkedWorker;
        private volatile /* synthetic */ int workerCtl$volatile;

        public C0233a() {
            throw null;
        }

        public C0233a(int i10) {
            setDaemon(true);
            setContextClassLoader(a.class.getClassLoader());
            this.f23480a = new k();
            this.f23481b = new a0();
            this.f23482c = b.f23491d;
            this.nextParkedWorker = a.f23471k;
            int iNanoTime = (int) System.nanoTime();
            this.f23485f = iNanoTime == 0 ? 42 : iNanoTime;
            f(i10);
        }

        public final g a(boolean z10) {
            g gVarE;
            g gVarE2;
            long j;
            b bVar = this.f23482c;
            a aVar = a.this;
            g gVar = null;
            k kVar = this.f23480a;
            b bVar2 = b.f23488a;
            if (bVar != bVar2) {
                AtomicLongFieldUpdater atomicLongFieldUpdater = a.f23470i;
                do {
                    j = atomicLongFieldUpdater.get(aVar);
                    if (((int) ((9223367638808264704L & j) >> 42)) == 0) {
                        kVar.getClass();
                        loop1: while (true) {
                            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = k.f23511b;
                            g gVar2 = (g) atomicReferenceFieldUpdater.get(kVar);
                            if (gVar2 == null || gVar2.f23500b.b() != 1) {
                                int i10 = k.f23513d.get(kVar);
                                int i11 = k.f23512c.get(kVar);
                                while (i10 != i11 && k.f23514e.get(kVar) != 0) {
                                    i11--;
                                    g gVarC = kVar.c(i11, true);
                                    if (gVarC != null) {
                                        gVar = gVarC;
                                        break;
                                    }
                                }
                                break;
                            }
                            do {
                                if (atomicReferenceFieldUpdater.compareAndSet(kVar, gVar2, null)) {
                                    gVar = gVar2;
                                    break loop1;
                                }
                            } while (atomicReferenceFieldUpdater.get(kVar) == gVar2);
                        }
                        if (gVar != null) {
                            return gVar;
                        }
                        g gVar3 = (g) aVar.f23477f.d();
                        return gVar3 == null ? i(1) : gVar3;
                    }
                } while (!a.f23470i.compareAndSet(aVar, j, j - 4398046511104L));
                this.f23482c = bVar2;
            }
            if (z10) {
                boolean z11 = d(aVar.f23472a * 2) == 0;
                if (z11 && (gVarE2 = e()) != null) {
                    return gVarE2;
                }
                kVar.getClass();
                g gVarB = (g) k.f23511b.getAndSet(kVar, null);
                if (gVarB == null) {
                    gVarB = kVar.b();
                }
                if (gVarB != null) {
                    return gVarB;
                }
                if (!z11 && (gVarE = e()) != null) {
                    return gVarE;
                }
            } else {
                g gVarE3 = e();
                if (gVarE3 != null) {
                    return gVarE3;
                }
            }
            return i(3);
        }

        public final int b() {
            return this.indexInArray;
        }

        public final Object c() {
            return this.nextParkedWorker;
        }

        public final int d(int i10) {
            int i11 = this.f23485f;
            int i12 = i11 ^ (i11 << 13);
            int i13 = i12 ^ (i12 >> 17);
            int i14 = i13 ^ (i13 << 5);
            this.f23485f = i14;
            int i15 = i10 - 1;
            return (i15 & i10) == 0 ? i14 & i15 : (i14 & NetworkUtil.UNAVAILABLE) % i10;
        }

        public final g e() {
            int iD = d(2);
            a aVar = a.this;
            if (iD == 0) {
                g gVar = (g) aVar.f23476e.d();
                return gVar != null ? gVar : (g) aVar.f23477f.d();
            }
            g gVar2 = (g) aVar.f23477f.d();
            return gVar2 != null ? gVar2 : (g) aVar.f23476e.d();
        }

        public final void f(int i10) {
            StringBuilder sb2 = new StringBuilder();
            sb2.append(a.this.f23475d);
            sb2.append("-worker-");
            sb2.append(i10 == 0 ? "TERMINATED" : String.valueOf(i10));
            setName(sb2.toString());
            this.indexInArray = i10;
        }

        public final void g(Object obj) {
            this.nextParkedWorker = obj;
        }

        public final boolean h(b bVar) {
            b bVar2 = this.f23482c;
            boolean z10 = bVar2 == b.f23488a;
            if (z10) {
                a.f23470i.addAndGet(a.this, 4398046511104L);
            }
            if (bVar2 != bVar) {
                this.f23482c = bVar;
            }
            return z10;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r14v1, types: [T, gd.g, java.lang.Object] */
        /* JADX WARN: Type inference failed for: r7v14, types: [gd.g] */
        /* JADX WARN: Type inference failed for: r7v4 */
        /* JADX WARN: Type inference failed for: r7v5, types: [gd.g] */
        public final g i(int i10) {
            long j;
            T tC;
            long j10;
            long j11;
            T t10;
            AtomicLongFieldUpdater atomicLongFieldUpdater = a.f23470i;
            a aVar = a.this;
            int i11 = (int) (atomicLongFieldUpdater.get(aVar) & 2097151);
            Object obj = null;
            if (i11 < 2) {
                return null;
            }
            int iD = d(i11);
            int i12 = 0;
            long jMin = Long.MAX_VALUE;
            while (i12 < i11) {
                iD++;
                if (iD > i11) {
                    iD = 1;
                }
                C0233a c0233a = (C0233a) aVar.f23478g.b(iD);
                if (c0233a != null && c0233a != this) {
                    k kVar = c0233a.f23480a;
                    if (i10 != 3) {
                        kVar.getClass();
                        int i13 = k.f23513d.get(kVar);
                        int i14 = k.f23512c.get(kVar);
                        boolean z10 = i10 == 1;
                        while (true) {
                            if (i13 != i14) {
                                j = 0;
                                if (!z10 || k.f23514e.get(kVar) != 0) {
                                    int i15 = i13 + 1;
                                    tC = kVar.c(i13, z10);
                                    if (tC != 0) {
                                        break;
                                    }
                                    i13 = i15;
                                }
                            } else {
                                j = 0;
                            }
                            tC = obj;
                            break;
                        }
                    } else {
                        tC = kVar.b();
                        j = 0;
                    }
                    a0<g> a0Var = this.f23481b;
                    if (tC == 0) {
                        while (true) {
                            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = k.f23511b;
                            ?? r14 = (g) atomicReferenceFieldUpdater.get(kVar);
                            if (r14 == 0) {
                                j10 = -1;
                            } else {
                                j10 = -1;
                                if (((r14.f23500b.b() == 1 ? 1 : 2) & i10) != 0) {
                                    i.f23507f.getClass();
                                    k kVar2 = kVar;
                                    long jNanoTime = System.nanoTime() - r14.f23499a;
                                    long j12 = i.f23503b;
                                    if (jNanoTime < j12) {
                                        j11 = j12 - jNanoTime;
                                        t10 = 0;
                                        break;
                                    }
                                    do {
                                        t10 = 0;
                                        if (atomicReferenceFieldUpdater.compareAndSet(kVar2, r14, null)) {
                                            a0Var.f27018a = r14;
                                            j11 = -1;
                                            break;
                                        }
                                    } while (atomicReferenceFieldUpdater.get(kVar2) == r14);
                                    kVar = kVar2;
                                    obj = null;
                                }
                            }
                            j11 = -2;
                            t10 = obj;
                            break;
                        }
                    } else {
                        a0Var.f27018a = tC;
                        t10 = obj;
                        j11 = -1;
                        j10 = -1;
                    }
                    if (j11 == j10) {
                        g gVar = (g) a0Var.f27018a;
                        a0Var.f27018a = t10;
                        return gVar;
                    }
                    if (j11 > j) {
                        jMin = Math.min(jMin, j11);
                    }
                }
                i12++;
                obj = null;
            }
            if (jMin == Long.MAX_VALUE) {
                jMin = 0;
            }
            this.f23484e = jMin;
            return null;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public final void run() {
            long j;
            loop0: while (true) {
                boolean z10 = false;
                while (true) {
                    a aVar = a.this;
                    aVar.getClass();
                    if (a.j.get(aVar) == 0) {
                        b bVar = this.f23482c;
                        b bVar2 = b.f23492e;
                        if (bVar == bVar2) {
                            break loop0;
                        }
                        g gVarA = a(this.f23486g);
                        if (gVarA != null) {
                            this.f23484e = 0L;
                            b bVar3 = b.f23489b;
                            a aVar2 = a.this;
                            int iB = gVarA.f23500b.b();
                            this.f23483d = 0L;
                            if (this.f23482c == b.f23490c) {
                                this.f23482c = bVar3;
                            }
                            if (iB != 0 && h(bVar3) && !aVar2.m() && !aVar2.i(a.f23470i.get(aVar2))) {
                                aVar2.m();
                            }
                            aVar2.getClass();
                            try {
                                gVarA.run();
                            } catch (Throwable th2) {
                                Thread threadCurrentThread = Thread.currentThread();
                                threadCurrentThread.getUncaughtExceptionHandler().uncaughtException(threadCurrentThread, th2);
                            }
                            if (iB != 0) {
                                a.f23470i.addAndGet(aVar2, -2097152L);
                                if (this.f23482c == bVar2) {
                                    break;
                                }
                                this.f23482c = b.f23491d;
                                break;
                            }
                            break;
                        }
                        this.f23486g = false;
                        if (this.f23484e == 0) {
                            Object obj = this.nextParkedWorker;
                            z zVar = a.f23471k;
                            if (obj != zVar) {
                                f23479i.set(this, -1);
                                while (this.nextParkedWorker != a.f23471k) {
                                    AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = f23479i;
                                    if (atomicIntegerFieldUpdater.get(this) != -1) {
                                        break;
                                    }
                                    a aVar3 = a.this;
                                    aVar3.getClass();
                                    AtomicIntegerFieldUpdater atomicIntegerFieldUpdater2 = a.j;
                                    if (atomicIntegerFieldUpdater2.get(aVar3) != 0) {
                                        break;
                                    }
                                    b bVar4 = this.f23482c;
                                    b bVar5 = b.f23492e;
                                    if (bVar4 == bVar5) {
                                        break;
                                    }
                                    h(b.f23490c);
                                    Thread.interrupted();
                                    if (this.f23483d == 0) {
                                        j = 2097151;
                                        this.f23483d = System.nanoTime() + a.this.f23474c;
                                    } else {
                                        j = 2097151;
                                    }
                                    LockSupport.parkNanos(a.this.f23474c);
                                    if (System.nanoTime() - this.f23483d >= 0) {
                                        this.f23483d = 0L;
                                        a aVar4 = a.this;
                                        synchronized (aVar4.f23478g) {
                                            try {
                                                if (!(atomicIntegerFieldUpdater2.get(aVar4) != 0)) {
                                                    AtomicLongFieldUpdater atomicLongFieldUpdater = a.f23470i;
                                                    if (((int) (atomicLongFieldUpdater.get(aVar4) & j)) > aVar4.f23472a) {
                                                        if (atomicIntegerFieldUpdater.compareAndSet(this, -1, 1)) {
                                                            int i10 = this.indexInArray;
                                                            f(0);
                                                            aVar4.h(this, i10, 0);
                                                            int andDecrement = (int) (atomicLongFieldUpdater.getAndDecrement(aVar4) & j);
                                                            if (andDecrement != i10) {
                                                                C0233a c0233a = (C0233a) aVar4.f23478g.b(andDecrement);
                                                                aVar4.f23478g.c(i10, c0233a);
                                                                c0233a.f(i10);
                                                                aVar4.h(c0233a, andDecrement, i10);
                                                            }
                                                            aVar4.f23478g.c(andDecrement, null);
                                                            r rVar = r.f5602a;
                                                            this.f23482c = bVar5;
                                                        }
                                                    }
                                                }
                                            } catch (Throwable th3) {
                                                throw th3;
                                            }
                                        }
                                    }
                                }
                            } else {
                                a aVar5 = a.this;
                                aVar5.getClass();
                                if (this.nextParkedWorker == zVar) {
                                    AtomicLongFieldUpdater atomicLongFieldUpdater2 = a.f23469h;
                                    while (true) {
                                        long j10 = atomicLongFieldUpdater2.get(aVar5);
                                        int i11 = this.indexInArray;
                                        this.nextParkedWorker = aVar5.f23478g.b((int) (j10 & 2097151));
                                        a aVar6 = aVar5;
                                        if (a.f23469h.compareAndSet(aVar6, j10, ((j10 + 2097152) & (-2097152)) | ((long) i11))) {
                                            break;
                                        } else {
                                            aVar5 = aVar6;
                                        }
                                    }
                                }
                            }
                        } else {
                            if (z10) {
                                h(b.f23490c);
                                Thread.interrupted();
                                LockSupport.parkNanos(this.f23484e);
                                this.f23484e = 0L;
                                break;
                            }
                            z10 = true;
                        }
                    } else {
                        break loop0;
                    }
                }
            }
            h(b.f23492e);
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f23488a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f23489b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f23490c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final b f23491d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final b f23492e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final /* synthetic */ b[] f23493f;

        static {
            b bVar = new b("CPU_ACQUIRED", 0);
            f23488a = bVar;
            b bVar2 = new b("BLOCKING", 1);
            f23489b = bVar2;
            b bVar3 = new b("PARKING", 2);
            f23490c = bVar3;
            b bVar4 = new b("DORMANT", 3);
            f23491d = bVar4;
            b bVar5 = new b("TERMINATED", 4);
            f23492e = bVar5;
            f23493f = new b[]{bVar, bVar2, bVar3, bVar4, bVar5};
        }

        public b() {
            throw null;
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) f23493f.clone();
        }
    }

    public a(int i10, int i11, long j10, String str) {
        this.f23472a = i10;
        this.f23473b = i11;
        this.f23474c = j10;
        this.f23475d = str;
        if (i10 < 1) {
            throw new IllegalArgumentException(q.d(i10, "Core pool size ", " should be at least 1").toString());
        }
        if (i11 < i10) {
            throw new IllegalArgumentException(p.a(i11, "Max pool size ", i10, " should be greater than or equals to core pool size ").toString());
        }
        if (i11 > 2097150) {
            throw new IllegalArgumentException(q.d(i11, "Max pool size ", " should not exceed maximal supported number of threads 2097150").toString());
        }
        if (j10 <= 0) {
            throw new IllegalArgumentException(s.e("Idle worker keep alive time ", j10, " must be positive").toString());
        }
        this.f23476e = new d();
        this.f23477f = new d();
        this.f23478g = new v((i10 + 1) * 2);
        this.controlState$volatile = ((long) i10) << 42;
        this._isTerminated$volatile = 0;
    }

    public static /* synthetic */ void d(a aVar, Runnable runnable, int i10) {
        aVar.b(runnable, i.f23508g, (i10 & 4) == 0);
    }

    public final int a() {
        synchronized (this.f23478g) {
            try {
                if (j.get(this) != 0) {
                    return -1;
                }
                AtomicLongFieldUpdater atomicLongFieldUpdater = f23470i;
                long j10 = atomicLongFieldUpdater.get(this);
                int i10 = (int) (j10 & 2097151);
                int i11 = i10 - ((int) ((j10 & 4398044413952L) >> 21));
                if (i11 < 0) {
                    i11 = 0;
                }
                if (i11 >= this.f23472a) {
                    return 0;
                }
                if (i10 >= this.f23473b) {
                    return 0;
                }
                int i12 = ((int) (atomicLongFieldUpdater.get(this) & 2097151)) + 1;
                if (i12 <= 0 || this.f23478g.b(i12) != null) {
                    throw new IllegalArgumentException("Failed requirement.");
                }
                C0233a c0233a = new C0233a(i12);
                this.f23478g.c(i12, c0233a);
                if (i12 != ((int) (2097151 & atomicLongFieldUpdater.incrementAndGet(this)))) {
                    throw new IllegalArgumentException("Failed requirement.");
                }
                int i13 = i11 + 1;
                c0233a.start();
                return i13;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void b(Runnable runnable, com.unity3d.scar.adapter.common.a aVar, boolean z10) {
        g hVar;
        i.f23507f.getClass();
        long jNanoTime = System.nanoTime();
        if (runnable instanceof g) {
            hVar = (g) runnable;
            hVar.f23499a = jNanoTime;
            hVar.f23500b = aVar;
        } else {
            hVar = new h(runnable, jNanoTime, aVar);
        }
        boolean z11 = false;
        boolean z12 = hVar.f23500b.b() == 1;
        AtomicLongFieldUpdater atomicLongFieldUpdater = f23470i;
        long jAddAndGet = z12 ? atomicLongFieldUpdater.addAndGet(this, 2097152L) : 0L;
        Thread threadCurrentThread = Thread.currentThread();
        C0233a c0233a = threadCurrentThread instanceof C0233a ? (C0233a) threadCurrentThread : null;
        if (c0233a == null || !l.a(a.this, this)) {
            c0233a = null;
        }
        if (c0233a != null && c0233a.f23482c != b.f23492e && (hVar.f23500b.b() != 0 || c0233a.f23482c != b.f23489b)) {
            c0233a.f23486g = true;
            k kVar = c0233a.f23480a;
            if (z10) {
                hVar = kVar.a(hVar);
            } else {
                kVar.getClass();
                g gVar = (g) k.f23511b.getAndSet(kVar, hVar);
                hVar = gVar == null ? null : kVar.a(gVar);
            }
        }
        if (hVar != null) {
            if (!(hVar.f23500b.b() == 1 ? this.f23477f.a(hVar) : this.f23476e.a(hVar))) {
                throw new RejectedExecutionException(a0.a.c(new StringBuilder(), this.f23475d, " was terminated"));
            }
        }
        if (z10 && c0233a != null) {
            z11 = true;
        }
        if (z12) {
            if (z11 || m() || i(jAddAndGet)) {
                return;
            }
            m();
            return;
        }
        if (z11 || m() || i(atomicLongFieldUpdater.get(this))) {
            return;
        }
        m();
    }

    /* JADX WARN: Code duplicated, block: B:39:0x0087  */
    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws InterruptedException {
        int i10;
        g gVarA;
        if (j.compareAndSet(this, 0, 1)) {
            Thread threadCurrentThread = Thread.currentThread();
            C0233a c0233a = threadCurrentThread instanceof C0233a ? (C0233a) threadCurrentThread : null;
            if (c0233a == null || !l.a(a.this, this)) {
                c0233a = null;
            }
            synchronized (this.f23478g) {
                i10 = (int) (f23470i.get(this) & 2097151);
            }
            if (1 <= i10) {
                int i11 = 1;
                while (true) {
                    C0233a c0233a2 = (C0233a) this.f23478g.b(i11);
                    if (c0233a2 != c0233a) {
                        while (c0233a2.getState() != Thread.State.TERMINATED) {
                            LockSupport.unpark(c0233a2);
                            c0233a2.join(10000L);
                        }
                        k kVar = c0233a2.f23480a;
                        d dVar = this.f23477f;
                        kVar.getClass();
                        g gVar = (g) k.f23511b.getAndSet(kVar, null);
                        if (gVar != null) {
                            dVar.a(gVar);
                        }
                        while (true) {
                            g gVarB = kVar.b();
                            if (gVarB == null) {
                                break;
                            } else {
                                dVar.a(gVarB);
                            }
                        }
                    }
                    if (i11 == i10) {
                        break;
                    } else {
                        i11++;
                    }
                }
            }
            this.f23477f.b();
            this.f23476e.b();
            while (true) {
                if (c0233a != null) {
                    gVarA = c0233a.a(true);
                    if (gVarA == null) {
                        gVarA = (g) this.f23476e.d();
                        if (gVarA == null) {
                            break;
                            break;
                        }
                    }
                } else {
                    gVarA = (g) this.f23476e.d();
                    if (gVarA == null && (gVarA = (g) this.f23477f.d()) == null) {
                        break;
                    }
                }
                try {
                    gVarA.run();
                } catch (Throwable th2) {
                    Thread threadCurrentThread2 = Thread.currentThread();
                    threadCurrentThread2.getUncaughtExceptionHandler().uncaughtException(threadCurrentThread2, th2);
                }
            }
            if (c0233a != null) {
                c0233a.h(b.f23492e);
            }
            f23469h.set(this, 0L);
            f23470i.set(this, 0L);
        }
    }

    @Override // java.util.concurrent.Executor
    public final void execute(Runnable runnable) {
        d(this, runnable, 6);
    }

    public final void h(C0233a c0233a, int i10, int i11) {
        while (true) {
            long j10 = f23469h.get(this);
            int iB = (int) (2097151 & j10);
            long j11 = (2097152 + j10) & (-2097152);
            if (iB == i10) {
                if (i11 == 0) {
                    Object objC = c0233a.c();
                    while (true) {
                        if (objC == f23471k) {
                            iB = -1;
                            break;
                        }
                        if (objC == null) {
                            iB = 0;
                            break;
                        }
                        C0233a c0233a2 = (C0233a) objC;
                        iB = c0233a2.b();
                        if (iB != 0) {
                            break;
                        } else {
                            objC = c0233a2.c();
                        }
                    }
                } else {
                    iB = i11;
                }
            }
            if (iB >= 0) {
                if (f23469h.compareAndSet(this, j10, j11 | ((long) iB))) {
                    return;
                }
            }
        }
    }

    public final boolean i(long j10) {
        int i10 = ((int) (2097151 & j10)) - ((int) ((j10 & 4398044413952L) >> 21));
        if (i10 < 0) {
            i10 = 0;
        }
        int i11 = this.f23472a;
        if (i10 < i11) {
            int iA = a();
            if (iA == 1 && i11 > 1) {
                a();
            }
            if (iA > 0) {
                return true;
            }
        }
        return false;
    }

    public final boolean m() {
        z zVar;
        int iB;
        while (true) {
            long j10 = f23469h.get(this);
            C0233a c0233a = (C0233a) this.f23478g.b((int) (2097151 & j10));
            if (c0233a == null) {
                c0233a = null;
            } else {
                long j11 = (2097152 + j10) & (-2097152);
                Object objC = c0233a.c();
                while (true) {
                    zVar = f23471k;
                    if (objC == zVar) {
                        iB = -1;
                        break;
                    }
                    if (objC == null) {
                        iB = 0;
                        break;
                    }
                    C0233a c0233a2 = (C0233a) objC;
                    iB = c0233a2.b();
                    if (iB != 0) {
                        break;
                    }
                    objC = c0233a2.c();
                }
                if (iB >= 0) {
                    if (f23469h.compareAndSet(this, j10, ((long) iB) | j11)) {
                        c0233a.g(zVar);
                    } else {
                        continue;
                    }
                } else {
                    continue;
                }
            }
            if (c0233a == null) {
                return false;
            }
            if (C0233a.f23479i.compareAndSet(c0233a, -1, 0)) {
                LockSupport.unpark(c0233a);
                return true;
            }
        }
    }

    public final String toString() {
        ArrayList arrayList = new ArrayList();
        v<C0233a> vVar = this.f23478g;
        int iA = vVar.a();
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        int i13 = 0;
        int i14 = 0;
        for (int i15 = 1; i15 < iA; i15++) {
            C0233a c0233a = (C0233a) vVar.b(i15);
            if (c0233a != null) {
                k kVar = c0233a.f23480a;
                kVar.getClass();
                int i16 = k.f23511b.get(kVar) != null ? (k.f23512c.get(kVar) - k.f23513d.get(kVar)) + 1 : k.f23512c.get(kVar) - k.f23513d.get(kVar);
                int iOrdinal = c0233a.f23482c.ordinal();
                if (iOrdinal == 0) {
                    i10++;
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append(i16);
                    sb2.append('c');
                    arrayList.add(sb2.toString());
                } else if (iOrdinal == 1) {
                    i11++;
                    StringBuilder sb3 = new StringBuilder();
                    sb3.append(i16);
                    sb3.append('b');
                    arrayList.add(sb3.toString());
                } else if (iOrdinal == 2) {
                    i12++;
                } else if (iOrdinal == 3) {
                    i13++;
                    if (i16 > 0) {
                        StringBuilder sb4 = new StringBuilder();
                        sb4.append(i16);
                        sb4.append('d');
                        arrayList.add(sb4.toString());
                    }
                } else if (iOrdinal == 4) {
                    i14++;
                }
            }
        }
        long j10 = f23470i.get(this);
        StringBuilder sb5 = new StringBuilder();
        sb5.append(this.f23475d);
        sb5.append('@');
        sb5.append(g0.b(this));
        sb5.append("[Pool Size {core = ");
        int i17 = this.f23472a;
        sb5.append(i17);
        sb5.append(", max = ");
        sb5.append(this.f23473b);
        sb5.append("}, Worker States {CPU = ");
        sb5.append(i10);
        sb5.append(", blocking = ");
        sb5.append(i11);
        sb5.append(", parked = ");
        sb5.append(i12);
        sb5.append(", dormant = ");
        sb5.append(i13);
        sb5.append(", terminated = ");
        sb5.append(i14);
        sb5.append("}, running workers queues = ");
        sb5.append(arrayList);
        sb5.append(", global CPU queue size = ");
        sb5.append(this.f23476e.c());
        sb5.append(", global blocking queue size = ");
        sb5.append(this.f23477f.c());
        sb5.append(", Control State {created workers= ");
        sb5.append((int) (2097151 & j10));
        sb5.append(", blocking tasks = ");
        sb5.append((int) ((4398044413952L & j10) >> 21));
        sb5.append(", CPUs acquired = ");
        sb5.append(i17 - ((int) ((j10 & 9223367638808264704L) >> 42)));
        sb5.append("}]");
        return sb5.toString();
    }
}
