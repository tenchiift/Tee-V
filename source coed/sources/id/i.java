package id;

import androidx.appcompat.view.menu.r;
import ed.x;
import ed.z;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import java.util.concurrent.atomic.AtomicLongFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceArray;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import pc.p;
import zc.k2;

/* JADX INFO: loaded from: classes3.dex */
public class i implements h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f24538c = AtomicReferenceFieldUpdater.newUpdater(i.class, Object.class, "head$volatile");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ AtomicLongFieldUpdater f24539d = AtomicLongFieldUpdater.newUpdater(i.class, "deqIdx$volatile");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f24540e = AtomicReferenceFieldUpdater.newUpdater(i.class, Object.class, "tail$volatile");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ AtomicLongFieldUpdater f24541f = AtomicLongFieldUpdater.newUpdater(i.class, "enqIdx$volatile");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final /* synthetic */ AtomicIntegerFieldUpdater f24542g = AtomicIntegerFieldUpdater.newUpdater(i.class, "_availablePermits$volatile");
    private volatile /* synthetic */ int _availablePermits$volatile;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f24543a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f24544b;
    private volatile /* synthetic */ long deqIdx$volatile;
    private volatile /* synthetic */ long enqIdx$volatile;
    private volatile /* synthetic */ Object head$volatile;
    private volatile /* synthetic */ Object tail$volatile;

    public /* synthetic */ class a extends kotlin.jvm.internal.k implements p<Long, m, m> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f24545a = new a(2, l.class, "createSegment", "createSegment(JLkotlinx/coroutines/sync/SemaphoreSegment;)Lkotlinx/coroutines/sync/SemaphoreSegment;", 1);

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            int i10 = l.f24548a;
            return new m(((Number) obj).longValue(), (m) obj2, 0);
        }
    }

    public i(int i10) {
        this.f24543a = i10;
        if (i10 <= 0) {
            throw new IllegalArgumentException(r.f(i10, "Semaphore should have at least 1 permit, but had ").toString());
        }
        if (i10 < 0) {
            throw new IllegalArgumentException(r.f(i10, "The number of acquired permits should be in 0..").toString());
        }
        m mVar = new m(0L, null, 2);
        this.head$volatile = mVar;
        this.tail$volatile = mVar;
        this._availablePermits$volatile = i10;
        this.f24544b = new j(this);
    }

    @Override // id.h
    public final Object a(z2.b.c cVar) {
        AtomicIntegerFieldUpdater atomicIntegerFieldUpdater;
        int andDecrement;
        int i10;
        do {
            atomicIntegerFieldUpdater = f24542g;
            andDecrement = atomicIntegerFieldUpdater.getAndDecrement(this);
            i10 = this.f24543a;
        } while (andDecrement > i10);
        if (andDecrement > 0) {
            return cc.r.f5602a;
        }
        zc.i iVarE = cc.f.e(androidx.appcompat.widget.i.n(cVar));
        try {
            if (!d(iVarE)) {
                while (true) {
                    int andDecrement2 = atomicIntegerFieldUpdater.getAndDecrement(this);
                    if (andDecrement2 <= i10) {
                        if (andDecrement2 > 0) {
                            iVarE.k(this.f24544b, cc.r.f5602a);
                            break;
                        }
                        if (d(iVarE)) {
                            break;
                        }
                    }
                }
            }
            Object objR = iVarE.r();
            hc.a aVar = hc.a.f23978a;
            if (objR != aVar) {
                objR = cc.r.f5602a;
            }
            return objR == aVar ? objR : cc.r.f5602a;
        } catch (Throwable th2) {
            iVarE.z();
            throw th2;
        }
    }

    public final boolean d(k2 k2Var) {
        Object objA;
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f24540e;
        m mVar = (m) atomicReferenceFieldUpdater.get(this);
        long andIncrement = f24541f.getAndIncrement(this);
        a aVar = a.f24545a;
        long j = andIncrement / ((long) l.f24553f);
        loop0: while (true) {
            objA = ed.c.a(mVar, j, aVar);
            if (!cc.f.g(objA)) {
                x xVarF = cc.f.f(objA);
                while (true) {
                    x xVar = (x) atomicReferenceFieldUpdater.get(this);
                    if (xVar.f22577c >= xVarF.f22577c) {
                        break loop0;
                    }
                    if (!xVarF.j()) {
                        break;
                    }
                    do {
                        if (atomicReferenceFieldUpdater.compareAndSet(this, xVar, xVarF)) {
                            if (!xVar.f()) {
                                break loop0;
                            }
                            xVar.e();
                            break loop0;
                        }
                    } while (atomicReferenceFieldUpdater.get(this) == xVar);
                    if (xVarF.f()) {
                        xVarF.e();
                    }
                }
            } else {
                break;
            }
        }
        m mVar2 = (m) cc.f.f(objA);
        AtomicReferenceArray atomicReferenceArray = mVar2.f24554e;
        int i10 = (int) (andIncrement % ((long) l.f24553f));
        while (!atomicReferenceArray.compareAndSet(i10, null, k2Var)) {
            if (atomicReferenceArray.get(i10) != null) {
                z zVar = l.f24549b;
                z zVar2 = l.f24550c;
                while (!atomicReferenceArray.compareAndSet(i10, zVar, zVar2)) {
                    if (atomicReferenceArray.get(i10) != zVar) {
                        return false;
                    }
                }
                ((zc.h) k2Var).k(this.f24544b, cc.r.f5602a);
                return true;
            }
        }
        k2Var.b(mVar2, i10);
        return true;
    }

    @Override // id.h
    public final void release() {
        int i10;
        Object objA;
        boolean zC;
        do {
            AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = f24542g;
            int andIncrement = atomicIntegerFieldUpdater.getAndIncrement(this);
            int i11 = this.f24543a;
            if (andIncrement >= i11) {
                do {
                    i10 = atomicIntegerFieldUpdater.get(this);
                    if (i10 <= i11) {
                        break;
                    }
                } while (!atomicIntegerFieldUpdater.compareAndSet(this, i10, i11));
                throw new IllegalStateException(("The number of released permits cannot be greater than " + i11).toString());
            }
            if (andIncrement >= 0) {
                return;
            }
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f24538c;
            m mVar = (m) atomicReferenceFieldUpdater.get(this);
            long andIncrement2 = f24539d.getAndIncrement(this);
            long j = andIncrement2 / ((long) l.f24553f);
            k kVar = k.f24547a;
            while (true) {
                objA = ed.c.a(mVar, j, kVar);
                if (!cc.f.g(objA)) {
                    x xVarF = cc.f.f(objA);
                    while (true) {
                        x xVar = (x) atomicReferenceFieldUpdater.get(this);
                        if (xVar.f22577c >= xVarF.f22577c) {
                            break;
                        }
                        if (!xVarF.j()) {
                            break;
                        }
                        do {
                            if (atomicReferenceFieldUpdater.compareAndSet(this, xVar, xVarF)) {
                                if (!xVar.f()) {
                                    break;
                                }
                                xVar.e();
                                break;
                            }
                        } while (atomicReferenceFieldUpdater.get(this) == xVar);
                        if (xVarF.f()) {
                            xVarF.e();
                        }
                    }
                } else {
                    break;
                }
            }
            m mVar2 = (m) cc.f.f(objA);
            mVar2.b();
            AtomicReferenceArray atomicReferenceArray = mVar2.f24554e;
            long j10 = mVar2.f22577c;
            zC = false;
            if (j10 <= j) {
                int i12 = (int) (andIncrement2 % ((long) l.f24553f));
                Object andSet = atomicReferenceArray.getAndSet(i12, l.f24549b);
                if (andSet == null) {
                    int i13 = l.f24548a;
                    int i14 = 0;
                    while (true) {
                        if (i14 >= i13) {
                            z zVar = l.f24549b;
                            z zVar2 = l.f24551d;
                            do {
                                if (atomicReferenceArray.compareAndSet(i12, zVar, zVar2)) {
                                    zC = true;
                                    break;
                                }
                            } while (atomicReferenceArray.get(i12) == zVar);
                            zC = !zC;
                            break;
                        }
                        if (atomicReferenceArray.get(i12) == l.f24550c) {
                            zC = true;
                            break;
                        }
                        i14++;
                    }
                } else if (andSet != l.f24552e) {
                    if (andSet instanceof zc.h) {
                        zc.h hVar = (zc.h) andSet;
                        z zVarL = hVar.l(this.f24544b, cc.r.f5602a);
                        if (zVarL != null) {
                            hVar.o(zVarL);
                            zC = true;
                            break;
                            break;
                        }
                    } else {
                        if (!(andSet instanceof hd.b)) {
                            throw new IllegalStateException(("unexpected: " + andSet).toString());
                        }
                        zC = ((hd.b) andSet).c(this, cc.r.f5602a);
                    }
                }
            }
        } while (!zC);
    }
}
