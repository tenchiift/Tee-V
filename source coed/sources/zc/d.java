package zc;

import java.util.concurrent.locks.LockSupport;

/* JADX INFO: loaded from: classes3.dex */
public final class d extends a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Thread f37479d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final w0 f37480e;

    public d(gc.f fVar, Thread thread, w0 w0Var) {
        super(fVar, true);
        this.f37479d = thread;
        this.f37480e = w0Var;
    }

    @Override // zc.p1
    public final void y(Object obj) {
        Thread threadCurrentThread = Thread.currentThread();
        Thread thread = this.f37479d;
        if (kotlin.jvm.internal.l.a(threadCurrentThread, thread)) {
            return;
        }
        LockSupport.unpark(thread);
    }
}
