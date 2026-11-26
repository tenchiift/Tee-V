package s3;

import android.util.Log;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;

/* JADX INFO: loaded from: classes.dex */
public final class h implements Executor {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Executor f32397a;

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Runnable f32398a;

        public a(Runnable runnable) {
            this.f32398a = runnable;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f32398a.run();
            } catch (Exception e10) {
                Log.e("TransportRuntime.".concat("Executor"), "Background execution failure.", e10);
            }
        }
    }

    public h(ExecutorService executorService) {
        this.f32397a = executorService;
    }

    @Override // java.util.concurrent.Executor
    public final void execute(Runnable runnable) {
        this.f32397a.execute(new a(runnable));
    }
}
