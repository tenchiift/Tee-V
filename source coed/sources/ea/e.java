package ea;

import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final e f22455c = new e();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ThreadPoolExecutor f22456a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final fa.a.ExecutorC0226a f22457b;

    public e() {
        fa.a aVar = fa.a.f22782b;
        ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(fa.a.f22783c, fa.a.f22784d, 1L, TimeUnit.SECONDS, new LinkedBlockingQueue());
        threadPoolExecutor.allowCoreThreadTimeOut(true);
        this.f22456a = threadPoolExecutor;
        this.f22457b = fa.a.f22782b.f22785a;
    }
}
