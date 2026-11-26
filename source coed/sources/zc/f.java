package zc;

import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import java.util.concurrent.locks.LockSupport;

/* JADX INFO: loaded from: classes3.dex */
public final class f {
    public static k0 a(c0 c0Var, ad.g gVar, pc.p pVar, int i10) {
        gc.f fVar = gVar;
        if ((i10 & 1) != 0) {
            fVar = gc.g.f23466a;
        }
        k0 k0Var = new k0(w.b(c0Var, fVar), true);
        k0Var.l0(e0.f37486a, k0Var, pVar);
        return k0Var;
    }

    public static z1 b(c0 c0Var, gc.f fVar, pc.p pVar, int i10) {
        if ((i10 & 1) != 0) {
            fVar = gc.g.f23466a;
        }
        e0 e0Var = (i10 & 2) != 0 ? e0.f37486a : e0.f37489d;
        gc.f fVarB = w.b(c0Var, fVar);
        z1 r1Var = e0Var == e0.f37487b ? new r1(fVarB, pVar) : new z1(fVarB, true);
        r1Var.l0(e0Var, r1Var, pVar);
        return r1Var;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final <T> T c(gc.f fVar, pc.p<? super c0, ? super gc.d<? super T>, ? extends Object> pVar) throws Throwable {
        w0 w0VarA;
        gc.f fVarA;
        Thread threadCurrentThread = Thread.currentThread();
        gc.e.a aVar = gc.e.a.f23465a;
        gc.e eVar = (gc.e) fVar.get(aVar);
        gc.g gVar = gc.g.f23466a;
        if (eVar == null) {
            w0VarA = c2.a();
            fVarA = w.a(gVar, fVar.plus(w0VarA), true);
            gd.c cVar = r0.f37554a;
            if (fVarA != cVar && fVarA.get(aVar) == null) {
                fVarA = fVarA.plus(cVar);
            }
        } else {
            if (eVar instanceof w0) {
            }
            w0VarA = c2.f37478a.get();
            fVarA = w.a(gVar, fVar, true);
            gd.c cVar2 = r0.f37554a;
            if (fVarA != cVar2 && fVarA.get(aVar) == null) {
                fVarA = fVarA.plus(cVar2);
            }
        }
        d dVar = new d(fVarA, threadCurrentThread, w0VarA);
        dVar.l0(e0.f37486a, dVar, pVar);
        w0 w0Var = dVar.f37480e;
        if (w0Var != null) {
            w0Var.V(false);
        }
        while (!Thread.interrupted()) {
            try {
                long jW = w0Var != null ? w0Var.W() : Long.MAX_VALUE;
                if (dVar.x()) {
                    if (w0Var != null) {
                        w0Var.T(false);
                    }
                    T t10 = (T) j.a(dVar.R());
                    s sVar = t10 instanceof s ? (s) t10 : null;
                    if (sVar == null) {
                        return t10;
                    }
                    throw sVar.f37558a;
                }
                LockSupport.parkNanos(dVar, jW);
            } catch (Throwable th2) {
                if (w0Var != null) {
                    w0Var.T(false);
                }
                throw th2;
            }
        }
        InterruptedException interruptedException = new InterruptedException();
        dVar.C(interruptedException);
        throw interruptedException;
    }

    public static final <T> Object d(gc.f fVar, pc.p<? super c0, ? super gc.d<? super T>, ? extends Object> pVar, gc.d<? super T> dVar) {
        gc.f context = dVar.getContext();
        gc.f fVarPlus = !((Boolean) fVar.fold(Boolean.FALSE, x.f37570a)).booleanValue() ? context.plus(fVar) : w.a(context, fVar, false);
        a1.h.i(fVarPlus);
        if (fVarPlus == context) {
            ed.w wVar = new ed.w(dVar, fVarPlus);
            return g0.d(wVar, wVar, pVar);
        }
        gc.e.a aVar = gc.e.a.f23465a;
        if (kotlin.jvm.internal.l.a(fVarPlus.get(aVar), context.get(aVar))) {
            i2 i2Var = new i2(dVar, fVarPlus);
            gc.f fVar2 = i2Var.f37465c;
            Object objB = ed.b0.b(fVar2, null);
            try {
                return g0.d(i2Var, i2Var, pVar);
            } finally {
                ed.b0.a(fVar2, objB);
            }
        }
        o0 o0Var = new o0(dVar, fVarPlus);
        ag.w.q(pVar, o0Var, o0Var);
        AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = o0.f37532e;
        do {
            int i10 = atomicIntegerFieldUpdater.get(o0Var);
            if (i10 != 0) {
                if (i10 != 2) {
                    throw new IllegalStateException("Already suspended");
                }
                Object objA = j.a(o0Var.R());
                if (objA instanceof s) {
                    throw ((s) objA).f37558a;
                }
                return objA;
            }
        } while (!atomicIntegerFieldUpdater.compareAndSet(o0Var, 0, 1));
        return hc.a.f23978a;
    }
}
