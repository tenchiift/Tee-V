package zc;

import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import java.util.concurrent.locks.LockSupport;

/* JADX INFO: loaded from: classes3.dex */
public abstract class x0 extends y0 implements l0 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f37571d = AtomicReferenceFieldUpdater.newUpdater(x0.class, Object.class, "_queue$volatile");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f37572e = AtomicReferenceFieldUpdater.newUpdater(x0.class, Object.class, "_delayed$volatile");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ AtomicIntegerFieldUpdater f37573f = AtomicIntegerFieldUpdater.newUpdater(x0.class, "_isCompleted$volatile");
    private volatile /* synthetic */ Object _delayed$volatile;
    private volatile /* synthetic */ int _isCompleted$volatile = 0;
    private volatile /* synthetic */ Object _queue$volatile;

    public final class a extends c {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final i f37574c;

        public a(long j, i iVar) {
            super(j);
            this.f37574c = iVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            this.f37574c.B(x0.this, cc.r.f5602a);
        }

        @Override // zc.x0.c
        public final String toString() {
            return super.toString() + this.f37574c;
        }
    }

    public static final class b extends c {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final f2 f37576c;

        public b(long j, f2 f2Var) {
            super(j);
            this.f37576c = f2Var;
        }

        @Override // java.lang.Runnable
        public final void run() {
            this.f37576c.run();
        }

        @Override // zc.x0.c
        public final String toString() {
            return super.toString() + this.f37576c;
        }
    }

    public static abstract class c implements Runnable, Comparable<c>, s0, ed.d0 {
        private volatile Object _heap;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f37577a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f37578b = -1;

        public c(long j) {
            this.f37577a = j;
        }

        @Override // ed.d0
        public final void a(d dVar) {
            if (this._heap == z0.f37583a) {
                throw new IllegalArgumentException("Failed requirement.");
            }
            this._heap = dVar;
        }

        public final ed.c0<?> c() {
            Object obj = this._heap;
            if (obj instanceof ed.c0) {
                return (ed.c0) obj;
            }
            return null;
        }

        @Override // java.lang.Comparable
        public final int compareTo(c cVar) {
            long j = this.f37577a - cVar.f37577a;
            if (j > 0) {
                return 1;
            }
            return j < 0 ? -1 : 0;
        }

        @Override // zc.s0
        public final void d() {
            synchronized (this) {
                try {
                    Object obj = this._heap;
                    ed.z zVar = z0.f37583a;
                    if (obj == zVar) {
                        return;
                    }
                    d dVar = obj instanceof d ? (d) obj : null;
                    if (dVar != null) {
                        dVar.c(this);
                    }
                    this._heap = zVar;
                    cc.r rVar = cc.r.f5602a;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        public final int e(long j, d dVar, x0 x0Var) {
            synchronized (this) {
                if (this._heap == z0.f37583a) {
                    return 2;
                }
                synchronized (dVar) {
                    try {
                        ed.d0[] d0VarArr = dVar.f22533a;
                        c cVar = (c) (d0VarArr != null ? d0VarArr[0] : null);
                        if (x0.f37573f.get(x0Var) != 0) {
                            return 1;
                        }
                        if (cVar == null) {
                            dVar.f37579c = j;
                        } else {
                            long j10 = cVar.f37577a;
                            if (j10 - j < 0) {
                                j = j10;
                            }
                            if (j - dVar.f37579c > 0) {
                                dVar.f37579c = j;
                            }
                        }
                        long j11 = this.f37577a;
                        long j12 = dVar.f37579c;
                        if (j11 - j12 < 0) {
                            this.f37577a = j12;
                        }
                        dVar.a(this);
                        return 0;
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            }
        }

        @Override // ed.d0
        public final void setIndex(int i10) {
            this.f37578b = i10;
        }

        public String toString() {
            return "Delayed[nanos=" + this.f37577a + ']';
        }
    }

    public static final class d extends ed.c0<c> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f37579c;
    }

    @Override // zc.l0
    public final void D(long j, i iVar) {
        long j10 = 0;
        if (j > 0) {
            j10 = j >= 9223372036854L ? Long.MAX_VALUE : 1000000 * j;
        }
        if (j10 < 4611686018427387903L) {
            long jNanoTime = System.nanoTime();
            a aVar = new a(j10 + jNanoTime, iVar);
            d0(jNanoTime, aVar);
            iVar.v(new t0(aVar));
        }
    }

    public s0 F(long j, f2 f2Var, gc.f fVar) {
        return i0.f37512a.F(j, f2Var, fVar);
    }

    @Override // zc.y
    public final void P(gc.f fVar, Runnable runnable) {
        a0(runnable);
    }

    @Override // zc.w0
    public final long W() {
        c cVar;
        ed.d0 d0VarD;
        if (!X()) {
            d dVar = (d) f37572e.get(this);
            Runnable runnable = null;
            if (dVar != null && ed.c0.f22532b.get(dVar) != 0) {
                long jNanoTime = System.nanoTime();
                do {
                    synchronized (dVar) {
                        try {
                            ed.d0[] d0VarArr = dVar.f22533a;
                            ed.d0 d0Var = d0VarArr != null ? d0VarArr[0] : null;
                            if (d0Var == null) {
                                d0VarD = null;
                            } else {
                                c cVar2 = (c) d0Var;
                                d0VarD = ((jNanoTime - cVar2.f37577a) > 0L ? 1 : ((jNanoTime - cVar2.f37577a) == 0L ? 0 : -1)) >= 0 ? b0(cVar2) : false ? dVar.d(0) : null;
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                } while (((c) d0VarD) != null);
            }
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37571d;
            loop1: while (true) {
                Object obj = atomicReferenceFieldUpdater.get(this);
                if (obj == null) {
                    break;
                }
                if (obj instanceof ed.p) {
                    ed.p pVar = (ed.p) obj;
                    Object objD = pVar.d();
                    if (objD != ed.p.f22567g) {
                        runnable = (Runnable) objD;
                        break;
                    }
                    ed.p pVarC = pVar.c();
                    while (!atomicReferenceFieldUpdater.compareAndSet(this, obj, pVarC) && atomicReferenceFieldUpdater.get(this) == obj) {
                    }
                } else {
                    if (obj == z0.f37584b) {
                        break;
                    }
                    do {
                        if (atomicReferenceFieldUpdater.compareAndSet(this, obj, null)) {
                            runnable = (Runnable) obj;
                            break loop1;
                        }
                    } while (atomicReferenceFieldUpdater.get(this) == obj);
                }
            }
            if (runnable != null) {
                runnable.run();
                return 0L;
            }
            dc.i<p0<?>> iVar = this.f37569c;
            if (((iVar == null || iVar.isEmpty()) ? Long.MAX_VALUE : 0L) != 0) {
                Object obj2 = f37571d.get(this);
                if (obj2 != null) {
                    if (obj2 instanceof ed.p) {
                        long j = ed.p.f22566f.get((ed.p) obj2);
                        if (((int) (1073741823 & j)) == ((int) ((j & 1152921503533105152L) >> 30))) {
                        }
                    } else if (obj2 == z0.f37584b) {
                        return Long.MAX_VALUE;
                    }
                }
                d dVar2 = (d) f37572e.get(this);
                if (dVar2 != null && (cVar = (c) dVar2.b()) != null) {
                    long jNanoTime2 = cVar.f37577a - System.nanoTime();
                    if (jNanoTime2 >= 0) {
                        return jNanoTime2;
                    }
                }
                return Long.MAX_VALUE;
            }
        }
        return 0L;
    }

    public void a0(Runnable runnable) {
        if (!b0(runnable)) {
            h0.f37502g.a0(runnable);
            return;
        }
        Thread threadY = Y();
        if (Thread.currentThread() != threadY) {
            LockSupport.unpark(threadY);
        }
    }

    public final boolean b0(Runnable runnable) {
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37571d;
            Object obj = atomicReferenceFieldUpdater.get(this);
            if (f37573f.get(this) != 0) {
                return false;
            }
            if (obj == null) {
                while (!atomicReferenceFieldUpdater.compareAndSet(this, null, runnable)) {
                    if (atomicReferenceFieldUpdater.get(this) != null) {
                    }
                }
                return true;
            }
            if (!(obj instanceof ed.p)) {
                if (obj == z0.f37584b) {
                    return false;
                }
                ed.p pVar = new ed.p(8, true);
                pVar.a((Runnable) obj);
                pVar.a(runnable);
                while (!atomicReferenceFieldUpdater.compareAndSet(this, obj, pVar)) {
                    if (atomicReferenceFieldUpdater.get(this) != obj) {
                    }
                }
                return true;
            }
            ed.p pVar2 = (ed.p) obj;
            int iA = pVar2.a(runnable);
            if (iA == 0) {
                return true;
            }
            if (iA == 1) {
                ed.p pVarC = pVar2.c();
                while (!atomicReferenceFieldUpdater.compareAndSet(this, obj, pVarC) && atomicReferenceFieldUpdater.get(this) == obj) {
                }
            } else if (iA == 2) {
                return false;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0027  */
    /* JADX WARN: Code duplicated, block: B:20:0x0030  */
    /* JADX WARN: Code duplicated, block: B:22:0x0034  */
    /* JADX WARN: Code duplicated, block: B:24:0x004d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:25:0x004e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:26:0x004f  */
    public final boolean c0() {
        Object obj;
        long j;
        dc.i<p0<?>> iVar = this.f37569c;
        if (iVar != null ? iVar.isEmpty() : true) {
            d dVar = (d) f37572e.get(this);
            if (dVar == null) {
                obj = f37571d.get(this);
                if (obj != null) {
                    if (obj instanceof ed.p) {
                        j = ed.p.f22566f.get((ed.p) obj);
                        if (((int) (1073741823 & j)) == ((int) ((j & 1152921503533105152L) >> 30))) {
                            return true;
                        }
                        return false;
                    }
                    if (obj == z0.f37584b) {
                    }
                }
                return true;
            }
            if (ed.c0.f22532b.get(dVar) == 0) {
                obj = f37571d.get(this);
                if (obj != null) {
                    if (obj instanceof ed.p) {
                        j = ed.p.f22566f.get((ed.p) obj);
                        if (((int) (1073741823 & j)) == ((int) ((j & 1152921503533105152L) >> 30))) {
                            return true;
                        }
                        return false;
                    }
                    if (obj == z0.f37584b) {
                    }
                }
                return true;
            }
        }
        return false;
    }

    public final void d0(long j, c cVar) {
        int iE;
        Thread threadY;
        int i10 = f37573f.get(this);
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37572e;
        if (i10 != 0) {
            iE = 1;
        } else {
            d dVar = (d) atomicReferenceFieldUpdater.get(this);
            if (dVar == null) {
                d dVar2 = new d();
                dVar2.f37579c = j;
                while (!atomicReferenceFieldUpdater.compareAndSet(this, null, dVar2) && atomicReferenceFieldUpdater.get(this) == null) {
                }
                dVar = (d) atomicReferenceFieldUpdater.get(this);
            }
            iE = cVar.e(j, dVar, this);
        }
        if (iE != 0) {
            if (iE == 1) {
                Z(j, cVar);
                return;
            } else {
                if (iE != 2) {
                    throw new IllegalStateException("unexpected result");
                }
                return;
            }
        }
        d dVar3 = (d) atomicReferenceFieldUpdater.get(this);
        if ((dVar3 != null ? (c) dVar3.b() : null) != cVar || Thread.currentThread() == (threadY = Y())) {
            return;
        }
        LockSupport.unpark(threadY);
    }

    @Override // zc.w0
    public void shutdown() {
        ed.d0 d0VarD;
        c2.f37478a.set(null);
        f37573f.set(this, 1);
        ed.z zVar = z0.f37584b;
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37571d;
        loop0: while (true) {
            Object obj = atomicReferenceFieldUpdater.get(this);
            if (obj == null) {
                do {
                    if (atomicReferenceFieldUpdater.compareAndSet(this, null, zVar)) {
                        break loop0;
                    }
                } while (atomicReferenceFieldUpdater.get(this) == null);
            } else if (obj instanceof ed.p) {
                ((ed.p) obj).b();
                break;
            } else {
                if (obj == zVar) {
                    break;
                }
                ed.p pVar = new ed.p(8, true);
                pVar.a((Runnable) obj);
                do {
                    if (atomicReferenceFieldUpdater.compareAndSet(this, obj, pVar)) {
                        break loop0;
                    }
                } while (atomicReferenceFieldUpdater.get(this) == obj);
            }
        }
        while (W() <= 0) {
        }
        long jNanoTime = System.nanoTime();
        while (true) {
            d dVar = (d) f37572e.get(this);
            if (dVar == null) {
                return;
            }
            synchronized (dVar) {
                d0VarD = ed.c0.f22532b.get(dVar) > 0 ? dVar.d(0) : null;
            }
            c cVar = (c) d0VarD;
            if (cVar == null) {
                return;
            } else {
                Z(jNanoTime, cVar);
            }
        }
    }
}
