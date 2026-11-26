package cc;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public final class s implements e, Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public pc.a<? extends T> f5603a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f5604b;

    /* JADX WARN: Type inference failed for: r0v1, types: [T, java.lang.Object] */
    @Override // cc.e
    public final T getValue() {
        if (this.f5604b == q.f5601a) {
            this.f5604b = this.f5603a.invoke();
            this.f5603a = null;
        }
        return this.f5604b;
    }

    public final String toString() {
        return this.f5604b != q.f5601a ? String.valueOf(getValue()) : "Lazy value not initialized yet.";
    }
}
