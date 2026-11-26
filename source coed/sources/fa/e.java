package fa;

import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class e implements ea.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ea.c<TResult> f22795a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Executor f22796b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f22797c = new Object();

    public e(a.ExecutorC0226a executorC0226a, ea.c cVar) {
        this.f22795a = cVar;
        this.f22796b = executorC0226a;
    }

    @Override // ea.a
    public final void a(f fVar) {
        if (fVar.d()) {
            this.f22796b.execute(new d(0, this, fVar));
        }
    }
}
