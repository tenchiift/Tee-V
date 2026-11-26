package androidx.work;

import android.content.Context;
import cc.l;
import cc.r;
import gc.d;
import ic.e;
import ic.i;
import java.util.concurrent.ExecutionException;
import k2.g;
import k2.j;
import pc.p;
import zc.c0;
import zc.d0;
import zc.f;
import zc.m1;
import zc.q;
import zc.r0;
import zc.y;

/* JADX INFO: loaded from: classes.dex */
public abstract class CoroutineWorker extends ListenableWorker {
    private final y coroutineContext;
    private final v2.c<ListenableWorker.a> future;
    private final q job;

    public static final class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            if (CoroutineWorker.this.getFuture$work_runtime_ktx_release().f34965a instanceof v2.a.b) {
                CoroutineWorker.this.getJob$work_runtime_ktx_release().a(null);
            }
        }
    }

    @e(c = "androidx.work.CoroutineWorker$getForegroundInfoAsync$1", f = "CoroutineWorker.kt", l = {134}, m = "invokeSuspend")
    public static final class b extends i implements p<c0, d<? super r>, Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public j f4242a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f4243b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ j<g> f4244c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ CoroutineWorker f4245d;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public b(j<g> jVar, CoroutineWorker coroutineWorker, d<? super b> dVar) {
            super(2, dVar);
            this.f4244c = jVar;
            this.f4245d = coroutineWorker;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new b(this.f4244c, this.f4245d, dVar);
        }

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            return ((b) create((c0) obj, (d) obj2)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            j<g> jVar;
            int i10 = this.f4243b;
            if (i10 == 0) {
                l.a(obj);
                jVar = this.f4244c;
                this.f4242a = jVar;
                this.f4243b = 1;
                obj = this.f4245d.getForegroundInfo(this);
                hc.a aVar = hc.a.f23978a;
                if (obj == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                jVar = this.f4242a;
                l.a(obj);
            }
            jVar.f26172a.i(obj);
            return r.f5602a;
        }
    }

    @e(c = "androidx.work.CoroutineWorker$startWork$1", f = "CoroutineWorker.kt", l = {68}, m = "invokeSuspend")
    public static final class c extends i implements p<c0, d<? super r>, Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f4246a;

        public c(d<? super c> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return CoroutineWorker.this.new c(dVar);
        }

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            return ((c) create((c0) obj, (d) obj2)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.f4246a;
            CoroutineWorker coroutineWorker = CoroutineWorker.this;
            try {
                if (i10 == 0) {
                    l.a(obj);
                    this.f4246a = 1;
                    obj = coroutineWorker.doWork(this);
                    hc.a aVar = hc.a.f23978a;
                    if (obj == aVar) {
                        return aVar;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    l.a(obj);
                }
                coroutineWorker.getFuture$work_runtime_ktx_release().i((ListenableWorker.a) obj);
            } catch (Throwable th2) {
                coroutineWorker.getFuture$work_runtime_ktx_release().j(th2);
            }
            return r.f5602a;
        }
    }

    public CoroutineWorker(Context context, WorkerParameters workerParameters) {
        super(context, workerParameters);
        this.job = new m1();
        v2.c<ListenableWorker.a> cVar = new v2.c();
        this.future = cVar;
        cVar.a(new a(), ((w2.b) getTaskExecutor()).f36080a);
        this.coroutineContext = r0.f37554a;
    }

    public static /* synthetic */ void getCoroutineContext$annotations() {
    }

    public static /* synthetic */ Object getForegroundInfo$suspendImpl(CoroutineWorker coroutineWorker, d dVar) {
        throw new IllegalStateException("Not implemented");
    }

    public abstract Object doWork(d<? super ListenableWorker.a> dVar);

    public y getCoroutineContext() {
        return this.coroutineContext;
    }

    public Object getForegroundInfo(d<? super g> dVar) {
        return getForegroundInfo$suspendImpl(this, dVar);
    }

    @Override // androidx.work.ListenableWorker
    public final t9.a<g> getForegroundInfoAsync() {
        m1 m1Var = new m1();
        ed.e eVarA = d0.a(getCoroutineContext().plus(m1Var));
        j jVar = new j(m1Var);
        f.b(eVarA, null, new b(jVar, this, null), 3);
        return jVar;
    }

    public final v2.c<ListenableWorker.a> getFuture$work_runtime_ktx_release() {
        return this.future;
    }

    public final q getJob$work_runtime_ktx_release() {
        return this.job;
    }

    @Override // androidx.work.ListenableWorker
    public final void onStopped() {
        super.onStopped();
        this.future.cancel(false);
    }

    public final Object setForeground(g gVar, d<? super r> dVar) throws Throwable {
        Object objR;
        t9.a<Void> foregroundAsync = setForegroundAsync(gVar);
        if (foregroundAsync.isDone()) {
            try {
                objR = foregroundAsync.get();
            } catch (ExecutionException e10) {
                Throwable cause = e10.getCause();
                if (cause == null) {
                    throw e10;
                }
                throw cause;
            }
        } else {
            zc.i iVar = new zc.i(1, androidx.appcompat.widget.i.n(dVar));
            iVar.s();
            foregroundAsync.a(new j8.b(1, iVar, foregroundAsync), k2.e.f26161a);
            objR = iVar.r();
        }
        return objR == hc.a.f23978a ? objR : r.f5602a;
    }

    public final Object setProgress(androidx.work.b bVar, d<? super r> dVar) throws Throwable {
        Object objR;
        t9.a<Void> progressAsync = setProgressAsync(bVar);
        if (progressAsync.isDone()) {
            try {
                objR = progressAsync.get();
            } catch (ExecutionException e10) {
                Throwable cause = e10.getCause();
                if (cause == null) {
                    throw e10;
                }
                throw cause;
            }
        } else {
            zc.i iVar = new zc.i(1, androidx.appcompat.widget.i.n(dVar));
            iVar.s();
            progressAsync.a(new j8.b(1, iVar, progressAsync), k2.e.f26161a);
            objR = iVar.r();
        }
        return objR == hc.a.f23978a ? objR : r.f5602a;
    }

    @Override // androidx.work.ListenableWorker
    public final t9.a<ListenableWorker.a> startWork() {
        f.b(d0.a(getCoroutineContext().plus(this.job)), null, new c(null), 3);
        return this.future;
    }
}
