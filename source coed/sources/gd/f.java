package gd;

import java.util.concurrent.Executor;
import zc.a1;

/* JADX INFO: loaded from: classes3.dex */
public class f extends a1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a f23498a;

    @Override // zc.y
    public final void P(gc.f fVar, Runnable runnable) {
        a.d(this.f23498a, runnable, 6);
    }

    @Override // zc.y
    public final void Q(gc.f fVar, Runnable runnable) {
        a.d(this.f23498a, runnable, 2);
    }

    @Override // zc.a1
    public final Executor T() {
        return this.f23498a;
    }
}
