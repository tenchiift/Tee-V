package k2;

import java.util.concurrent.CancellationException;

/* JADX INFO: loaded from: classes.dex */
public final class i extends kotlin.jvm.internal.m implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ j<Object> f26171a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(j<Object> jVar) {
        super(1);
        this.f26171a = jVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        Throwable th2 = (Throwable) obj;
        j<Object> jVar = this.f26171a;
        if (th2 == null) {
            if (!jVar.f26172a.isDone()) {
                throw new IllegalArgumentException("Failed requirement.");
            }
        } else if (th2 instanceof CancellationException) {
            jVar.f26172a.cancel(true);
        } else {
            v2.c<R> cVar = jVar.f26172a;
            Throwable cause = th2.getCause();
            if (cause != null) {
                th2 = cause;
            }
            cVar.j(th2);
        }
        return cc.r.f5602a;
    }
}
