package v1;

import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public abstract class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicBoolean f34958a = new AtomicBoolean(false);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f34959b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile a2.e f34960c;

    public k(g gVar) {
        this.f34959b = gVar;
    }

    public final a2.e a() {
        this.f34959b.a();
        if (!this.f34958a.compareAndSet(false, true)) {
            String strB = b();
            g gVar = this.f34959b;
            gVar.a();
            gVar.b();
            return new a2.e(((a2.a) gVar.f34924c.I()).f262a.compileStatement(strB));
        }
        if (this.f34960c == null) {
            String strB2 = b();
            g gVar2 = this.f34959b;
            gVar2.a();
            gVar2.b();
            this.f34960c = new a2.e(((a2.a) gVar2.f34924c.I()).f262a.compileStatement(strB2));
        }
        return this.f34960c;
    }

    public abstract String b();

    public final void c(a2.e eVar) {
        if (eVar == this.f34960c) {
            this.f34958a.set(false);
        }
    }
}
