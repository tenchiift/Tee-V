package wc;

import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends dc.c {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Iterator<T> f36232c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashSet<K> f36233d = new HashSet<>();

    public b(Iterator it, og.q qVar) {
        this.f36232c = it;
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // dc.c
    public final void a() {
        T next;
        do {
            Iterator<T> it = this.f36232c;
            if (!it.hasNext()) {
                this.f21718a = 2;
                return;
            }
            next = it.next();
        } while (!this.f36233d.add((K) next));
        this.f21719b = next;
        this.f21718a = 1;
    }
}
