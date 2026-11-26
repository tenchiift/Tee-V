package zc;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public abstract class o1 extends ed.n implements f1, s0, d1 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public p1 f37533d;

    @Override // zc.d1
    public final s1 c() {
        return null;
    }

    @Override // zc.s0
    public final void d() {
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater;
        p1 p1Var = this.f37533d;
        if (p1Var == null) {
            p1Var = null;
        }
        while (true) {
            Object objR = p1Var.R();
            if (objR instanceof o1) {
                if (objR != this) {
                    return;
                }
                AtomicReferenceFieldUpdater atomicReferenceFieldUpdater2 = p1.f37535a;
                v0 v0Var = j.f37522h;
                while (!atomicReferenceFieldUpdater2.compareAndSet(p1Var, objR, v0Var)) {
                    if (atomicReferenceFieldUpdater2.get(p1Var) != objR) {
                    }
                }
                return;
            }
            if (!(objR instanceof d1) || ((d1) objR).c() == null) {
                return;
            }
            while (true) {
                Object objG = g();
                if (objG instanceof ed.u) {
                    return;
                }
                if (objG == this) {
                    return;
                }
                ed.n nVar = (ed.n) objG;
                nVar.getClass();
                AtomicReferenceFieldUpdater atomicReferenceFieldUpdater3 = ed.n.f22561c;
                ed.u uVar = (ed.u) atomicReferenceFieldUpdater3.get(nVar);
                if (uVar == null) {
                    uVar = new ed.u(nVar);
                    atomicReferenceFieldUpdater3.set(nVar, uVar);
                }
                do {
                    atomicReferenceFieldUpdater = ed.n.f22559a;
                    if (atomicReferenceFieldUpdater.compareAndSet(this, objG, uVar)) {
                        nVar.e();
                        return;
                    }
                } while (atomicReferenceFieldUpdater.get(this) == objG);
            }
        }
    }

    @Override // zc.d1
    public final boolean isActive() {
        return true;
    }

    @Override // ed.n
    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(getClass().getSimpleName());
        sb2.append('@');
        sb2.append(g0.b(this));
        sb2.append("[job@");
        p1 p1Var = this.f37533d;
        if (p1Var == null) {
            p1Var = null;
        }
        sb2.append(g0.b(p1Var));
        sb2.append(']');
        return sb2.toString();
    }
}
