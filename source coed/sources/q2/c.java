package q2;

import java.util.ArrayList;
import k2.k;
import t2.p;

/* JADX INFO: loaded from: classes.dex */
public abstract class c<T> implements p2.a<T> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f31131a = new ArrayList();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public T f31132b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final r2.d<T> f31133c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a f31134d;

    public interface a {
    }

    public c(r2.d<T> dVar) {
        this.f31133c = dVar;
    }

    @Override // p2.a
    public final void a(T t10) {
        this.f31132b = t10;
        e(this.f31134d, t10);
    }

    public abstract boolean b(p pVar);

    public abstract boolean c(T t10);

    public final void d(Iterable<p> iterable) {
        this.f31131a.clear();
        for (p pVar : iterable) {
            if (b(pVar)) {
                this.f31131a.add(pVar.f34066a);
            }
        }
        if (this.f31131a.isEmpty()) {
            this.f31133c.b(this);
        } else {
            r2.d<T> dVar = this.f31133c;
            synchronized (dVar.f31909c) {
                try {
                    if (dVar.f31910d.add(this)) {
                        if (dVar.f31910d.size() == 1) {
                            dVar.f31911e = (T) dVar.a();
                            k kVarC = k.c();
                            int i10 = r2.d.f31906f;
                            String.format("%s: initial state = %s", dVar.getClass().getSimpleName(), dVar.f31911e);
                            kVarC.a(new Throwable[0]);
                            dVar.d();
                        }
                        a(dVar.f31911e);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        e(this.f31134d, this.f31132b);
    }

    public final void e(a aVar, T t10) {
        if (this.f31131a.isEmpty() || aVar == null) {
            return;
        }
        if (t10 == null || c(t10)) {
            ((p2.d) aVar).b(this.f31131a);
            return;
        }
        ArrayList arrayList = this.f31131a;
        p2.d dVar = (p2.d) aVar;
        synchronized (dVar.f30774c) {
            try {
                ArrayList arrayList2 = new ArrayList();
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj = arrayList.get(i10);
                    i10++;
                    String str = (String) obj;
                    if (dVar.a(str)) {
                        k kVarC = k.c();
                        int i11 = p2.d.f30771d;
                        kVarC.a(new Throwable[0]);
                        arrayList2.add(str);
                    }
                }
                p2.c cVar = dVar.f30772a;
                if (cVar != null) {
                    cVar.e(arrayList2);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
