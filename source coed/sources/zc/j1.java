package zc;

import java.util.concurrent.CancellationException;

/* JADX INFO: loaded from: classes3.dex */
public interface j1 extends gc.f.b {

    public static final class a implements gc.f.c<j1> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ a f37523a = new a();
    }

    s0 K(boolean z10, boolean z11, n1 n1Var);

    void a(CancellationException cancellationException);

    j1 getParent();

    boolean isActive();

    boolean isCancelled();

    CancellationException q();

    m s(p1 p1Var);

    boolean start();

    s0 w(pc.l<? super Throwable, cc.r> lVar);

    boolean x();
}
