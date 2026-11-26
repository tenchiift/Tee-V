package qd;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;
import kd.n;
import kd.s;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements s {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final long f31628c = n.f26475b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicReference<ExecutorService> f31629a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f31630b;

    public a(ExecutorService executorService, boolean z10) {
        this.f31630b = z10;
        this.f31629a = new AtomicReference<>(executorService);
    }

    @Override // kd.s
    public final boolean execute(Runnable runnable) {
        ExecutorService executorService = this.f31629a.get();
        if (executorService != null) {
            try {
                executorService.execute(runnable);
                return true;
            } catch (RejectedExecutionException unused) {
            }
        }
        return false;
    }

    @Override // kd.s
    public final void terminate() {
        ExecutorService andSet = this.f31629a.getAndSet(null);
        if (andSet != null) {
            if (!this.f31630b) {
                andSet.shutdownNow();
                return;
            }
            try {
                andSet.shutdown();
                if (andSet.awaitTermination(f31628c, TimeUnit.MILLISECONDS)) {
                    return;
                }
                andSet.shutdownNow();
            } catch (InterruptedException unused) {
                andSet.shutdownNow();
                androidx.lifecycle.s.x();
            }
        }
    }
}
