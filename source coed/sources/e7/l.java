package e7;

import ah.o2;
import c5.n1;
import d7.j0;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p f22417a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f22418b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ long f22419c;

    public /* synthetic */ l(p pVar, Object obj, long j) {
        this.f22417a = pVar;
        this.f22418b = obj;
        this.f22419c = j;
    }

    @Override // java.lang.Runnable
    public final void run() {
        n1.b bVar = this.f22417a.f22431b;
        int i10 = j0.f21513a;
        n1 n1Var = n1.this;
        d5.a aVar = n1Var.f5157l;
        d5.b.a aVarE0 = aVar.e0();
        Object obj = this.f22418b;
        aVar.f0(aVarE0, 1027, new o2(aVarE0, obj, this.f22419c));
        if (n1Var.f5166v == obj) {
            Iterator<j> it = n1Var.f5153g.iterator();
            while (it.hasNext()) {
                it.next().c();
            }
        }
    }
}
