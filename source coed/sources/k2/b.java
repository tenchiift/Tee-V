package k2;

import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public final class b implements ThreadFactory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicInteger f26147a = new AtomicInteger(0);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ boolean f26148b;

    public b(boolean z10) {
        this.f26148b = z10;
    }

    @Override // java.util.concurrent.ThreadFactory
    public final Thread newThread(Runnable runnable) {
        StringBuilder sbD = androidx.appcompat.app.q.d(this.f26148b ? "WM.task-" : "androidx.work-");
        sbD.append(this.f26147a.incrementAndGet());
        return new Thread(runnable, sbD.toString());
    }
}
