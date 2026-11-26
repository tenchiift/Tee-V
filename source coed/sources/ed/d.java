package ed;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public abstract class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f22534a = AtomicReferenceFieldUpdater.newUpdater(d.class, Object.class, "_next$volatile");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f22535b = AtomicReferenceFieldUpdater.newUpdater(d.class, Object.class, "_prev$volatile");
    private volatile /* synthetic */ Object _next$volatile;
    private volatile /* synthetic */ Object _prev$volatile;

    public d(x xVar) {
        this._prev$volatile = xVar;
    }

    public final void b() {
        f22535b.set(this, null);
    }

    /* JADX WARN: Incorrect return type in method signature: ()TN; */
    public final d c() {
        Object obj = f22534a.get(this);
        if (obj == c.f22531a) {
            return null;
        }
        return (d) obj;
    }

    public abstract boolean d();

    public final void e() {
        d dVarC;
        if (c() == null) {
            return;
        }
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f22535b;
            d dVar = (d) atomicReferenceFieldUpdater.get(this);
            while (dVar != null && dVar.d()) {
                dVar = (d) atomicReferenceFieldUpdater.get(dVar);
            }
            d dVarC2 = c();
            while (dVarC2.d() && (dVarC = dVarC2.c()) != null) {
                dVarC2 = dVarC;
            }
            while (true) {
                Object obj = atomicReferenceFieldUpdater.get(dVarC2);
                d dVar2 = ((d) obj) == null ? null : dVar;
                while (true) {
                    if (atomicReferenceFieldUpdater.compareAndSet(dVarC2, obj, dVar2)) {
                        break;
                    } else if (atomicReferenceFieldUpdater.get(dVarC2) != obj) {
                    }
                }
            }
            if (dVar != null) {
                f22534a.set(dVar, dVarC2);
            }
            if (!dVarC2.d() || dVarC2.c() == null) {
                if (dVar == null || !dVar.d()) {
                    return;
                }
            }
        }
    }
}
