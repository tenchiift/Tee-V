package ed;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f22564a = AtomicReferenceFieldUpdater.newUpdater(o.class, Object.class, "_cur$volatile");
    private volatile /* synthetic */ Object _cur$volatile = new p(8, false);

    public final boolean a(Runnable runnable) {
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f22564a;
            p pVar = (p) atomicReferenceFieldUpdater.get(this);
            int iA = pVar.a(runnable);
            if (iA == 0) {
                return true;
            }
            if (iA == 1) {
                p pVarC = pVar.c();
                while (!atomicReferenceFieldUpdater.compareAndSet(this, pVar, pVarC) && atomicReferenceFieldUpdater.get(this) == pVar) {
                }
            } else if (iA == 2) {
                return false;
            }
        }
    }

    public final void b() {
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f22564a;
            p pVar = (p) atomicReferenceFieldUpdater.get(this);
            if (pVar.b()) {
                return;
            }
            p pVarC = pVar.c();
            while (!atomicReferenceFieldUpdater.compareAndSet(this, pVar, pVarC) && atomicReferenceFieldUpdater.get(this) == pVar) {
            }
        }
    }

    public final int c() {
        p pVar = (p) f22564a.get(this);
        pVar.getClass();
        long j = p.f22566f.get(pVar);
        return 1073741823 & (((int) ((j & 1152921503533105152L) >> 30)) - ((int) (1073741823 & j)));
    }

    /* JADX WARN: Type inference failed for: r2v0, types: [E, java.lang.Object] */
    public final E d() {
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f22564a;
            p pVar = (p) atomicReferenceFieldUpdater.get(this);
            ?? D = pVar.d();
            if (D != p.f22567g) {
                return D;
            }
            p pVarC = pVar.c();
            while (!atomicReferenceFieldUpdater.compareAndSet(this, pVar, pVarC) && atomicReferenceFieldUpdater.get(this) == pVar) {
            }
        }
    }
}
