package fa;

import android.os.Handler;
import android.os.Looper;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f22782b = new a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f22783c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f22784d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ExecutorC0226a f22785a = new ExecutorC0226a();

    /* JADX INFO: renamed from: fa.a$a, reason: collision with other inner class name */
    public static class ExecutorC0226a implements Executor {
        @Override // java.util.concurrent.Executor
        public final void execute(Runnable runnable) {
            new Handler(Looper.getMainLooper()).post(runnable);
        }
    }

    static {
        int iAvailableProcessors = Runtime.getRuntime().availableProcessors();
        f22783c = iAvailableProcessors + 1;
        f22784d = (iAvailableProcessors * 2) + 1;
    }
}
