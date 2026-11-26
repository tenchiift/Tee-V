package u2;

import android.annotation.SuppressLint;
import android.content.Context;
import androidx.work.ListenableWorker;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class m implements Runnable {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final /* synthetic */ int f34584g = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final v2.c<Void> f34585a = new v2.c();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f34586b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final t2.p f34587c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ListenableWorker f34588d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final o f34589e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final w2.a f34590f;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ v2.c f34591a;

        public a(v2.c cVar) {
            this.f34591a = cVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            this.f34591a.k(m.this.f34588d.getForegroundInfoAsync());
        }
    }

    public class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ v2.c f34593a;

        public b(v2.c cVar) {
            this.f34593a = cVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            m mVar = m.this;
            v2.c<Void> cVar = mVar.f34585a;
            ListenableWorker listenableWorker = mVar.f34588d;
            t2.p pVar = mVar.f34587c;
            try {
                k2.g gVar = (k2.g) this.f34593a.get();
                if (gVar == null) {
                    throw new IllegalStateException("Worker was marked important (" + pVar.f34068c + ") but did not provide ForegroundInfo");
                }
                k2.k kVarC = k2.k.c();
                int i10 = m.f34584g;
                String str = pVar.f34068c;
                kVarC.a(new Throwable[0]);
                listenableWorker.setRunInForeground(true);
                o oVar = mVar.f34589e;
                Context context = mVar.f34586b;
                UUID id2 = listenableWorker.getId();
                oVar.getClass();
                v2.c cVar2 = new v2.c();
                ((w2.b) oVar.f34600a).a(new n(oVar, cVar2, id2, gVar, context));
                cVar.k(cVar2);
            } catch (Throwable th2) {
                cVar.j(th2);
            }
        }
    }

    static {
        k2.k.e("WorkForegroundRunnable");
    }

    @SuppressLint({"LambdaLast"})
    public m(Context context, t2.p pVar, ListenableWorker listenableWorker, o oVar, w2.b bVar) {
        this.f34586b = context;
        this.f34587c = pVar;
        this.f34588d = listenableWorker;
        this.f34589e = oVar;
        this.f34590f = bVar;
    }

    @Override // java.lang.Runnable
    @SuppressLint({"UnsafeExperimentalUsageError"})
    public final void run() {
        if (!this.f34587c.f34081q || p0.a.a()) {
            this.f34585a.i(null);
            return;
        }
        v2.c cVar = new v2.c();
        w2.b bVar = (w2.b) this.f34590f;
        bVar.f36082c.execute(new a(cVar));
        cVar.a(new b(cVar), bVar.f36082c);
    }
}
