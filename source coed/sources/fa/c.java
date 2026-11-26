package fa;

import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class c implements ea.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ea.b f22789a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Executor f22790b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f22791c = new Object();

    public c(a.ExecutorC0226a executorC0226a, ea.b bVar) {
        this.f22789a = bVar;
        this.f22790b = executorC0226a;
    }

    @Override // ea.a
    public final void a(f fVar) {
        if (fVar.d()) {
            return;
        }
        this.f22790b.execute(new b(this, fVar));
    }
}
