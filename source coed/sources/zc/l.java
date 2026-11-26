package zc;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class l extends l1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i<?> f37527e;

    public l(i<?> iVar) {
        this.f37527e = iVar;
    }

    @Override // zc.f1
    public final void a(Throwable th2) {
        p1 p1Var = this.f37533d;
        if (p1Var == null) {
            p1Var = null;
        }
        i<?> iVar = this.f37527e;
        Throwable thQ = iVar.q(p1Var);
        if (iVar.w()) {
            ed.h hVar = (ed.h) iVar.f37510d;
            hVar.getClass();
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = ed.h.f22543h;
            loop0: while (true) {
                Object obj = atomicReferenceFieldUpdater.get(hVar);
                ed.z zVar = ed.i.f22549b;
                if (kotlin.jvm.internal.l.a(obj, zVar)) {
                    while (!atomicReferenceFieldUpdater.compareAndSet(hVar, zVar, thQ)) {
                        if (atomicReferenceFieldUpdater.get(hVar) != zVar) {
                        }
                    }
                    return;
                } else {
                    if (obj instanceof Throwable) {
                        return;
                    }
                    do {
                        if (atomicReferenceFieldUpdater.compareAndSet(hVar, obj, null)) {
                            break loop0;
                        }
                    } while (atomicReferenceFieldUpdater.get(hVar) == obj);
                }
            }
        }
        iVar.m(thQ);
        if (iVar.w()) {
            return;
        }
        iVar.n();
    }
}
