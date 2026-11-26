package zc;

import java.util.concurrent.CancellationException;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class k extends s {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ AtomicIntegerFieldUpdater f37525c = AtomicIntegerFieldUpdater.newUpdater(k.class, "_resumed$volatile");
    private volatile /* synthetic */ int _resumed$volatile;

    public k(i iVar, Throwable th2, boolean z10) {
        if (th2 == null) {
            th2 = new CancellationException("Continuation " + iVar + " was cancelled normally");
        }
        super(th2, z10);
        this._resumed$volatile = 0;
    }
}
