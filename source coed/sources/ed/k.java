package ed;

import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import zc.f2;
import zc.i0;
import zc.l0;
import zc.s0;

/* JADX INFO: loaded from: classes3.dex */
public final class k extends zc.y implements l0 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ AtomicIntegerFieldUpdater f22550f = AtomicIntegerFieldUpdater.newUpdater(k.class, "runningWorkers$volatile");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final zc.y f22551a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f22552b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ l0 f22553c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final o<Runnable> f22554d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f22555e;
    private volatile /* synthetic */ int runningWorkers$volatile;

    public final class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Runnable f22556a;

        public a(Runnable runnable) {
            this.f22556a = runnable;
        }

        @Override // java.lang.Runnable
        public final void run() {
            k kVar = k.this;
            zc.y yVar = kVar.f22551a;
            int i10 = 0;
            while (true) {
                try {
                    this.f22556a.run();
                } catch (Throwable th2) {
                    zc.a0.a(gc.g.f23466a, th2);
                }
                Runnable runnableT = kVar.T();
                if (runnableT == null) {
                    return;
                }
                this.f22556a = runnableT;
                i10++;
                if (i10 >= 16 && yVar.R()) {
                    yVar.P(kVar, this);
                    return;
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public k(zc.y yVar, int i10) {
        this.f22551a = yVar;
        this.f22552b = i10;
        l0 l0Var = yVar instanceof l0 ? (l0) yVar : null;
        this.f22553c = l0Var == null ? i0.f37512a : l0Var;
        this.f22554d = new o();
        this.f22555e = new Object();
    }

    @Override // zc.l0
    public final void D(long j, zc.i iVar) {
        this.f22553c.D(j, iVar);
    }

    @Override // zc.l0
    public final s0 F(long j, f2 f2Var, gc.f fVar) {
        return this.f22553c.F(j, f2Var, fVar);
    }

    @Override // zc.y
    public final void P(gc.f fVar, Runnable runnable) {
        Runnable runnableT;
        this.f22554d.a(runnable);
        if (f22550f.get(this) >= this.f22552b || !U() || (runnableT = T()) == null) {
            return;
        }
        this.f22551a.P(this, new a(runnableT));
    }

    @Override // zc.y
    public final void Q(gc.f fVar, Runnable runnable) {
        Runnable runnableT;
        this.f22554d.a(runnable);
        if (f22550f.get(this) >= this.f22552b || !U() || (runnableT = T()) == null) {
            return;
        }
        this.f22551a.Q(this, new a(runnableT));
    }

    @Override // zc.y
    public final zc.y S(int i10) {
        androidx.appcompat.widget.i.f(1);
        return 1 >= this.f22552b ? this : super.S(1);
    }

    public final Runnable T() {
        while (true) {
            Runnable runnable = (Runnable) this.f22554d.d();
            if (runnable != null) {
                return runnable;
            }
            synchronized (this.f22555e) {
                AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = f22550f;
                atomicIntegerFieldUpdater.decrementAndGet(this);
                if (this.f22554d.c() == 0) {
                    return null;
                }
                atomicIntegerFieldUpdater.incrementAndGet(this);
            }
        }
    }

    public final boolean U() {
        synchronized (this.f22555e) {
            AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = f22550f;
            if (atomicIntegerFieldUpdater.get(this) >= this.f22552b) {
                return false;
            }
            atomicIntegerFieldUpdater.incrementAndGet(this);
            return true;
        }
    }
}
