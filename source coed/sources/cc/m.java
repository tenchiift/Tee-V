package cc;

import java.io.Serializable;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class m implements e, Serializable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final AtomicReferenceFieldUpdater<m<?>, Object> f5592c = AtomicReferenceFieldUpdater.newUpdater(m.class, Object.class, "b");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile pc.a<? extends T> f5593a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public volatile Object f5594b;

    public m() {
        throw null;
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [T, java.lang.Object] */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // cc.e
    public final T getValue() {
        Object obj = this.f5594b;
        q qVar = q.f5601a;
        if (obj != qVar) {
            return obj;
        }
        pc.a<? extends T> aVar = this.f5593a;
        if (aVar != 0) {
            ?? Invoke = aVar.invoke();
            AtomicReferenceFieldUpdater<m<?>, Object> atomicReferenceFieldUpdater = f5592c;
            while (!atomicReferenceFieldUpdater.compareAndSet((m<?>) this, qVar, (Object) Invoke)) {
                if (atomicReferenceFieldUpdater.get((m<?>) this) != qVar) {
                }
            }
            this.f5593a = null;
            return Invoke;
        }
        return this.f5594b;
    }

    public final String toString() {
        return this.f5594b != q.f5601a ? String.valueOf(getValue()) : "Lazy value not initialized yet.";
    }
}
