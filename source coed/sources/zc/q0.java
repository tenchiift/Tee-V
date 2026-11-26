package zc;

import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes3.dex */
public final class q0 implements Executor {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y f37546a;

    public q0(y yVar) {
        this.f37546a = yVar;
    }

    @Override // java.util.concurrent.Executor
    public final void execute(Runnable runnable) {
        y yVar = this.f37546a;
        if (yVar.R()) {
            yVar.P(gc.g.f23466a, runnable);
        } else {
            runnable.run();
        }
    }

    public final String toString() {
        return this.f37546a.toString();
    }
}
