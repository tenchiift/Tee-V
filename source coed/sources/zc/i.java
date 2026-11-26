package zc;

import java.util.concurrent.CancellationException;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public class i extends p0 implements h, ic.d, k2 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ AtomicIntegerFieldUpdater f37507f = AtomicIntegerFieldUpdater.newUpdater(i.class, "_decisionAndIndex$volatile");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f37508g = AtomicReferenceFieldUpdater.newUpdater(i.class, Object.class, "_state$volatile");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f37509h = AtomicReferenceFieldUpdater.newUpdater(i.class, Object.class, "_parentHandle$volatile");
    private volatile /* synthetic */ int _decisionAndIndex$volatile;
    private volatile /* synthetic */ Object _parentHandle$volatile;
    private volatile /* synthetic */ Object _state$volatile;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final gc.d<T> f37510d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final gc.f f37511e;

    public i(int i10, gc.d dVar) {
        super(i10);
        this.f37510d = dVar;
        this.f37511e = dVar.getContext();
        this._decisionAndIndex$volatile = 536870911;
        this._state$volatile = b.f37466a;
    }

    public static Object C(v1 v1Var, Object obj, int i10, pc.l lVar) {
        if (obj instanceof s) {
            return obj;
        }
        if (i10 != 1 && i10 != 2) {
            return obj;
        }
        if (lVar != null || (v1Var instanceof g)) {
            return new r(obj, v1Var instanceof g ? (g) v1Var : null, lVar, (Throwable) null, 16);
        }
        return obj;
    }

    public static void x(Object obj, Object obj2) {
        throw new IllegalStateException(("It's prohibited to register multiple handlers, tried to register " + obj + ", already has " + obj2).toString());
    }

    public final void A(Object obj, int i10, pc.l<? super Throwable, cc.r> lVar) {
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37508g;
            Object obj2 = atomicReferenceFieldUpdater.get(this);
            if (!(obj2 instanceof v1)) {
                if (obj2 instanceof k) {
                    k kVar = (k) obj2;
                    if (k.f37525c.compareAndSet(kVar, 0, 1)) {
                        if (lVar != null) {
                            i(lVar, kVar.f37558a);
                            return;
                        }
                        return;
                    }
                }
                throw new IllegalStateException(("Already resumed, but proposed with update " + obj).toString());
            }
            Object objC = C((v1) obj2, obj, i10, lVar);
            do {
                if (atomicReferenceFieldUpdater.compareAndSet(this, obj2, objC)) {
                    if (!w()) {
                        n();
                    }
                    p(i10);
                    return;
                }
            } while (atomicReferenceFieldUpdater.get(this) == obj2);
        }
    }

    public final void B(y yVar, T t10) {
        Object obj = this.f37510d;
        ed.h hVar = obj instanceof ed.h ? (ed.h) obj : null;
        A(t10, (hVar != null ? hVar.f22544d : null) == yVar ? 4 : this.f37534c, null);
    }

    public final ed.z D(pc.l lVar, Object obj) {
        ed.z zVar = j.f37515a;
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37508g;
            Object obj2 = atomicReferenceFieldUpdater.get(this);
            if (!(obj2 instanceof v1)) {
                return null;
            }
            Object objC = C((v1) obj2, obj, this.f37534c, lVar);
            do {
                if (atomicReferenceFieldUpdater.compareAndSet(this, obj2, objC)) {
                    if (!w()) {
                        n();
                    }
                    return zVar;
                }
            } while (atomicReferenceFieldUpdater.get(this) == obj2);
        }
    }

    @Override // zc.p0
    public final void a(Object obj, CancellationException cancellationException) {
        CancellationException cancellationException2;
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37508g;
            Object obj2 = atomicReferenceFieldUpdater.get(this);
            if (obj2 instanceof v1) {
                throw new IllegalStateException("Not completed");
            }
            if (obj2 instanceof s) {
                return;
            }
            if (!(obj2 instanceof r)) {
                cancellationException2 = cancellationException;
                r rVar = new r(obj2, (g) null, (pc.l) null, cancellationException2, 14);
                while (!atomicReferenceFieldUpdater.compareAndSet(this, obj2, rVar)) {
                    if (atomicReferenceFieldUpdater.get(this) != obj2) {
                    }
                }
                return;
            }
            r rVar2 = (r) obj2;
            if (rVar2.f37553e != null) {
                throw new IllegalStateException("Must be called at most once");
            }
            r rVarA = r.a(rVar2, null, cancellationException, 15);
            do {
                if (atomicReferenceFieldUpdater.compareAndSet(this, obj2, rVarA)) {
                    g gVar = rVar2.f37550b;
                    if (gVar != null) {
                        h(gVar, cancellationException);
                    }
                    pc.l<Throwable, cc.r> lVar = rVar2.f37551c;
                    if (lVar != null) {
                        i(lVar, cancellationException);
                        return;
                    }
                    return;
                }
            } while (atomicReferenceFieldUpdater.get(this) == obj2);
            cancellationException2 = cancellationException;
            cancellationException = cancellationException2;
        }
    }

    @Override // zc.k2
    public final void b(ed.x<?> xVar, int i10) {
        AtomicIntegerFieldUpdater atomicIntegerFieldUpdater;
        int i11;
        do {
            atomicIntegerFieldUpdater = f37507f;
            i11 = atomicIntegerFieldUpdater.get(this);
            if ((i11 & 536870911) != 536870911) {
                throw new IllegalStateException("invokeOnCancellation should be called at most once");
            }
        } while (!atomicIntegerFieldUpdater.compareAndSet(this, i11, ((i11 >> 29) << 29) + i10));
        v(xVar);
    }

    @Override // zc.p0
    public final gc.d<T> c() {
        return this.f37510d;
    }

    @Override // zc.p0
    public final Throwable d(Object obj) {
        Throwable thD = super.d(obj);
        if (thD != null) {
            return thD;
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // zc.p0
    public final <T> T e(Object obj) {
        return obj instanceof r ? (T) ((r) obj).f37549a : obj;
    }

    @Override // zc.p0
    public final Object g() {
        return f37508g.get(this);
    }

    @Override // ic.d
    public final ic.d getCallerFrame() {
        Object obj = this.f37510d;
        if (obj instanceof ic.d) {
            return (ic.d) obj;
        }
        return null;
    }

    @Override // gc.d
    public final gc.f getContext() {
        return this.f37511e;
    }

    public final void h(g gVar, Throwable th2) {
        try {
            gVar.a(th2);
        } catch (Throwable th3) {
            a0.a(this.f37511e, new u("Exception in invokeOnCancellation handler for " + this, th3));
        }
    }

    public final void i(pc.l<? super Throwable, cc.r> lVar, Throwable th2) {
        try {
            lVar.invoke(th2);
        } catch (Throwable th3) {
            a0.a(this.f37511e, new u("Exception in resume onCancellation handler for " + this, th3));
        }
    }

    @Override // zc.h
    public final boolean isActive() {
        return f37508g.get(this) instanceof v1;
    }

    public final void j(ed.x<?> xVar, Throwable th2) {
        gc.f fVar = this.f37511e;
        int i10 = f37507f.get(this) & 536870911;
        if (i10 == 536870911) {
            throw new IllegalStateException("The index for Segment.onCancellation(..) is broken");
        }
        try {
            xVar.h(i10, fVar);
        } catch (Throwable th3) {
            a0.a(fVar, new u("Exception in invokeOnCancellation handler for " + this, th3));
        }
    }

    @Override // zc.h
    public final void k(pc.l lVar, Object obj) {
        A(obj, this.f37534c, lVar);
    }

    @Override // zc.h
    public final ed.z l(pc.l lVar, Object obj) {
        return D(lVar, obj);
    }

    public final boolean m(Throwable th2) {
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37508g;
            Object obj = atomicReferenceFieldUpdater.get(this);
            if (!(obj instanceof v1)) {
                return false;
            }
            k kVar = new k(this, th2, (obj instanceof g) || (obj instanceof ed.x));
            do {
                if (atomicReferenceFieldUpdater.compareAndSet(this, obj, kVar)) {
                    v1 v1Var = (v1) obj;
                    if (v1Var instanceof g) {
                        h((g) obj, th2);
                    } else if (v1Var instanceof ed.x) {
                        j((ed.x) obj, th2);
                    }
                    if (!w()) {
                        n();
                    }
                    p(this.f37534c);
                    return true;
                }
            } while (atomicReferenceFieldUpdater.get(this) == obj);
        }
    }

    public final void n() {
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37509h;
        s0 s0Var = (s0) atomicReferenceFieldUpdater.get(this);
        if (s0Var == null) {
            return;
        }
        s0Var.d();
        atomicReferenceFieldUpdater.set(this, u1.f37562a);
    }

    @Override // zc.h
    public final void o(Object obj) {
        p(this.f37534c);
    }

    public final void p(int i10) {
        AtomicIntegerFieldUpdater atomicIntegerFieldUpdater;
        int i11;
        do {
            atomicIntegerFieldUpdater = f37507f;
            i11 = atomicIntegerFieldUpdater.get(this);
            int i12 = i11 >> 29;
            if (i12 != 0) {
                if (i12 != 1) {
                    throw new IllegalStateException("Already resumed");
                }
                boolean z10 = i10 == 4;
                gc.d<T> dVar = this.f37510d;
                if (!z10 && (dVar instanceof ed.h)) {
                    boolean z11 = i10 == 1 || i10 == 2;
                    int i13 = this.f37534c;
                    if (z11 == (i13 == 1 || i13 == 2)) {
                        ed.h hVar = (ed.h) dVar;
                        y yVar = hVar.f22544d;
                        gc.f context = hVar.f22545e.getContext();
                        if (yVar.R()) {
                            yVar.P(context, this);
                            return;
                        }
                        w0 w0VarA = c2.a();
                        if (w0VarA.f37567a >= 4294967296L) {
                            w0VarA.U(this);
                            return;
                        }
                        w0VarA.V(true);
                        try {
                            cd.f.q(this, dVar, true);
                            do {
                            } while (w0VarA.X());
                        } catch (Throwable th2) {
                            try {
                                f(th2, null);
                            } finally {
                                w0VarA.T(true);
                            }
                        }
                        return;
                    }
                }
                cd.f.q(this, dVar, z10);
                return;
            }
        } while (!atomicIntegerFieldUpdater.compareAndSet(this, i11, 1073741824 + (536870911 & i11)));
    }

    public Throwable q(p1 p1Var) {
        return p1Var.q();
    }

    public final Object r() {
        AtomicIntegerFieldUpdater atomicIntegerFieldUpdater;
        int i10;
        j1 j1Var;
        boolean zW = w();
        do {
            atomicIntegerFieldUpdater = f37507f;
            i10 = atomicIntegerFieldUpdater.get(this);
            int i11 = i10 >> 29;
            if (i11 != 0) {
                if (i11 != 2) {
                    throw new IllegalStateException("Already suspended");
                }
                if (zW) {
                    z();
                }
                Object obj = f37508g.get(this);
                if (obj instanceof s) {
                    throw ((s) obj).f37558a;
                }
                int i12 = this.f37534c;
                if ((i12 != 1 && i12 != 2) || (j1Var = (j1) this.f37511e.get(j1.a.f37523a)) == null || j1Var.isActive()) {
                    return e(obj);
                }
                CancellationException cancellationExceptionQ = j1Var.q();
                a(obj, cancellationExceptionQ);
                throw cancellationExceptionQ;
            }
        } while (!atomicIntegerFieldUpdater.compareAndSet(this, i10, 536870912 + (536870911 & i10)));
        if (((s0) f37509h.get(this)) == null) {
            t();
        }
        if (zW) {
            z();
        }
        return hc.a.f23978a;
    }

    @Override // gc.d
    public final void resumeWith(Object obj) {
        Throwable thA = cc.k.a(obj);
        if (thA != null) {
            obj = new s(thA, false);
        }
        A(obj, this.f37534c, null);
    }

    public final void s() {
        s0 s0VarT = t();
        if (s0VarT == null || (f37508g.get(this) instanceof v1)) {
            return;
        }
        s0VarT.d();
        f37509h.set(this, u1.f37562a);
    }

    public final s0 t() {
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater;
        j1 j1Var = (j1) this.f37511e.get(j1.a.f37523a);
        if (j1Var == null) {
            return null;
        }
        s0 s0VarN = a1.h.n(j1Var, true, new l(this), 2);
        do {
            atomicReferenceFieldUpdater = f37509h;
            if (atomicReferenceFieldUpdater.compareAndSet(this, null, s0VarN)) {
                break;
            }
        } while (atomicReferenceFieldUpdater.get(this) == null);
        return s0VarN;
    }

    public final String toString() {
        String str;
        StringBuilder sb2 = new StringBuilder();
        sb2.append(y());
        sb2.append('(');
        sb2.append(g0.e(this.f37510d));
        sb2.append("){");
        Object obj = f37508g.get(this);
        if (obj instanceof v1) {
            str = "Active";
        } else {
            str = obj instanceof k ? "Cancelled" : "Completed";
        }
        sb2.append(str);
        sb2.append("}@");
        sb2.append(g0.b(this));
        return sb2.toString();
    }

    public final void u(pc.l<? super Throwable, cc.r> lVar) {
        v(new g.a(lVar));
    }

    public final void v(v1 v1Var) {
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37508g;
            Object obj = atomicReferenceFieldUpdater.get(this);
            if (obj instanceof b) {
                while (!atomicReferenceFieldUpdater.compareAndSet(this, obj, v1Var)) {
                    if (atomicReferenceFieldUpdater.get(this) != obj) {
                    }
                }
                return;
            }
            boolean z10 = true;
            if (obj instanceof g ? true : obj instanceof ed.x) {
                x(v1Var, obj);
                throw null;
            }
            if (obj instanceof s) {
                s sVar = (s) obj;
                if (!s.f37557b.compareAndSet(sVar, 0, 1)) {
                    x(v1Var, obj);
                    throw null;
                }
                if (obj instanceof k) {
                    Throwable th2 = sVar.f37558a;
                    if (v1Var instanceof g) {
                        h((g) v1Var, th2);
                        return;
                    } else {
                        j((ed.x) v1Var, th2);
                        return;
                    }
                }
                return;
            }
            if (obj instanceof r) {
                r rVar = (r) obj;
                if (rVar.f37550b != null) {
                    x(v1Var, obj);
                    throw null;
                }
                if (v1Var instanceof ed.x) {
                    return;
                }
                g gVar = (g) v1Var;
                Throwable th3 = rVar.f37553e;
                if (th3 != null) {
                    h(gVar, th3);
                    return;
                }
                r rVarA = r.a(rVar, gVar, null, 29);
                while (!atomicReferenceFieldUpdater.compareAndSet(this, obj, rVarA)) {
                    if (atomicReferenceFieldUpdater.get(this) != obj) {
                        z10 = false;
                        break;
                    }
                }
                if (z10) {
                    return;
                }
            } else {
                if (v1Var instanceof ed.x) {
                    return;
                }
                r rVar2 = new r(obj, (g) v1Var, (pc.l) null, (Throwable) null, 28);
                while (!atomicReferenceFieldUpdater.compareAndSet(this, obj, rVar2)) {
                    if (atomicReferenceFieldUpdater.get(this) != obj) {
                        z10 = false;
                        break;
                    }
                }
                if (z10) {
                    return;
                }
            }
        }
    }

    public final boolean w() {
        if (this.f37534c != 2) {
            return false;
        }
        ed.h hVar = (ed.h) this.f37510d;
        hVar.getClass();
        return ed.h.f22543h.get(hVar) != null;
    }

    public String y() {
        return "CancellableContinuation";
    }

    public final void z() {
        Object obj = this.f37510d;
        Throwable th2 = null;
        ed.h hVar = obj instanceof ed.h ? (ed.h) obj : null;
        if (hVar != null) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = ed.h.f22543h;
            loop0: while (true) {
                Object obj2 = atomicReferenceFieldUpdater.get(hVar);
                ed.z zVar = ed.i.f22549b;
                if (obj2 != zVar) {
                    if (!(obj2 instanceof Throwable)) {
                        throw new IllegalStateException(("Inconsistent state " + obj2).toString());
                    }
                    while (!atomicReferenceFieldUpdater.compareAndSet(hVar, obj2, null)) {
                        if (atomicReferenceFieldUpdater.get(hVar) != obj2) {
                            throw new IllegalArgumentException("Failed requirement.");
                        }
                    }
                    th2 = (Throwable) obj2;
                    break;
                }
                do {
                    if (atomicReferenceFieldUpdater.compareAndSet(hVar, zVar, this)) {
                        break loop0;
                    }
                } while (atomicReferenceFieldUpdater.get(hVar) == zVar);
            }
            if (th2 == null) {
                return;
            }
            n();
            m(th2);
        }
    }
}
