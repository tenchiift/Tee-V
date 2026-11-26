package cc;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public final class n implements e, Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public pc.a<? extends T> f5595a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public volatile Object f5596b = q.f5601a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f5597c = this;

    public n(pc.a aVar) {
        this.f5595a = aVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [T, java.lang.Object] */
    @Override // cc.e
    public final T getValue() {
        T t10;
        ?? r10 = this.f5596b;
        q qVar = q.f5601a;
        if (r10 != qVar) {
            return r10;
        }
        synchronized (this.f5597c) {
            Object obj = this.f5596b;
            if (obj != qVar) {
                t10 = obj;
            } else {
                Object objInvoke = this.f5595a.invoke();
                this.f5596b = objInvoke;
                this.f5595a = null;
                t10 = objInvoke;
            }
        }
        return t10;
    }

    public final boolean k() {
        return this.f5596b != q.f5601a;
    }

    public final String toString() {
        return k() ? String.valueOf(getValue()) : "Lazy value not initialized yet.";
    }
}
