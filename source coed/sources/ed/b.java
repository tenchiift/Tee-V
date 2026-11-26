package ed;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public abstract class b extends t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f22523a = AtomicReferenceFieldUpdater.newUpdater(b.class, Object.class, "_consensus$volatile");
    private volatile /* synthetic */ Object _consensus$volatile = a.f22521a;

    @Override // ed.t
    public final Object a(Object obj) {
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f22523a;
        Object obj2 = atomicReferenceFieldUpdater.get(this);
        z zVar = a.f22521a;
        if (obj2 == zVar) {
            z zVarC = c(obj);
            obj2 = atomicReferenceFieldUpdater.get(this);
            if (obj2 == zVar) {
                while (true) {
                    if (atomicReferenceFieldUpdater.compareAndSet(this, zVar, zVarC)) {
                        obj2 = zVarC;
                        break;
                    }
                    if (atomicReferenceFieldUpdater.get(this) != zVar) {
                        obj2 = atomicReferenceFieldUpdater.get(this);
                        break;
                    }
                }
            }
        }
        b(obj, obj2);
        return obj2;
    }

    public abstract void b(T t10, Object obj);

    public abstract z c(Object obj);
}
