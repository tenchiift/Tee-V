package w3;

import i7.u;
import java.util.concurrent.Executor;
import t3.e;
import x3.m;

/* JADX INFO: loaded from: classes.dex */
public final class c implements u3.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final bc.a<Executor> f36093a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final bc.a<e> f36094b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final u f36095c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final bc.a<y3.c> f36096d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final bc.a<z3.b> f36097e;

    public c(bc.a aVar, bc.a aVar2, u uVar, bc.a aVar3, bc.a aVar4) {
        this.f36093a = aVar;
        this.f36094b = aVar2;
        this.f36095c = uVar;
        this.f36096d = aVar3;
        this.f36097e = aVar4;
    }

    @Override // bc.a
    public final Object get() {
        return new b((Executor) this.f36093a.get(), (e) this.f36094b.get(), (m) this.f36095c.get(), (y3.c) this.f36096d.get(), (z3.b) this.f36097e.get());
    }
}
