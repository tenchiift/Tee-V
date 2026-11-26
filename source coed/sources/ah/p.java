package ah;

import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes4.dex */
public abstract class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public ScheduledThreadPoolExecutor f955a;

    public static void d(p pVar, long j, Runnable runnable, int i10) {
        Integer num = 100;
        pVar.b(new n((i10 & 4) == 0, runnable, pVar), num.longValue(), j);
    }

    public abstract void a();

    public final synchronized void b(Runnable runnable, long j, long j10) {
        try {
            ScheduledThreadPoolExecutor scheduledThreadPoolExecutor = this.f955a;
            ScheduledThreadPoolExecutor scheduledThreadPoolExecutor2 = null;
            if (scheduledThreadPoolExecutor == null) {
                scheduledThreadPoolExecutor = null;
            }
            if (scheduledThreadPoolExecutor.isShutdown()) {
                return;
            }
            o oVar = new o(runnable, 0);
            if (j10 > 0) {
                ScheduledThreadPoolExecutor scheduledThreadPoolExecutor3 = this.f955a;
                (scheduledThreadPoolExecutor3 == null ? null : scheduledThreadPoolExecutor3).scheduleWithFixedDelay(oVar, Math.max(j, 100L), j10, TimeUnit.MILLISECONDS);
            } else {
                ScheduledThreadPoolExecutor scheduledThreadPoolExecutor4 = this.f955a;
                if (scheduledThreadPoolExecutor4 != null) {
                    scheduledThreadPoolExecutor2 = scheduledThreadPoolExecutor4;
                }
                scheduledThreadPoolExecutor2.schedule(oVar, Math.max(j, 100L), TimeUnit.MILLISECONDS);
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public abstract void c();
}
