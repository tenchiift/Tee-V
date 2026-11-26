package w2;

import android.os.Handler;
import android.os.Looper;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import u2.i;

/* JADX INFO: loaded from: classes.dex */
public final class b implements w2.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i f36080a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Handler f36081b = new Handler(Looper.getMainLooper());

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f36082c = new a();

    public class a implements Executor {
        public a() {
        }

        @Override // java.util.concurrent.Executor
        public final void execute(Runnable runnable) {
            b.this.f36081b.post(runnable);
        }
    }

    public b(ExecutorService executorService) {
        this.f36080a = new i(executorService);
    }

    public final void a(Runnable runnable) {
        this.f36080a.execute(runnable);
    }
}
