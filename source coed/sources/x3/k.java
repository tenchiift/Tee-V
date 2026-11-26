package x3;

import android.content.Context;
import i7.u;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class k implements u3.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final bc.a<Context> f36656a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final bc.a<t3.e> f36657b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final bc.a<y3.c> f36658c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final u f36659d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final bc.a<Executor> f36660e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final bc.a<z3.b> f36661f;

    public k(bc.a aVar, bc.a aVar2, bc.a aVar3, u uVar, bc.a aVar4, bc.a aVar5) {
        this.f36656a = aVar;
        this.f36657b = aVar2;
        this.f36658c = aVar3;
        this.f36659d = uVar;
        this.f36660e = aVar4;
        this.f36661f = aVar5;
    }

    @Override // bc.a
    public final Object get() {
        return new j((Context) this.f36656a.get(), (t3.e) this.f36657b.get(), (y3.c) this.f36658c.get(), (m) this.f36659d.get(), (Executor) this.f36660e.get(), (z3.b) this.f36661f.get(), new a4.c());
    }
}
