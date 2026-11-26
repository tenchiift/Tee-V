package zc;

import java.util.concurrent.CancellationException;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlinx.coroutines.InterruptibleKt$runInterruptible$2", f = "Interruptible.kt", l = {}, m = "invokeSuspend")
public final class g1 extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public /* synthetic */ Object f37497a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.a<Object> f37498b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g1(pc.a<Object> aVar, gc.d<? super g1> dVar) {
        super(2, dVar);
        this.f37498b = aVar;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        g1 g1Var = new g1(this.f37498b, dVar);
        g1Var.f37497a = obj;
        return g1Var;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((g1) create((c0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) throws Throwable {
        int i10;
        cc.l.a(obj);
        gc.f coroutineContext = ((c0) this.f37497a).getCoroutineContext();
        pc.a<Object> aVar = this.f37498b;
        try {
            j1 j1VarJ = a1.h.j(coroutineContext);
            d2 d2Var = new d2(j1VarJ);
            d2Var.f37484c = j1VarJ instanceof p1 ? ((p1) j1VarJ).V(true, true, d2Var) : j1VarJ.K(true, true, new n1(1, d2Var, f1.class, "invoke", "invoke(Ljava/lang/Throwable;)V", 0));
            AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = d2.f37481d;
            do {
                i10 = atomicIntegerFieldUpdater.get(d2Var);
                if (i10 != 0) {
                    if (i10 == 2 || i10 == 3) {
                        break;
                        break;
                    }
                    d2.c(i10);
                    throw null;
                }
            } while (!atomicIntegerFieldUpdater.compareAndSet(d2Var, i10, 0));
            try {
                return aVar.invoke();
            } finally {
                d2Var.b();
            }
        } catch (InterruptedException e10) {
            throw new CancellationException("Blocking call was interrupted due to parent cancellation").initCause(e10);
        }
    }
}
