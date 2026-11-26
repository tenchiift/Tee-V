package l2;

import androidx.lifecycle.x;
import k2.n;

/* JADX INFO: loaded from: classes.dex */
public final class b implements n {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x<n.a> f27067c = new x();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final v2.c<n.a.c> f27068d = new v2.c();

    public b() {
        a(n.f26183b);
    }

    public final void a(n.a aVar) {
        this.f27067c.j(aVar);
        boolean z10 = aVar instanceof n.a.c;
        v2.c<n.a.c> cVar = this.f27068d;
        if (z10) {
            cVar.i((n.a.c) aVar);
        } else if (aVar instanceof n.a.C0259a) {
            cVar.j(((n.a.C0259a) aVar).f26184a);
        }
    }
}
