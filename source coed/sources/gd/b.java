package gd;

import com.google.android.gms.common.api.internal.n;
import ed.a0;
import java.util.concurrent.Executor;
import zc.a1;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends a1 implements Executor {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f23494a = new b();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final y f23495b;

    static {
        j jVar = j.f23510a;
        int i10 = a0.f22522a;
        if (64 >= i10) {
            i10 = 64;
        }
        f23495b = jVar.S(n.i(i10, 12, "kotlinx.coroutines.io.parallelism"));
    }

    @Override // zc.y
    public final void P(gc.f fVar, Runnable runnable) {
        f23495b.P(fVar, runnable);
    }

    @Override // zc.y
    public final void Q(gc.f fVar, Runnable runnable) {
        f23495b.Q(fVar, runnable);
    }

    @Override // zc.y
    public final y S(int i10) {
        return j.f23510a.S(1);
    }

    @Override // zc.a1
    public final Executor T() {
        return this;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        throw new IllegalStateException("Cannot be invoked on Dispatchers.IO");
    }

    @Override // java.util.concurrent.Executor
    public final void execute(Runnable runnable) {
        P(gc.g.f23466a, runnable);
    }

    @Override // zc.y
    public final String toString() {
        return "Dispatchers.IO";
    }
}
