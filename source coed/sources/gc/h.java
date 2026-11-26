package gc;

import cc.k;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class h implements d, ic.d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final AtomicReferenceFieldUpdater<h<?>, Object> f23467b = AtomicReferenceFieldUpdater.newUpdater(h.class, Object.class, WiseOpenHianalyticsData.UNION_RESULT);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d<T> f23468a;
    private volatile Object result;

    public h() {
        throw null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public h(d<? super T> dVar) {
        hc.a aVar = hc.a.f23979b;
        this.f23468a = dVar;
        this.result = aVar;
    }

    public final Object a() throws Throwable {
        hc.a aVar = hc.a.f23978a;
        Object obj = this.result;
        hc.a aVar2 = hc.a.f23979b;
        if (obj == aVar2) {
            AtomicReferenceFieldUpdater<h<?>, Object> atomicReferenceFieldUpdater = f23467b;
            while (!atomicReferenceFieldUpdater.compareAndSet(this, aVar2, aVar)) {
                if (atomicReferenceFieldUpdater.get(this) != aVar2) {
                    obj = this.result;
                }
            }
            return aVar;
        }
        if (obj == hc.a.f23980c) {
            return aVar;
        }
        if (obj instanceof k.a) {
            throw ((k.a) obj).f5591a;
        }
        return obj;
    }

    @Override // ic.d
    public final ic.d getCallerFrame() {
        Object obj = this.f23468a;
        if (obj instanceof ic.d) {
            return (ic.d) obj;
        }
        return null;
    }

    @Override // gc.d
    public final f getContext() {
        return this.f23468a.getContext();
    }

    @Override // gc.d
    public final void resumeWith(Object obj) {
        while (true) {
            Object obj2 = this.result;
            hc.a aVar = hc.a.f23979b;
            if (obj2 == aVar) {
                AtomicReferenceFieldUpdater<h<?>, Object> atomicReferenceFieldUpdater = f23467b;
                while (!atomicReferenceFieldUpdater.compareAndSet(this, aVar, obj)) {
                    if (atomicReferenceFieldUpdater.get(this) != aVar) {
                    }
                }
                return;
            }
            hc.a aVar2 = hc.a.f23978a;
            if (obj2 != aVar2) {
                throw new IllegalStateException("Already resumed");
            }
            AtomicReferenceFieldUpdater<h<?>, Object> atomicReferenceFieldUpdater2 = f23467b;
            hc.a aVar3 = hc.a.f23980c;
            do {
                if (atomicReferenceFieldUpdater2.compareAndSet(this, aVar2, aVar3)) {
                    this.f23468a.resumeWith(obj);
                    return;
                }
            } while (atomicReferenceFieldUpdater2.get(this) == aVar2);
        }
    }

    public final String toString() {
        return "SafeContinuation for " + this.f23468a;
    }
}
