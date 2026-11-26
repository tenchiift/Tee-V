package ed;

import java.util.concurrent.CancellationException;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import zc.c2;
import zc.g0;
import zc.p0;
import zc.w0;

/* JADX INFO: loaded from: classes3.dex */
public final class h extends p0 implements ic.d, gc.d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f22543h = AtomicReferenceFieldUpdater.newUpdater(h.class, Object.class, "_reusableCancellableContinuation$volatile");
    private volatile /* synthetic */ Object _reusableCancellableContinuation$volatile;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final zc.y f22544d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ic.c f22545e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f22546f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Object f22547g;

    public h(zc.y yVar, ic.c cVar) {
        super(-1);
        this.f22544d = yVar;
        this.f22545e = cVar;
        this.f22546f = i.f22548a;
        this.f22547g = cVar.getContext().fold(0, b0.f22525b);
    }

    @Override // zc.p0
    public final void a(Object obj, CancellationException cancellationException) {
        if (obj instanceof zc.t) {
            throw null;
        }
    }

    @Override // zc.p0
    public final gc.d<T> c() {
        return this;
    }

    @Override // zc.p0
    public final Object g() {
        Object obj = this.f22546f;
        this.f22546f = i.f22548a;
        return obj;
    }

    @Override // ic.d
    public final ic.d getCallerFrame() {
        ic.c cVar = this.f22545e;
        if (androidx.mediarouter.media.x.e(cVar)) {
            return cVar;
        }
        return null;
    }

    @Override // gc.d
    public final gc.f getContext() {
        return this.f22545e.getContext();
    }

    @Override // gc.d
    public final void resumeWith(Object obj) {
        ic.c cVar = this.f22545e;
        gc.f context = cVar.getContext();
        Throwable thA = cc.k.a(obj);
        Object sVar = thA == null ? obj : new zc.s(thA, false);
        zc.y yVar = this.f22544d;
        if (yVar.R()) {
            this.f22546f = sVar;
            this.f37534c = 0;
            yVar.P(context, this);
            return;
        }
        w0 w0VarA = c2.a();
        if (w0VarA.f37567a >= 4294967296L) {
            this.f22546f = sVar;
            this.f37534c = 0;
            w0VarA.U(this);
            return;
        }
        w0VarA.V(true);
        try {
            gc.f context2 = cVar.getContext();
            Object objB = b0.b(context2, this.f22547g);
            try {
                cVar.resumeWith(obj);
                cc.r rVar = cc.r.f5602a;
                b0.a(context2, objB);
                while (w0VarA.X()) {
                }
            } catch (Throwable th2) {
                b0.a(context2, objB);
                throw th2;
            }
        } catch (Throwable th3) {
            try {
                f(th3, null);
            } finally {
                w0VarA.T(true);
            }
        }
    }

    public final String toString() {
        return "DispatchedContinuation[" + this.f22544d + ", " + g0.e(this.f22545e) + ']';
    }
}
