package qd;

import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes3.dex */
public final class c implements ThreadFactory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f31633a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AtomicInteger f31634b = new AtomicInteger(1);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ThreadGroup f31635c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f31636d;

    public c(String str, int i10) {
        ThreadGroup threadGroup;
        this.f31636d = i10;
        this.f31633a = "mmupnp-".concat(str);
        SecurityManager securityManager = System.getSecurityManager();
        this.f31635c = (securityManager == null || (threadGroup = securityManager.getThreadGroup()) == null) ? Thread.currentThread().getThreadGroup() : threadGroup;
    }

    @Override // java.util.concurrent.ThreadFactory
    public final Thread newThread(Runnable runnable) {
        Thread thread = new Thread(this.f31635c, runnable, this.f31633a + this.f31634b.getAndIncrement());
        int priority = thread.getPriority();
        int i10 = this.f31636d;
        if (priority != i10) {
            thread.setPriority(i10);
        }
        return thread;
    }
}
