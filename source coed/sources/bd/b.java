package bd;

import com.google.android.gms.tasks.OnSuccessListener;
import ed.z;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.concurrent.CancellationException;
import java.util.concurrent.atomic.AtomicLongFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceArray;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import kotlin.jvm.internal.d0;
import zc.k2;

/* JADX INFO: loaded from: classes3.dex */
public class b<E> implements g<E> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ AtomicLongFieldUpdater f4605b = AtomicLongFieldUpdater.newUpdater(b.class, "sendersAndCloseStatus$volatile");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ AtomicLongFieldUpdater f4606c = AtomicLongFieldUpdater.newUpdater(b.class, "receivers$volatile");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ AtomicLongFieldUpdater f4607d = AtomicLongFieldUpdater.newUpdater(b.class, "bufferEnd$volatile");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ AtomicLongFieldUpdater f4608e = AtomicLongFieldUpdater.newUpdater(b.class, "completedExpandBuffersAndPauseFlag$volatile");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f4609f = AtomicReferenceFieldUpdater.newUpdater(b.class, Object.class, "sendSegment$volatile");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f4610g = AtomicReferenceFieldUpdater.newUpdater(b.class, Object.class, "receiveSegment$volatile");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f4611h = AtomicReferenceFieldUpdater.newUpdater(b.class, Object.class, "bufferEndSegment$volatile");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f4612i = AtomicReferenceFieldUpdater.newUpdater(b.class, Object.class, "_closeCause$volatile");
    public static final /* synthetic */ AtomicReferenceFieldUpdater j = AtomicReferenceFieldUpdater.newUpdater(b.class, Object.class, "closeHandler$volatile");
    private volatile /* synthetic */ Object _closeCause$volatile;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f4613a;
    private volatile /* synthetic */ long bufferEnd$volatile;
    private volatile /* synthetic */ Object bufferEndSegment$volatile;
    private volatile /* synthetic */ Object closeHandler$volatile;
    private volatile /* synthetic */ long completedExpandBuffersAndPauseFlag$volatile;
    private volatile /* synthetic */ Object receiveSegment$volatile;
    private volatile /* synthetic */ long receivers$volatile;
    private volatile /* synthetic */ Object sendSegment$volatile;
    private volatile /* synthetic */ long sendersAndCloseStatus$volatile;

    public final class a implements i<E>, k2 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Object f4614a = f.f4638p;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public zc.i<? super Boolean> f4615b;

        public a() {
        }

        @Override // bd.i
        public final Object a(cd.g gVar) throws Throwable {
            l<E> lVarQ;
            l<E> lVarQ2;
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = b.f4610g;
            b<E> bVar = b.this;
            l<E> lVar = (l) atomicReferenceFieldUpdater.get(bVar);
            while (!bVar.x()) {
                long andIncrement = b.f4606c.getAndIncrement(bVar);
                long j = f.f4625b;
                long j10 = andIncrement / j;
                int i10 = (int) (andIncrement % j);
                if (lVar.f22577c != j10) {
                    lVarQ = bVar.q(j10, lVar);
                    if (lVarQ == null) {
                        continue;
                    }
                } else {
                    lVarQ = lVar;
                }
                Object objH = bVar.H(lVarQ, i10, andIncrement, null);
                z zVar = f.f4635m;
                if (objH == zVar) {
                    throw new IllegalStateException("unreachable");
                }
                z zVar2 = f.f4637o;
                if (objH == zVar2) {
                    if (andIncrement < bVar.u()) {
                        lVarQ.b();
                    }
                    lVar = lVarQ;
                } else {
                    if (objH != f.f4636n) {
                        lVarQ.b();
                        this.f4614a = objH;
                        return Boolean.TRUE;
                    }
                    zc.i<? super Boolean> iVarE = cc.f.e(androidx.appcompat.widget.i.n(gVar));
                    try {
                        this.f4615b = iVarE;
                        try {
                            Object objH2 = bVar.H(lVarQ, i10, andIncrement, this);
                            if (objH2 != zVar) {
                                if (objH2 == zVar2) {
                                    if (andIncrement < bVar.u()) {
                                        lVarQ.b();
                                    }
                                    l<E> lVar2 = (l) b.f4610g.get(bVar);
                                    while (true) {
                                        if (bVar.x()) {
                                            zc.i<? super Boolean> iVar = this.f4615b;
                                            this.f4615b = null;
                                            this.f4614a = f.f4634l;
                                            Throwable thR = bVar.r();
                                            if (thR != null) {
                                                iVar.resumeWith(new cc.k.a(thR));
                                                break;
                                            }
                                            iVar.resumeWith(Boolean.FALSE);
                                            break;
                                        }
                                        long andIncrement2 = b.f4606c.getAndIncrement(bVar);
                                        long j11 = f.f4625b;
                                        long j12 = andIncrement2 / j11;
                                        int i11 = (int) (andIncrement2 % j11);
                                        if (lVar2.f22577c != j12) {
                                            lVarQ2 = bVar.q(j12, lVar2);
                                            if (lVarQ2 == null) {
                                            }
                                        } else {
                                            lVarQ2 = lVar2;
                                        }
                                        Object objH3 = bVar.H(lVarQ2, i11, andIncrement2, this);
                                        if (objH3 == f.f4635m) {
                                            b(lVarQ2, i11);
                                            break;
                                        }
                                        if (objH3 == f.f4637o) {
                                            if (andIncrement2 < bVar.u()) {
                                                lVarQ2.b();
                                            }
                                            lVar2 = lVarQ2;
                                        } else {
                                            if (objH3 == f.f4636n) {
                                                throw new IllegalStateException("unexpected");
                                            }
                                            lVarQ2.b();
                                            this.f4614a = objH3;
                                            this.f4615b = null;
                                        }
                                    }
                                } else {
                                    lVarQ.b();
                                    this.f4614a = objH2;
                                    this.f4615b = null;
                                }
                                iVarE.k(null, Boolean.TRUE);
                                break;
                            }
                            b(lVarQ, i10);
                            return iVarE.r();
                        } catch (Throwable th2) {
                            th = th2;
                            iVarE.z();
                            throw th;
                        }
                    } catch (Throwable th3) {
                        th = th3;
                    }
                }
            }
            this.f4614a = f.f4634l;
            Throwable thR2 = bVar.r();
            if (thR2 == null) {
                return Boolean.FALSE;
            }
            int i12 = ed.y.f22578a;
            throw thR2;
        }

        @Override // zc.k2
        public final void b(ed.x<?> xVar, int i10) {
            zc.i<? super Boolean> iVar = this.f4615b;
            if (iVar != null) {
                iVar.b(xVar, i10);
            }
        }

        @Override // bd.i
        public final E next() throws Throwable {
            E e10 = (E) this.f4614a;
            z zVar = f.f4638p;
            if (e10 == zVar) {
                throw new IllegalStateException("`hasNext()` has not been invoked");
            }
            this.f4614a = zVar;
            if (e10 != f.f4634l) {
                return e10;
            }
            AtomicLongFieldUpdater atomicLongFieldUpdater = b.f4605b;
            Throwable thS = b.this.s();
            int i10 = ed.y.f22578a;
            throw thS;
        }
    }

    /* JADX INFO: renamed from: bd.b$b, reason: collision with other inner class name */
    public static final class C0049b implements k2 {
    }

    public b(int i10) {
        long j10;
        this.f4613a = i10;
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.widget.q.d(i10, "Invalid channel capacity: ", ", should be >=0").toString());
        }
        l<Object> lVar = f.f4624a;
        if (i10 != 0) {
            j10 = i10 != Integer.MAX_VALUE ? i10 : Long.MAX_VALUE;
        } else {
            j10 = 0;
        }
        this.bufferEnd$volatile = j10;
        this.completedExpandBuffersAndPauseFlag$volatile = f4607d.get(this);
        l<Object> lVar2 = new l(0L, null, this, 3);
        this.sendSegment$volatile = lVar2;
        this.receiveSegment$volatile = lVar2;
        this.bufferEndSegment$volatile = z() ? f.f4624a : lVar2;
        this._closeCause$volatile = f.f4641s;
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0014  */
    public static Object C(b bVar, ic.c cVar) {
        c cVar2;
        l<E> lVar;
        if (cVar instanceof c) {
            cVar2 = (c) cVar;
            int i10 = cVar2.f4619c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                cVar2.f4619c = i10 - Integer.MIN_VALUE;
            } else {
                cVar2 = new c(bVar, cVar);
            }
        } else {
            cVar2 = new c(bVar, cVar);
        }
        c cVar3 = cVar2;
        Object obj = cVar3.f4617a;
        int i11 = cVar3.f4619c;
        if (i11 != 0) {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
            return ((k) obj).f4646a;
        }
        cc.l.a(obj);
        l<E> lVar2 = (l) f4610g.get(bVar);
        while (!bVar.x()) {
            long andIncrement = f4606c.getAndIncrement(bVar);
            long j10 = f.f4625b;
            long j11 = andIncrement / j10;
            int i12 = (int) (andIncrement % j10);
            if (lVar2.f22577c != j11) {
                l<E> lVarQ = bVar.q(j11, lVar2);
                if (lVarQ == null) {
                    continue;
                } else {
                    lVar = lVarQ;
                }
            } else {
                lVar = lVar2;
            }
            b bVar2 = bVar;
            Object objH = bVar2.H(lVar, i12, andIncrement, null);
            if (objH == f.f4635m) {
                throw new IllegalStateException("unexpected");
            }
            if (objH != f.f4637o) {
                if (objH != f.f4636n) {
                    lVar.b();
                    return objH;
                }
                cVar3.f4619c = 1;
                Object objD = bVar2.D(lVar, i12, andIncrement, cVar3);
                hc.a aVar = hc.a.f23978a;
                return objD == aVar ? aVar : objD;
            }
            if (andIncrement < bVar2.u()) {
                lVar.b();
            }
            lVar2 = lVar;
            bVar = bVar2;
        }
        return new k.a(bVar.r());
    }

    public static final l d(b bVar, long j10, l lVar) {
        Object objA;
        b bVar2;
        l<Object> lVar2 = f.f4624a;
        e eVar = e.f4623a;
        loop0: while (true) {
            objA = ed.c.a(lVar, j10, eVar);
            if (!cc.f.g(objA)) {
                ed.x xVarF = cc.f.f(objA);
                while (true) {
                    AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f4609f;
                    ed.x xVar = (ed.x) atomicReferenceFieldUpdater.get(bVar);
                    if (xVar.f22577c >= xVarF.f22577c) {
                        break loop0;
                    }
                    if (!xVarF.j()) {
                        break;
                    }
                    do {
                        if (atomicReferenceFieldUpdater.compareAndSet(bVar, xVar, xVarF)) {
                            if (!xVar.f()) {
                                break loop0;
                            }
                            xVar.e();
                            break loop0;
                        }
                    } while (atomicReferenceFieldUpdater.get(bVar) == xVar);
                    if (xVarF.f()) {
                        xVarF.e();
                    }
                }
            } else {
                break;
            }
        }
        boolean zG = cc.f.g(objA);
        AtomicLongFieldUpdater atomicLongFieldUpdater = f4606c;
        if (zG) {
            bVar.n();
            if (lVar.f22577c * ((long) f.f4625b) < atomicLongFieldUpdater.get(bVar)) {
                lVar.b();
                return null;
            }
        } else {
            l lVar3 = (l) cc.f.f(objA);
            long j11 = lVar3.f22577c;
            if (j11 <= j10) {
                return lVar3;
            }
            long j12 = ((long) f.f4625b) * j11;
            while (true) {
                long j13 = f4605b.get(bVar);
                long j14 = 1152921504606846975L & j13;
                if (j14 >= j12) {
                    bVar2 = bVar;
                    break;
                }
                bVar2 = bVar;
                if (f4605b.compareAndSet(bVar2, j13, (((long) ((int) (j13 >> 60))) << 60) + j14)) {
                    break;
                }
                bVar = bVar2;
            }
            if (j11 * ((long) f.f4625b) < atomicLongFieldUpdater.get(bVar2)) {
                lVar3.b();
            }
        }
        return null;
    }

    public static final void h(b bVar, Object obj, zc.i iVar) {
        iVar.resumeWith(new cc.k.a(bVar.t()));
    }

    public static final int i(b bVar, l lVar, int i10, Object obj, long j10, Object obj2, boolean z10) {
        lVar.n(i10, obj);
        if (z10) {
            return bVar.I(lVar, i10, obj, j10, obj2, z10);
        }
        Object objL = lVar.l(i10);
        if (objL == null) {
            if (bVar.k(j10)) {
                if (lVar.k(i10, null, f.f4627d)) {
                    return 1;
                }
            } else {
                if (obj2 == null) {
                    return 3;
                }
                if (lVar.k(i10, null, obj2)) {
                    return 2;
                }
            }
        } else if (objL instanceof k2) {
            lVar.n(i10, null);
            if (bVar.F(objL, obj)) {
                lVar.o(i10, f.f4632i);
                return 0;
            }
            z zVar = f.f4633k;
            if (lVar.f4649f.getAndSet((i10 * 2) + 1, zVar) == zVar) {
                return 5;
            }
            lVar.m(i10, true);
            return 5;
        }
        return bVar.I(lVar, i10, obj, j10, obj2, z10);
    }

    public static void v(b bVar) {
        AtomicLongFieldUpdater atomicLongFieldUpdater = f4608e;
        if ((atomicLongFieldUpdater.addAndGet(bVar, 1L) & 4611686018427387904L) != 0) {
            while ((atomicLongFieldUpdater.get(bVar) & 4611686018427387904L) != 0) {
            }
        }
    }

    public final void A(long j10, l<E> lVar) {
        l<E> lVar2;
        l<E> lVar3;
        while (lVar.f22577c < j10 && (lVar3 = (l) lVar.c()) != null) {
            lVar = lVar3;
        }
        while (true) {
            if (!lVar.d() || (lVar2 = (l) lVar.c()) == null) {
                while (true) {
                    AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f4611h;
                    ed.x xVar = (ed.x) atomicReferenceFieldUpdater.get(this);
                    if (xVar.f22577c >= lVar.f22577c) {
                        return;
                    }
                    if (!lVar.j()) {
                        break;
                    }
                    do {
                        if (atomicReferenceFieldUpdater.compareAndSet(this, xVar, lVar)) {
                            if (xVar.f()) {
                                xVar.e();
                                return;
                            }
                            return;
                        }
                    } while (atomicReferenceFieldUpdater.get(this) == xVar);
                    if (lVar.f()) {
                        lVar.e();
                    }
                }
            } else {
                lVar = lVar2;
            }
        }
    }

    public final Object B(gc.d dVar, Object obj) {
        zc.i iVar = new zc.i(1, androidx.appcompat.widget.i.n(dVar));
        iVar.s();
        iVar.resumeWith(new cc.k.a(t()));
        Object objR = iVar.r();
        return objR == hc.a.f23978a ? objR : cc.r.f5602a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0015  */
    public final Object D(l lVar, int i10, long j10, ic.c cVar) {
        d dVar;
        l<E> lVar2;
        if (cVar instanceof d) {
            dVar = (d) cVar;
            int i11 = dVar.f4622c;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                dVar.f4622c = i11 - Integer.MIN_VALUE;
            } else {
                dVar = new d(this, cVar);
            }
        } else {
            dVar = new d(this, cVar);
        }
        Object objR = dVar.f4620a;
        int i12 = dVar.f4622c;
        if (i12 == 0) {
            cc.l.a(objR);
            dVar.f4622c = 1;
            zc.i iVarE = cc.f.e(androidx.appcompat.widget.i.n(dVar));
            try {
                v vVar = new v(iVarE);
                Object objH = H(lVar, i10, j10, vVar);
                if (objH == f.f4635m) {
                    vVar.b(lVar, i10);
                } else if (objH == f.f4637o) {
                    if (j10 < u()) {
                        lVar.b();
                    }
                    l<E> lVar3 = (l) f4610g.get(this);
                    while (true) {
                        if (x()) {
                            iVarE.resumeWith(new k(new k.a(r())));
                            break;
                        }
                        long andIncrement = f4606c.getAndIncrement(this);
                        long j11 = f.f4625b;
                        long j12 = andIncrement / j11;
                        int i13 = (int) (andIncrement % j11);
                        if (lVar3.f22577c != j12) {
                            l<E> lVarQ = q(j12, lVar3);
                            if (lVarQ != null) {
                                lVar2 = lVarQ;
                            }
                        } else {
                            lVar2 = lVar3;
                        }
                        Object objH2 = H(lVar2, i13, andIncrement, vVar);
                        l<E> lVar4 = lVar2;
                        if (objH2 == f.f4635m) {
                            vVar.b(lVar4, i13);
                            break;
                        }
                        if (objH2 != f.f4637o) {
                            if (objH2 == f.f4636n) {
                                throw new IllegalStateException("unexpected");
                            }
                            lVar4.b();
                            iVarE.k(null, new k(objH2));
                            break;
                        }
                        if (andIncrement < u()) {
                            lVar4.b();
                        }
                        lVar3 = lVar4;
                    }
                } else {
                    lVar.b();
                    iVarE.k(null, new k(objH));
                }
                objR = iVarE.r();
                hc.a aVar = hc.a.f23978a;
                if (objR == aVar) {
                    return aVar;
                }
            } catch (Throwable th2) {
                iVarE.z();
                throw th2;
            }
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(objR);
        }
        return ((k) objR).f4646a;
    }

    public final void E(k2 k2Var, boolean z10) {
        if (k2Var instanceof C0049b) {
            throw null;
        }
        if (k2Var instanceof zc.h) {
            ((gc.d) k2Var).resumeWith(new cc.k.a(z10 ? s() : t()));
            return;
        }
        if (k2Var instanceof v) {
            ((v) k2Var).f4660a.resumeWith(new k(new k.a(r())));
            return;
        }
        if (!(k2Var instanceof a)) {
            if (k2Var instanceof hd.b) {
                ((hd.b) k2Var).c(this, f.f4634l);
                return;
            } else {
                throw new IllegalStateException(("Unexpected waiter: " + k2Var).toString());
            }
        }
        a aVar = (a) k2Var;
        zc.i<? super Boolean> iVar = aVar.f4615b;
        aVar.f4615b = null;
        aVar.f4614a = f.f4634l;
        Throwable thR = b.this.r();
        if (thR == null) {
            iVar.resumeWith(Boolean.FALSE);
        } else {
            iVar.resumeWith(new cc.k.a(thR));
        }
    }

    public final boolean F(Object obj, E e10) {
        if (obj instanceof hd.b) {
            return ((hd.b) obj).c(this, e10);
        }
        if (obj instanceof v) {
            return f.a(((v) obj).f4660a, new k(e10), null);
        }
        if (obj instanceof a) {
            a aVar = (a) obj;
            zc.i<? super Boolean> iVar = aVar.f4615b;
            aVar.f4615b = null;
            aVar.f4614a = e10;
            return f.a(iVar, Boolean.TRUE, null);
        }
        if (obj instanceof zc.h) {
            return f.a((zc.h) obj, e10, null);
        }
        throw new IllegalStateException(("Unexpected receiver type: " + obj).toString());
    }

    public final boolean G(Object obj, l<E> lVar, int i10) {
        hd.d dVar;
        if (obj instanceof zc.h) {
            return f.a((zc.h) obj, cc.r.f5602a, null);
        }
        if (!(obj instanceof hd.b)) {
            if (obj instanceof C0049b) {
                f.a(null, Boolean.TRUE, null);
                throw null;
            }
            throw new IllegalStateException(("Unexpected waiter: " + obj).toString());
        }
        cc.r rVar = cc.r.f5602a;
        int iD = ((hd.a) obj).d(this);
        hd.d dVar2 = hd.d.f23992a;
        hd.d dVar3 = hd.d.f23993b;
        if (iD == 0) {
            dVar = dVar2;
        } else if (iD == 1) {
            dVar = dVar3;
        } else if (iD == 2) {
            dVar = hd.d.f23994c;
        } else {
            if (iD != 3) {
                throw new IllegalStateException(("Unexpected internal result: " + iD).toString());
            }
            dVar = hd.d.f23995d;
        }
        if (dVar == dVar3) {
            lVar.n(i10, null);
        }
        return dVar == dVar2;
    }

    public final Object H(l<E> lVar, int i10, long j10, Object obj) {
        Object objL = lVar.l(i10);
        AtomicReferenceArray atomicReferenceArray = lVar.f4649f;
        AtomicLongFieldUpdater atomicLongFieldUpdater = f4605b;
        if (objL == null) {
            if (j10 >= (atomicLongFieldUpdater.get(this) & 1152921504606846975L)) {
                if (obj == null) {
                    return f.f4636n;
                }
                if (lVar.k(i10, objL, obj)) {
                    p();
                    return f.f4635m;
                }
            }
        } else if (objL == f.f4627d && lVar.k(i10, objL, f.f4632i)) {
            p();
            Object obj2 = atomicReferenceArray.get(i10 * 2);
            lVar.n(i10, null);
            return obj2;
        }
        while (true) {
            Object objL2 = lVar.l(i10);
            if (objL2 == null || objL2 == f.f4628e) {
                if (j10 < (atomicLongFieldUpdater.get(this) & 1152921504606846975L)) {
                    if (lVar.k(i10, objL2, f.f4631h)) {
                        p();
                        return f.f4637o;
                    }
                } else {
                    if (obj == null) {
                        return f.f4636n;
                    }
                    if (lVar.k(i10, objL2, obj)) {
                        p();
                        return f.f4635m;
                    }
                }
            } else {
                if (objL2 != f.f4627d) {
                    z zVar = f.j;
                    if (objL2 != zVar && objL2 != f.f4631h) {
                        if (objL2 == f.f4634l) {
                            p();
                            return f.f4637o;
                        }
                        if (objL2 != f.f4630g && lVar.k(i10, objL2, f.f4629f)) {
                            boolean z10 = objL2 instanceof y;
                            if (z10) {
                                objL2 = ((y) objL2).f4661a;
                            }
                            if (G(objL2, lVar, i10)) {
                                lVar.o(i10, f.f4632i);
                                p();
                                Object obj3 = atomicReferenceArray.get(i10 * 2);
                                lVar.n(i10, null);
                                return obj3;
                            }
                            lVar.o(i10, zVar);
                            lVar.i();
                            if (z10) {
                                p();
                            }
                            return f.f4637o;
                        }
                    }
                    return f.f4637o;
                }
                if (lVar.k(i10, objL2, f.f4632i)) {
                    p();
                    Object obj4 = atomicReferenceArray.get(i10 * 2);
                    lVar.n(i10, null);
                    return obj4;
                }
            }
        }
    }

    public final int I(l<E> lVar, int i10, E e10, long j10, Object obj, boolean z10) {
        while (true) {
            Object objL = lVar.l(i10);
            if (objL == null) {
                if (!k(j10) || z10) {
                    if (z10) {
                        if (lVar.k(i10, null, f.j)) {
                            lVar.i();
                            return 4;
                        }
                    } else {
                        if (obj == null) {
                            return 3;
                        }
                        if (lVar.k(i10, null, obj)) {
                            return 2;
                        }
                    }
                } else if (lVar.k(i10, null, f.f4627d)) {
                    break;
                }
            } else {
                if (objL != f.f4628e) {
                    z zVar = f.f4633k;
                    if (objL == zVar) {
                        lVar.n(i10, null);
                        return 5;
                    }
                    if (objL == f.f4631h) {
                        lVar.n(i10, null);
                        return 5;
                    }
                    if (objL == f.f4634l) {
                        lVar.n(i10, null);
                        n();
                        return 4;
                    }
                    lVar.n(i10, null);
                    if (objL instanceof y) {
                        objL = ((y) objL).f4661a;
                    }
                    if (F(objL, e10)) {
                        lVar.o(i10, f.f4632i);
                        return 0;
                    }
                    if (lVar.f4649f.getAndSet((i10 * 2) + 1, zVar) != zVar) {
                        lVar.m(i10, true);
                    }
                    return 5;
                }
                if (lVar.k(i10, objL, f.f4627d)) {
                    break;
                }
            }
        }
        return 1;
    }

    public final void J(long j10) {
        AtomicLongFieldUpdater atomicLongFieldUpdater;
        b<E> bVar = this;
        if (bVar.z()) {
            return;
        }
        while (true) {
            atomicLongFieldUpdater = f4607d;
            if (atomicLongFieldUpdater.get(bVar) > j10) {
                break;
            } else {
                bVar = this;
            }
        }
        int i10 = f.f4626c;
        int i11 = 0;
        while (true) {
            AtomicLongFieldUpdater atomicLongFieldUpdater2 = f4608e;
            if (i11 < i10) {
                long j11 = atomicLongFieldUpdater.get(bVar);
                if (j11 == (4611686018427387903L & atomicLongFieldUpdater2.get(bVar)) && j11 == atomicLongFieldUpdater.get(bVar)) {
                    return;
                } else {
                    i11++;
                }
            } else {
                while (true) {
                    long j12 = atomicLongFieldUpdater2.get(bVar);
                    if (atomicLongFieldUpdater2.compareAndSet(bVar, j12, (j12 & 4611686018427387903L) + 4611686018427387904L)) {
                        break;
                    } else {
                        bVar = this;
                    }
                }
                while (true) {
                    long j13 = atomicLongFieldUpdater.get(bVar);
                    long j14 = atomicLongFieldUpdater2.get(bVar);
                    long j15 = j14 & 4611686018427387903L;
                    boolean z10 = (j14 & 4611686018427387904L) != 0;
                    if (j13 == j15 && j13 == atomicLongFieldUpdater.get(bVar)) {
                        break;
                    }
                    if (z10) {
                        bVar = this;
                    } else {
                        bVar = this;
                        atomicLongFieldUpdater2.compareAndSet(bVar, j14, 4611686018427387904L + j15);
                    }
                }
                while (true) {
                    long j16 = atomicLongFieldUpdater2.get(bVar);
                    if (atomicLongFieldUpdater2.compareAndSet(bVar, j16, j16 & 4611686018427387903L)) {
                        return;
                    } else {
                        bVar = this;
                    }
                }
            }
        }
    }

    @Override // bd.w
    public final void a(CancellationException cancellationException) {
        if (cancellationException == null) {
            cancellationException = new CancellationException("Channel was cancelled");
        }
        l(cancellationException, true);
    }

    /* JADX WARN: Code duplicated, block: B:113:0x011d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:114:0x0117 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:115:0x010b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:116:0x0103 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:117:0x00f5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:51:0x00e1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:52:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:54:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:56:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:58:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:60:0x00ef  */
    /* JADX WARN: Code duplicated, block: B:61:0x00f0 A[Catch: all -> 0x00c4, TryCatch #0 {all -> 0x00c4, blocks: (B:31:0x007e, B:38:0x008f, B:39:0x0098, B:41:0x00b7, B:44:0x00bf, B:49:0x00d1, B:61:0x00f0, B:63:0x00f5, B:65:0x00ff, B:66:0x0103, B:67:0x010a, B:69:0x010d, B:70:0x0111, B:72:0x011d, B:73:0x0121, B:74:0x0127, B:75:0x0128, B:77:0x0131, B:78:0x0135, B:71:0x0117, B:79:0x013a), top: B:97:0x007e }] */
    /* JADX WARN: Code duplicated, block: B:65:0x00ff A[Catch: all -> 0x00c4, TryCatch #0 {all -> 0x00c4, blocks: (B:31:0x007e, B:38:0x008f, B:39:0x0098, B:41:0x00b7, B:44:0x00bf, B:49:0x00d1, B:61:0x00f0, B:63:0x00f5, B:65:0x00ff, B:66:0x0103, B:67:0x010a, B:69:0x010d, B:70:0x0111, B:72:0x011d, B:73:0x0121, B:74:0x0127, B:75:0x0128, B:77:0x0131, B:78:0x0135, B:71:0x0117, B:79:0x013a), top: B:97:0x007e }] */
    /* JADX WARN: Code duplicated, block: B:69:0x010d A[Catch: all -> 0x00c4, TryCatch #0 {all -> 0x00c4, blocks: (B:31:0x007e, B:38:0x008f, B:39:0x0098, B:41:0x00b7, B:44:0x00bf, B:49:0x00d1, B:61:0x00f0, B:63:0x00f5, B:65:0x00ff, B:66:0x0103, B:67:0x010a, B:69:0x010d, B:70:0x0111, B:72:0x011d, B:73:0x0121, B:74:0x0127, B:75:0x0128, B:77:0x0131, B:78:0x0135, B:71:0x0117, B:79:0x013a), top: B:97:0x007e }] */
    /* JADX WARN: Code duplicated, block: B:70:0x0111 A[Catch: all -> 0x00c4, EDGE_INSN: B:70:0x0111->B:81:0x013e BREAK  A[LOOP:1: B:39:0x0098->B:47:0x00c7], TryCatch #0 {all -> 0x00c4, blocks: (B:31:0x007e, B:38:0x008f, B:39:0x0098, B:41:0x00b7, B:44:0x00bf, B:49:0x00d1, B:61:0x00f0, B:63:0x00f5, B:65:0x00ff, B:66:0x0103, B:67:0x010a, B:69:0x010d, B:70:0x0111, B:72:0x011d, B:73:0x0121, B:74:0x0127, B:75:0x0128, B:77:0x0131, B:78:0x0135, B:71:0x0117, B:79:0x013a), top: B:97:0x007e }] */
    /* JADX WARN: Code duplicated, block: B:84:0x0145  */
    /* JADX WARN: Code duplicated, block: B:86:0x0149 A[RETURN] */
    @Override // bd.x
    public Object b(gc.d dVar, Object obj) {
        Object objR;
        l lVar;
        int i10;
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f4609f;
        l lVar2 = (l) atomicReferenceFieldUpdater.get(this);
        while (true) {
            AtomicLongFieldUpdater atomicLongFieldUpdater = f4605b;
            long andIncrement = atomicLongFieldUpdater.getAndIncrement(this);
            long j10 = andIncrement & 1152921504606846975L;
            boolean zW = w(andIncrement, false);
            int i11 = f.f4625b;
            long j11 = i11;
            long j12 = j10 / j11;
            int i12 = (int) (j10 % j11);
            long j13 = lVar2.f22577c;
            hc.a aVar = hc.a.f23978a;
            if (j13 != j12) {
                l lVarD = d(this, j12, lVar2);
                if (lVarD != null) {
                    lVar2 = lVarD;
                } else if (zW) {
                    Object objB = B(dVar, obj);
                    if (objB != aVar) {
                        break;
                    }
                    return objB;
                }
            }
            int i13 = i(this, lVar2, i12, obj, j10, null, zW);
            if (i13 == 0) {
                lVar2.b();
                break;
            }
            if (i13 != 1) {
                if (i13 == 2) {
                    if (!zW) {
                        break;
                    }
                    lVar2.i();
                    Object objB2 = B(dVar, obj);
                    if (objB2 != aVar) {
                        break;
                    }
                    return objB2;
                }
                AtomicLongFieldUpdater atomicLongFieldUpdater2 = f4606c;
                if (i13 == 3) {
                    zc.i iVarE = cc.f.e(androidx.appcompat.widget.i.n(dVar));
                    try {
                        int i14 = i(this, lVar2, i12, obj, j10, iVarE, false);
                        if (i14 != 0) {
                            if (i14 != 1) {
                                if (i14 != 2) {
                                    if (i14 != 4) {
                                        String str = "unexpected";
                                        if (i14 != 5) {
                                            throw new IllegalStateException("unexpected");
                                        }
                                        lVar2.b();
                                        l lVar3 = (l) atomicReferenceFieldUpdater.get(this);
                                        while (true) {
                                            long andIncrement2 = atomicLongFieldUpdater.getAndIncrement(this);
                                            long j14 = andIncrement2 & 1152921504606846975L;
                                            boolean zW2 = w(andIncrement2, false);
                                            int i15 = f.f4625b;
                                            AtomicLongFieldUpdater atomicLongFieldUpdater3 = atomicLongFieldUpdater;
                                            long j15 = i15;
                                            String str2 = str;
                                            long j16 = j14 / j15;
                                            int i16 = (int) (j14 % j15);
                                            AtomicLongFieldUpdater atomicLongFieldUpdater4 = atomicLongFieldUpdater2;
                                            if (lVar3.f22577c == j16) {
                                                lVar = lVar3;
                                                i10 = i(this, lVar, i16, obj, j14, iVarE, zW2);
                                                if (i10 != 0) {
                                                    lVar.b();
                                                } else if (i10 != 1) {
                                                    if (i10 != 2) {
                                                        if (zW2) {
                                                            iVarE.b(lVar, i16 + i15);
                                                            break;
                                                        }
                                                        lVar.i();
                                                    } else {
                                                        if (i10 != 3) {
                                                            throw new IllegalStateException(str2);
                                                        }
                                                        if (i10 != 4) {
                                                            if (i10 != 5) {
                                                                lVar.b();
                                                            }
                                                            lVar3 = lVar;
                                                            atomicLongFieldUpdater = atomicLongFieldUpdater3;
                                                            str = str2;
                                                            atomicLongFieldUpdater2 = atomicLongFieldUpdater4;
                                                        } else if (j14 < atomicLongFieldUpdater4.get(this)) {
                                                            lVar.b();
                                                        }
                                                    }
                                                }
                                            } else {
                                                l lVarD2 = d(this, j16, lVar3);
                                                if (lVarD2 != null) {
                                                    lVar3 = lVarD2;
                                                    lVar = lVar3;
                                                    i10 = i(this, lVar, i16, obj, j14, iVarE, zW2);
                                                    if (i10 != 0) {
                                                        lVar.b();
                                                    } else if (i10 != 1) {
                                                        if (i10 != 2) {
                                                            if (zW2) {
                                                                iVarE.b(lVar, i16 + i15);
                                                                break;
                                                            }
                                                            lVar.i();
                                                        } else {
                                                            if (i10 != 3) {
                                                                throw new IllegalStateException(str2);
                                                            }
                                                            if (i10 != 4) {
                                                                if (i10 != 5) {
                                                                    lVar.b();
                                                                }
                                                                lVar3 = lVar;
                                                                atomicLongFieldUpdater = atomicLongFieldUpdater3;
                                                                str = str2;
                                                                atomicLongFieldUpdater2 = atomicLongFieldUpdater4;
                                                            } else if (j14 < atomicLongFieldUpdater4.get(this)) {
                                                                lVar.b();
                                                            }
                                                        }
                                                    }
                                                } else if (!zW2) {
                                                    atomicLongFieldUpdater = atomicLongFieldUpdater3;
                                                    str = str2;
                                                    atomicLongFieldUpdater2 = atomicLongFieldUpdater4;
                                                }
                                            }
                                        }
                                    } else if (j10 < atomicLongFieldUpdater2.get(this)) {
                                        lVar2.b();
                                    }
                                    h(this, obj, iVarE);
                                    break;
                                } else {
                                    iVarE.b(lVar2, i12 + i11);
                                }
                            }
                            objR = iVarE.r();
                            if (objR != aVar) {
                                objR = cc.r.f5602a;
                            }
                            if (objR == aVar) {
                                break;
                            }
                            return objR;
                        }
                        lVar2.b();
                        iVarE.resumeWith(cc.r.f5602a);
                        objR = iVarE.r();
                        if (objR != aVar) {
                            objR = cc.r.f5602a;
                        }
                        if (objR == aVar) {
                            break;
                        }
                        return objR;
                    } catch (Throwable th2) {
                        iVarE.z();
                        throw th2;
                    }
                }
                if (i13 == 4) {
                    if (j10 < atomicLongFieldUpdater2.get(this)) {
                        lVar2.b();
                    }
                    Object objB3 = B(dVar, obj);
                    if (objB3 != aVar) {
                        break;
                    }
                    return objB3;
                }
                if (i13 == 5) {
                    lVar2.b();
                }
            } else {
                break;
            }
        }
        return cc.r.f5602a;
    }

    @Override // bd.x
    public final void c(r rVar) {
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater;
        do {
            atomicReferenceFieldUpdater = j;
            if (atomicReferenceFieldUpdater.compareAndSet(this, null, rVar)) {
                return;
            }
        } while (atomicReferenceFieldUpdater.get(this) == null);
        while (true) {
            Object obj = atomicReferenceFieldUpdater.get(this);
            z zVar = f.f4639q;
            if (obj != zVar) {
                if (obj == f.f4640r) {
                    throw new IllegalStateException("Another handler was already registered and successfully invoked");
                }
                throw new IllegalStateException(("Another handler is already registered: " + obj).toString());
            }
            z zVar2 = f.f4640r;
            do {
                if (atomicReferenceFieldUpdater.compareAndSet(this, zVar, zVar2)) {
                    rVar.invoke(r());
                    return;
                }
            } while (atomicReferenceFieldUpdater.get(this) == zVar);
        }
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0066  */
    /* JADX WARN: Code duplicated, block: B:23:0x0069  */
    /* JADX WARN: Code duplicated, block: B:25:0x006c  */
    /* JADX WARN: Code duplicated, block: B:27:0x006f  */
    /* JADX WARN: Code duplicated, block: B:29:0x0072  */
    /* JADX WARN: Code duplicated, block: B:32:0x0076  */
    /* JADX WARN: Code duplicated, block: B:35:0x0084  */
    /* JADX WARN: Code duplicated, block: B:41:0x009b  */
    /* JADX WARN: Code duplicated, block: B:43:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:45:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:46:0x00af  */
    /* JADX WARN: Code duplicated, block: B:48:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:56:0x00bd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:57:0x00ba A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:58:0x0099 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:59:0x0091 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:60:0x007a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:63:0x0054 A[SYNTHETIC] */
    @Override // bd.x
    public Object e(E e10) {
        int i10;
        k2 k2Var;
        AtomicLongFieldUpdater atomicLongFieldUpdater = f4605b;
        long j10 = atomicLongFieldUpdater.get(this);
        boolean z10 = false;
        long j11 = 1152921504606846975L;
        boolean z11 = w(j10, false) ? false : !k(j10 & 1152921504606846975L);
        k.b bVar = k.f4645b;
        if (z11) {
            return bVar;
        }
        OnSuccessListener onSuccessListener = f.j;
        l lVar = (l) f4609f.get(this);
        while (true) {
            long andIncrement = atomicLongFieldUpdater.getAndIncrement(this);
            long j12 = andIncrement & j11;
            boolean zW = w(andIncrement, z10);
            int i11 = f.f4625b;
            long j13 = i11;
            long j14 = j12 / j13;
            int i12 = (int) (j12 % j13);
            if (lVar.f22577c == j14) {
                i10 = i(this, lVar, i12, e10, j12, onSuccessListener, zW);
                if (i10 != 0) {
                    lVar.b();
                    return cc.r.f5602a;
                }
                if (i10 != 1) {
                    return cc.r.f5602a;
                }
                if (i10 != 2) {
                    if (zW) {
                        lVar.i();
                        return new k.a(t());
                    }
                    if (onSuccessListener instanceof k2) {
                        k2Var = (k2) onSuccessListener;
                    } else {
                        k2Var = null;
                    }
                    if (k2Var != null) {
                        k2Var.b(lVar, i12 + i11);
                    }
                    lVar.i();
                    return bVar;
                }
                if (i10 != 3) {
                    throw new IllegalStateException("unexpected");
                }
                if (i10 != 4) {
                    if (j12 < f4606c.get(this)) {
                        lVar.b();
                    }
                    return new k.a(t());
                }
                if (i10 != 5) {
                    lVar.b();
                }
            } else {
                l lVarD = d(this, j14, lVar);
                if (lVarD != null) {
                    lVar = lVarD;
                    i10 = i(this, lVar, i12, e10, j12, onSuccessListener, zW);
                    if (i10 != 0) {
                        lVar.b();
                        return cc.r.f5602a;
                    }
                    if (i10 != 1) {
                        return cc.r.f5602a;
                    }
                    if (i10 != 2) {
                        if (zW) {
                            lVar.i();
                            return new k.a(t());
                        }
                        if (onSuccessListener instanceof k2) {
                            k2Var = (k2) onSuccessListener;
                        } else {
                            k2Var = null;
                        }
                        if (k2Var != null) {
                            k2Var.b(lVar, i12 + i11);
                        }
                        lVar.i();
                        return bVar;
                    }
                    if (i10 != 3) {
                        throw new IllegalStateException("unexpected");
                    }
                    if (i10 != 4) {
                        if (j12 < f4606c.get(this)) {
                            lVar.b();
                        }
                        return new k.a(t());
                    }
                    if (i10 != 5) {
                        lVar.b();
                    }
                } else if (zW) {
                    return new k.a(t());
                }
            }
            z10 = false;
            j11 = 1152921504606846975L;
        }
    }

    @Override // bd.w
    public final Object f() {
        l<E> lVar;
        AtomicLongFieldUpdater atomicLongFieldUpdater = f4606c;
        long j10 = atomicLongFieldUpdater.get(this);
        long j11 = f4605b.get(this);
        if (w(j11, true)) {
            return new k.a(r());
        }
        long j12 = j11 & 1152921504606846975L;
        k.b bVar = k.f4645b;
        if (j10 >= j12) {
            return bVar;
        }
        OnSuccessListener onSuccessListener = f.f4633k;
        l<E> lVar2 = (l) f4610g.get(this);
        while (!x()) {
            long andIncrement = atomicLongFieldUpdater.getAndIncrement(this);
            long j13 = f.f4625b;
            long j14 = andIncrement / j13;
            int i10 = (int) (andIncrement % j13);
            if (lVar2.f22577c != j14) {
                l<E> lVarQ = q(j14, lVar2);
                if (lVarQ == null) {
                    continue;
                } else {
                    lVar = lVarQ;
                }
            } else {
                lVar = lVar2;
            }
            Object objH = H(lVar, i10, andIncrement, onSuccessListener);
            l<E> lVar3 = lVar;
            if (objH == f.f4635m) {
                k2 k2Var = onSuccessListener instanceof k2 ? (k2) onSuccessListener : null;
                if (k2Var != null) {
                    k2Var.b(lVar3, i10);
                }
                J(andIncrement);
                lVar3.i();
                return bVar;
            }
            if (objH != f.f4637o) {
                if (objH == f.f4636n) {
                    throw new IllegalStateException("unexpected");
                }
                lVar3.b();
                return objH;
            }
            if (andIncrement < u()) {
                lVar3.b();
            }
            lVar2 = lVar3;
        }
        return new k.a(r());
    }

    @Override // bd.x
    public final boolean g(Throwable th2) {
        return l(th2, false);
    }

    @Override // bd.w
    public final Object j(dd.h hVar) {
        return C(this, hVar);
    }

    public final boolean k(long j10) {
        return j10 < f4607d.get(this) || j10 < f4606c.get(this) + ((long) this.f4613a);
    }

    public final boolean l(Throwable th2, boolean z10) {
        b<E> bVar;
        boolean z11;
        long j10;
        long j11;
        long j12;
        Object obj;
        long j13;
        long j14;
        AtomicLongFieldUpdater atomicLongFieldUpdater = f4605b;
        if (!z10) {
            bVar = this;
            break;
        }
        do {
            j14 = atomicLongFieldUpdater.get(this);
            if (((int) (j14 >> 60)) != 0) {
                bVar = this;
                break;
            }
            l<Object> lVar = f.f4624a;
            bVar = this;
        } while (!atomicLongFieldUpdater.compareAndSet(bVar, j14, (j14 & 1152921504606846975L) + (((long) 1) << 60)));
        z zVar = f.f4641s;
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f4612i;
            if (atomicReferenceFieldUpdater.compareAndSet(this, zVar, th2)) {
                z11 = true;
                break;
            }
            if (atomicReferenceFieldUpdater.get(this) != zVar) {
                z11 = false;
                break;
            }
        }
        if (z10) {
            do {
                j13 = atomicLongFieldUpdater.get(this);
            } while (!atomicLongFieldUpdater.compareAndSet(bVar, j13, (((long) 3) << 60) + (j13 & 1152921504606846975L)));
        } else {
            do {
                j10 = atomicLongFieldUpdater.get(this);
                int i10 = (int) (j10 >> 60);
                if (i10 == 0) {
                    j11 = j10 & 1152921504606846975L;
                    j12 = 2;
                } else {
                    if (i10 != 1) {
                        break;
                    }
                    j11 = j10 & 1152921504606846975L;
                    j12 = 3;
                }
            } while (!atomicLongFieldUpdater.compareAndSet(bVar, j10, (j12 << 60) + j11));
        }
        n();
        if (z11) {
            loop3: while (true) {
                AtomicReferenceFieldUpdater atomicReferenceFieldUpdater2 = j;
                obj = atomicReferenceFieldUpdater2.get(this);
                z zVar2 = obj == null ? f.f4639q : f.f4640r;
                do {
                    if (atomicReferenceFieldUpdater2.compareAndSet(this, obj, zVar2)) {
                        break loop3;
                    }
                } while (atomicReferenceFieldUpdater2.get(this) == obj);
            }
            if (obj != null) {
                d0.b(1, obj);
                ((pc.l) obj).invoke(r());
                return z11;
            }
        }
        return z11;
    }

    public final l<E> m(long j10) {
        Object objC;
        long j11;
        Object obj = f4611h.get(this);
        l lVar = (l) f4609f.get(this);
        if (lVar.f22577c > ((l) obj).f22577c) {
            obj = lVar;
        }
        l lVar2 = (l) f4610g.get(this);
        if (lVar2.f22577c > ((l) obj).f22577c) {
            obj = lVar2;
        }
        ed.d dVar = (ed.d) obj;
        loop0: while (true) {
            dVar.getClass();
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = ed.d.f22534a;
            Object obj2 = atomicReferenceFieldUpdater.get(dVar);
            objC = null;
            z zVar = ed.c.f22531a;
            if (obj2 == zVar) {
                break;
            }
            ed.d dVar2 = (ed.d) obj2;
            if (dVar2 == null) {
                do {
                    if (atomicReferenceFieldUpdater.compareAndSet(dVar, null, zVar)) {
                        break loop0;
                    }
                } while (atomicReferenceFieldUpdater.get(dVar) == null);
            } else {
                dVar = dVar2;
            }
        }
        l<E> lVar3 = (l) dVar;
        if (y()) {
            l<E> lVar4 = lVar3;
            loop2: while (true) {
                int i10 = f.f4625b - 1;
                while (true) {
                    if (-1 < i10) {
                        j11 = (lVar4.f22577c * ((long) f.f4625b)) + ((long) i10);
                        if (j11 >= f4606c.get(this)) {
                            while (true) {
                                Object objL = lVar4.l(i10);
                                if (objL != null && objL != f.f4628e) {
                                    if (objL != f.f4627d) {
                                        break;
                                    }
                                    break loop2;
                                }
                                if (lVar4.k(i10, objL, f.f4634l)) {
                                    lVar4.i();
                                    break;
                                }
                            }
                            i10--;
                        }
                    } else {
                        lVar4 = (l) ((ed.d) ed.d.f22535b.get(lVar4));
                        if (lVar4 == null) {
                        }
                    }
                    j11 = -1;
                    break;
                }
            }
            if (j11 != -1) {
                o(j11);
            }
        }
        loop5: for (l<E> lVar5 = lVar3; lVar5 != null; lVar5 = (l) ((ed.d) ed.d.f22535b.get(lVar5))) {
            for (int i11 = f.f4625b - 1; -1 < i11; i11--) {
                if ((lVar5.f22577c * ((long) f.f4625b)) + ((long) i11) < j10) {
                    break loop5;
                }
                while (true) {
                    Object objL2 = lVar5.l(i11);
                    if (objL2 != null && objL2 != f.f4628e) {
                        if (!(objL2 instanceof y)) {
                            if (!(objL2 instanceof k2)) {
                                break;
                            }
                            if (lVar5.k(i11, objL2, f.f4634l)) {
                                objC = ed.j.c(objC, objL2);
                                lVar5.m(i11, true);
                                break;
                            }
                        } else {
                            if (lVar5.k(i11, objL2, f.f4634l)) {
                                objC = ed.j.c(objC, ((y) objL2).f4661a);
                                lVar5.m(i11, true);
                                break;
                            }
                        }
                    } else {
                        if (lVar5.k(i11, objL2, f.f4634l)) {
                            lVar5.i();
                            break;
                        }
                    }
                }
            }
        }
        if (objC != null) {
            if (!(objC instanceof ArrayList)) {
                E((k2) objC, true);
                return lVar3;
            }
            ArrayList arrayList = (ArrayList) objC;
            for (int size = arrayList.size() - 1; -1 < size; size--) {
                E((k2) arrayList.get(size), true);
            }
        }
        return lVar3;
    }

    @Override // bd.x
    public final boolean n() {
        return w(f4605b.get(this), false);
    }

    public final void o(long j10) {
        l<E> lVar = (l) f4610g.get(this);
        while (true) {
            AtomicLongFieldUpdater atomicLongFieldUpdater = f4606c;
            long j11 = atomicLongFieldUpdater.get(this);
            if (j10 < Math.max(((long) this.f4613a) + j11, f4607d.get(this))) {
                return;
            }
            if (atomicLongFieldUpdater.compareAndSet(this, j11, 1 + j11)) {
                long j12 = f.f4625b;
                long j13 = j11 / j12;
                int i10 = (int) (j11 % j12);
                if (lVar.f22577c != j13) {
                    l<E> lVarQ = q(j13, lVar);
                    if (lVarQ != null) {
                        lVar = lVarQ;
                    }
                }
                l<E> lVar2 = lVar;
                if (H(lVar2, i10, j11, null) != f.f4637o || j11 < u()) {
                    lVar2.b();
                }
                lVar = lVar2;
            }
        }
    }

    public final void p() {
        Object objA;
        if (z()) {
            return;
        }
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f4611h;
        l<E> lVar = (l) atomicReferenceFieldUpdater.get(this);
        while (true) {
            long andIncrement = f4607d.getAndIncrement(this);
            long j10 = andIncrement / ((long) f.f4625b);
            if (u() <= andIncrement) {
                if (lVar.f22577c < j10 && lVar.c() != null) {
                    A(j10, lVar);
                }
                v(this);
                return;
            }
            if (lVar.f22577c != j10) {
                e eVar = e.f4623a;
                while (true) {
                    objA = ed.c.a(lVar, j10, eVar);
                    if (!cc.f.g(objA)) {
                        ed.x xVarF = cc.f.f(objA);
                        while (true) {
                            ed.x xVar = (ed.x) atomicReferenceFieldUpdater.get(this);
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
                l<E> lVar2 = null;
                if (cc.f.g(objA)) {
                    n();
                    A(j10, lVar);
                    v(this);
                } else {
                    l<E> lVar3 = (l) cc.f.f(objA);
                    long j11 = lVar3.f22577c;
                    if (j11 > j10) {
                        long j12 = f.f4625b;
                        if (f4607d.compareAndSet(this, 1 + andIncrement, j11 * j12)) {
                            AtomicLongFieldUpdater atomicLongFieldUpdater = f4608e;
                            if ((atomicLongFieldUpdater.addAndGet(this, (j11 * j12) - andIncrement) & 4611686018427387904L) != 0) {
                                while ((atomicLongFieldUpdater.get(this) & 4611686018427387904L) != 0) {
                                }
                            }
                        } else {
                            v(this);
                        }
                    } else {
                        lVar2 = lVar3;
                    }
                }
                if (lVar2 == null) {
                    continue;
                } else {
                    lVar = lVar2;
                }
            }
            int i10 = (int) (andIncrement % ((long) f.f4625b));
            Object objL = lVar.l(i10);
            boolean z10 = objL instanceof k2;
            AtomicLongFieldUpdater atomicLongFieldUpdater2 = f4606c;
            if (!z10 || andIncrement < atomicLongFieldUpdater2.get(this) || !lVar.k(i10, objL, f.f4630g)) {
                while (true) {
                    Object objL2 = lVar.l(i10);
                    if (objL2 instanceof k2) {
                        if (andIncrement < atomicLongFieldUpdater2.get(this)) {
                            if (lVar.k(i10, objL2, new y((k2) objL2))) {
                                v(this);
                                return;
                            }
                        } else if (lVar.k(i10, objL2, f.f4630g)) {
                            if (!G(objL2, lVar, i10)) {
                                lVar.o(i10, f.j);
                                lVar.i();
                                break;
                            } else {
                                lVar.o(i10, f.f4627d);
                                v(this);
                                return;
                            }
                        }
                    } else {
                        if (objL2 == f.j) {
                            break;
                        }
                        if (objL2 == null) {
                            if (lVar.k(i10, objL2, f.f4628e)) {
                                v(this);
                                return;
                            }
                        } else if (objL2 == f.f4627d || objL2 == f.f4631h || objL2 == f.f4632i || objL2 == f.f4633k || objL2 == f.f4634l) {
                            v(this);
                            return;
                        } else if (objL2 != f.f4629f) {
                            throw new IllegalStateException(("Unexpected cell state: " + objL2).toString());
                        }
                    }
                }
                v(this);
            } else if (G(objL, lVar, i10)) {
                lVar.o(i10, f.f4627d);
                v(this);
                return;
            } else {
                lVar.o(i10, f.j);
                lVar.i();
                v(this);
            }
        }
    }

    public final l<E> q(long j10, l<E> lVar) {
        Object objA;
        long j11;
        l<Object> lVar2 = f.f4624a;
        e eVar = e.f4623a;
        loop0: while (true) {
            objA = ed.c.a(lVar, j10, eVar);
            if (!cc.f.g(objA)) {
                ed.x xVarF = cc.f.f(objA);
                while (true) {
                    AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f4610g;
                    ed.x xVar = (ed.x) atomicReferenceFieldUpdater.get(this);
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
        if (cc.f.g(objA)) {
            n();
            if (lVar.f22577c * ((long) f.f4625b) < u()) {
                lVar.b();
                return null;
            }
        } else {
            l<E> lVar3 = (l) cc.f.f(objA);
            long j12 = lVar3.f22577c;
            if (!z() && j10 <= f4607d.get(this) / ((long) f.f4625b)) {
                loop3: while (true) {
                    AtomicReferenceFieldUpdater atomicReferenceFieldUpdater2 = f4611h;
                    ed.x xVar2 = (ed.x) atomicReferenceFieldUpdater2.get(this);
                    if (xVar2.f22577c >= j12 || !lVar3.j()) {
                        break;
                    }
                    do {
                        if (atomicReferenceFieldUpdater2.compareAndSet(this, xVar2, lVar3)) {
                            if (!xVar2.f()) {
                                break loop3;
                            }
                            xVar2.e();
                            break loop3;
                        }
                    } while (atomicReferenceFieldUpdater2.get(this) == xVar2);
                    if (lVar3.f()) {
                        lVar3.e();
                    }
                }
            }
            if (j12 <= j10) {
                return lVar3;
            }
            long j13 = j12 * ((long) f.f4625b);
            do {
                j11 = f4606c.get(this);
                if (j11 >= j13) {
                    break;
                }
            } while (!f4606c.compareAndSet(this, j11, j13));
            if (j12 * ((long) f.f4625b) < u()) {
                lVar3.b();
            }
        }
        return null;
    }

    public final Throwable r() {
        return (Throwable) f4612i.get(this);
    }

    public final Throwable s() {
        Throwable thR = r();
        return thR == null ? new n("Channel was closed") : thR;
    }

    public final Throwable t() {
        Throwable thR = r();
        return thR == null ? new o("Channel was closed") : thR;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final String toString() {
        String string;
        StringBuilder sb2 = new StringBuilder();
        int i10 = (int) (f4605b.get(this) >> 60);
        if (i10 == 2) {
            sb2.append("closed,");
        } else if (i10 == 3) {
            sb2.append("cancelled,");
        }
        sb2.append("capacity=" + this.f4613a + ',');
        sb2.append("data=[");
        List listAsList = Arrays.asList(f4610g.get(this), f4609f.get(this), f4611h.get(this));
        ArrayList arrayList = new ArrayList();
        for (Object obj : listAsList) {
            if (((l) obj) != f.f4624a) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException();
        }
        Object next = it.next();
        if (it.hasNext()) {
            long j10 = ((l) next).f22577c;
            do {
                Object next2 = it.next();
                long j11 = ((l) next2).f22577c;
                if (j10 > j11) {
                    next = next2;
                    j10 = j11;
                }
            } while (it.hasNext());
        }
        l lVar = (l) next;
        long j12 = f4606c.get(this);
        long jU = u();
        loop2: do {
            int i11 = f.f4625b;
            int i12 = 0;
            while (true) {
                if (i12 < i11) {
                    long j13 = (lVar.f22577c * ((long) f.f4625b)) + ((long) i12);
                    if (j13 >= jU && j13 >= j12) {
                        break loop2;
                    }
                    Object objL = lVar.l(i12);
                    Object obj2 = lVar.f4649f.get(i12 * 2);
                    if (objL instanceof zc.h) {
                        string = (j13 >= j12 || j13 < jU) ? (j13 >= jU || j13 < j12) ? "cont" : "send" : "receive";
                    } else if (objL instanceof hd.b) {
                        string = (j13 >= j12 || j13 < jU) ? (j13 >= jU || j13 < j12) ? "select" : "onSend" : "onReceive";
                    } else if (objL instanceof v) {
                        string = "receiveCatching";
                    } else if (objL instanceof C0049b) {
                        string = "sendBroadcast";
                    } else if (objL instanceof y) {
                        string = "EB(" + objL + ')';
                    } else if (kotlin.jvm.internal.l.a(objL, f.f4629f) ? true : kotlin.jvm.internal.l.a(objL, f.f4630g)) {
                        string = "resuming_sender";
                    } else {
                        if (!(objL == null ? true : objL.equals(f.f4628e) ? true : kotlin.jvm.internal.l.a(objL, f.f4632i) ? true : kotlin.jvm.internal.l.a(objL, f.f4631h) ? true : kotlin.jvm.internal.l.a(objL, f.f4633k) ? true : kotlin.jvm.internal.l.a(objL, f.j) ? true : kotlin.jvm.internal.l.a(objL, f.f4634l))) {
                            string = objL.toString();
                        }
                        i12++;
                    }
                    if (obj2 != null) {
                        sb2.append("(" + string + ',' + obj2 + "),");
                    } else {
                        sb2.append(string + ',');
                    }
                    i12++;
                }
            }
            lVar = (l) lVar.c();
        } while (lVar != null);
        if (xc.o.p0(sb2) == ',') {
            sb2.deleteCharAt(sb2.length() - 1);
        }
        sb2.append("]");
        return sb2.toString();
    }

    public final long u() {
        return f4605b.get(this) & 1152921504606846975L;
    }

    public final boolean w(long j10, boolean z10) {
        int i10 = (int) (j10 >> 60);
        if (i10 != 0 && i10 != 1) {
            AtomicLongFieldUpdater atomicLongFieldUpdater = f4606c;
            if (i10 == 2) {
                m(1152921504606846975L & j10);
                if (z10) {
                    while (true) {
                        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f4610g;
                        l<E> lVarQ = (l) atomicReferenceFieldUpdater.get(this);
                        long j11 = atomicLongFieldUpdater.get(this);
                        if (u() <= j11) {
                            break;
                        }
                        long j12 = f.f4625b;
                        long j13 = j11 / j12;
                        if (lVarQ.f22577c != j13 && (lVarQ = q(j13, lVarQ)) == null) {
                            if (((l) atomicReferenceFieldUpdater.get(this)).f22577c < j13) {
                                break;
                            }
                        } else {
                            lVarQ.b();
                            int i11 = (int) (j11 % j12);
                            while (true) {
                                Object objL = lVarQ.l(i11);
                                if (objL != null && objL != f.f4628e) {
                                    if (objL != f.f4627d && (objL == f.j || objL == f.f4634l || objL == f.f4632i || objL == f.f4631h || (objL != f.f4630g && (objL == f.f4629f || j11 != atomicLongFieldUpdater.get(this))))) {
                                        break;
                                        break;
                                        break;
                                        break;
                                        break;
                                        break;
                                    }
                                } else if (lVarQ.k(i11, objL, f.f4631h)) {
                                    p();
                                    break;
                                }
                            }
                            f4606c.compareAndSet(this, j11, j11 + 1);
                        }
                    }
                }
            } else {
                if (i10 != 3) {
                    throw new IllegalStateException(androidx.appcompat.view.menu.r.f(i10, "unexpected close status: ").toString());
                }
                l<E> lVarM = m(1152921504606846975L & j10);
                Object objC = null;
                loop0: do {
                    int i12 = f.f4625b - 1;
                    while (true) {
                        if (-1 < i12) {
                            long j14 = (lVarM.f22577c * ((long) f.f4625b)) + ((long) i12);
                            while (true) {
                                Object objL2 = lVarM.l(i12);
                                if (objL2 == f.f4632i) {
                                    break loop0;
                                }
                                if (objL2 != f.f4627d) {
                                    if (objL2 != f.f4628e && objL2 != null) {
                                        if (!(objL2 instanceof k2) && !(objL2 instanceof y)) {
                                            z zVar = f.f4630g;
                                            if (objL2 == zVar || objL2 == f.f4629f) {
                                                break loop0;
                                            }
                                            if (objL2 != zVar) {
                                                break;
                                            }
                                        } else {
                                            if (j14 < atomicLongFieldUpdater.get(this)) {
                                                break loop0;
                                            }
                                            k2 k2Var = objL2 instanceof y ? ((y) objL2).f4661a : (k2) objL2;
                                            if (lVarM.k(i12, objL2, f.f4634l)) {
                                                objC = ed.j.c(objC, k2Var);
                                                lVarM.n(i12, null);
                                                lVarM.i();
                                                break;
                                            }
                                        }
                                    } else {
                                        if (lVarM.k(i12, objL2, f.f4634l)) {
                                            lVarM.i();
                                            break;
                                        }
                                    }
                                } else {
                                    if (j14 < atomicLongFieldUpdater.get(this)) {
                                        break loop0;
                                    }
                                    if (lVarM.k(i12, objL2, f.f4634l)) {
                                        lVarM.n(i12, null);
                                        lVarM.i();
                                        break;
                                    }
                                }
                            }
                            i12--;
                        }
                    }
                    lVarM = (l) ((ed.d) ed.d.f22535b.get(lVarM));
                } while (lVarM != null);
                if (objC != null) {
                    if (objC instanceof ArrayList) {
                        ArrayList arrayList = (ArrayList) objC;
                        for (int size = arrayList.size() - 1; -1 < size; size--) {
                            E((k2) arrayList.get(size), false);
                        }
                    } else {
                        E((k2) objC, false);
                    }
                }
            }
            return true;
        }
        return false;
    }

    public final boolean x() {
        return w(f4605b.get(this), true);
    }

    public boolean y() {
        return false;
    }

    public final boolean z() {
        long j10 = f4607d.get(this);
        return j10 == 0 || j10 == Long.MAX_VALUE;
    }
}
