package je;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ce.b f25644a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ce.a.c f25645b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Set<D> f25646c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f25647d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Set<fe.d> f25648e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ce.a f25649f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public b f25650g;

    public d(ce.b bVar, ee.c cVar, Set<fe.d> set) throws yd.c.d {
        if (cVar == null) {
            Logger logger = ce.a.f5794w;
            ce.a.C0059a c0059a = new ce.a.C0059a();
            c0059a.f5816b = ce.a.b.QUERY;
            c0059a.f5817c = ce.a.c.NO_ERROR;
            c0059a.f5824k = -1L;
            ArrayList arrayList = new ArrayList(1);
            c0059a.f5825l = arrayList;
            arrayList.add(bVar);
            new ce.a(c0059a);
            throw new yd.c.d("The request yielded a 'null' result while resolving.");
        }
        ce.a aVar = cVar.f22581a;
        this.f25644a = bVar;
        this.f25645b = aVar.f5797c;
        this.f25649f = aVar;
        HashSet hashSetC = aVar.c(bVar);
        if (hashSetC == null) {
            this.f25646c = Collections.EMPTY_SET;
        } else {
            this.f25646c = DesugarCollections.unmodifiableSet(hashSetC);
        }
        if (set == null) {
            this.f25648e = null;
            this.f25647d = false;
        } else {
            Set<fe.d> setUnmodifiableSet = DesugarCollections.unmodifiableSet(set);
            this.f25648e = setUnmodifiableSet;
            this.f25647d = setUnmodifiableSet.isEmpty();
        }
    }

    public final Set<D> a() {
        b bVar;
        ce.a.c cVar = ce.a.c.NO_ERROR;
        ce.a.c cVar2 = this.f25645b;
        if (cVar2 == cVar) {
            bVar = null;
        } else {
            if (this.f25650g == null) {
                this.f25650g = new b(a9.a.e("Asking for ", String.valueOf(this.f25644a), " yielded an error response ", String.valueOf(cVar2)));
            }
            bVar = this.f25650g;
        }
        if (bVar == null) {
            return this.f25646c;
        }
        throw new IllegalStateException("Can not perform operation because the DNS resolution was unsuccessful", bVar);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(d.class.getName());
        sb2.append("\nQuestion: ");
        sb2.append(this.f25644a);
        sb2.append("\nResponse Code: ");
        ce.a.c cVar = this.f25645b;
        sb2.append(cVar);
        sb2.append('\n');
        if (cVar == ce.a.c.NO_ERROR) {
            if (this.f25647d) {
                sb2.append("Results verified via DNSSEC\n");
            }
            Set<fe.d> set = this.f25648e;
            if (set != null && !set.isEmpty()) {
                sb2.append(set);
                sb2.append('\n');
            }
            sb2.append(this.f25649f.f5805l);
        }
        return sb2.toString();
    }
}
