package ah;

import android.util.SparseArray;
import defpackage.nl;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes4.dex */
public final class e2 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f762b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static boolean f763c;
    public static ScheduledThreadPoolExecutor j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static boolean f770k;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final e2 f761a = new e2();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final p2 f764d = new p2();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final i0 f765e = new i0();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final v0 f766f = new v0();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final q5 f767g = new q5();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final d5 f768h = new d5();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final v1 f769i = new v1();

    public static final class a implements ThreadFactory {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final AtomicInteger f771a = new AtomicInteger();

        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return new Thread(runnable, androidx.appcompat.view.menu.r.f(this.f771a.incrementAndGet(), "exec-"));
        }
    }

    static {
        c();
    }

    public static void a(ScheduledThreadPoolExecutor scheduledThreadPoolExecutor) {
        if (scheduledThreadPoolExecutor == null) {
            return;
        }
        Iterator it = Arrays.asList(f764d, f769i, f765e, f766f, f767g, f768h).iterator();
        while (it.hasNext()) {
            ((p) it.next()).f955a = scheduledThreadPoolExecutor;
        }
    }

    public static ag.y b(wc.h hVar, pc.l lVar, int i10) throws InterruptedException {
        ag.y yVar = new ag.y();
        g gVar = new g(1, lVar, yVar);
        if (hVar.iterator().hasNext()) {
            if (i10 <= 1) {
                Iterator it = hVar.iterator();
                while (it.hasNext()) {
                    gVar.invoke(it.next());
                }
            } else {
                ExecutorService executorServiceNewFixedThreadPool = Executors.newFixedThreadPool(i10);
                Iterator it2 = hVar.iterator();
                while (it2.hasNext()) {
                    executorServiceNewFixedThreadPool.execute(new a2(0, gVar, it2.next()));
                }
                executorServiceNewFixedThreadPool.shutdown();
                executorServiceNewFixedThreadPool.awaitTermination(Long.MAX_VALUE, TimeUnit.NANOSECONDS);
            }
        }
        return yVar;
    }

    public static ScheduledThreadPoolExecutor c() {
        ScheduledThreadPoolExecutor scheduledThreadPoolExecutor = new ScheduledThreadPoolExecutor(Math.max(4, Runtime.getRuntime().availableProcessors()));
        scheduledThreadPoolExecutor.setThreadFactory(new a());
        scheduledThreadPoolExecutor.setMaximumPoolSize(Math.max(12, Runtime.getRuntime().availableProcessors() * 2));
        scheduledThreadPoolExecutor.setExecuteExistingDelayedTasksAfterShutdownPolicy(false);
        j = scheduledThreadPoolExecutor;
        return scheduledThreadPoolExecutor;
    }

    public static void d(List list, int i10, pc.l lVar) throws InterruptedException {
        if (i10 <= 1 || list.size() <= 1) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                try {
                    if (((Number) lVar.invoke(it.next())).intValue() == 2) {
                        return;
                    }
                } catch (InterruptedException unused) {
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            }
            return;
        }
        AtomicBoolean atomicBoolean = new AtomicBoolean(true);
        int iMin = Math.min(list.size(), i10);
        LinkedList[] linkedListArr = new LinkedList[iMin];
        for (int i11 = 0; i11 < iMin; i11++) {
            linkedListArr[i11] = new LinkedList();
        }
        int i12 = 0;
        for (Object obj : list) {
            int i13 = i12 + 1;
            if (i12 < 0) {
                dc.l.N();
                throw null;
            }
            linkedListArr[i12 % iMin].add(obj);
            i12 = i13;
        }
        ExecutorService executorServiceNewFixedThreadPool = Executors.newFixedThreadPool(iMin);
        for (int i14 = 0; i14 < iMin; i14++) {
            executorServiceNewFixedThreadPool.execute(new d2(atomicBoolean, linkedListArr[i14], lVar, 0));
        }
        executorServiceNewFixedThreadPool.shutdown();
        executorServiceNewFixedThreadPool.awaitTermination(Long.MAX_VALUE, TimeUnit.NANOSECONDS);
    }

    public static void e(Number number, pc.a aVar) {
        ScheduledThreadPoolExecutor scheduledThreadPoolExecutor = j;
        if (scheduledThreadPoolExecutor == null || scheduledThreadPoolExecutor.isShutdown()) {
            return;
        }
        scheduledThreadPoolExecutor.schedule(new ag.f0(aVar, 1), number.longValue(), TimeUnit.MILLISECONDS);
    }

    public static /* synthetic */ void f(e2 e2Var, pc.a aVar) {
        e2Var.getClass();
        e(10, aVar);
    }

    public static void g() {
        f770k = true;
        ag.x<SparseArray<String>> xVar = lg.a.f27900a;
        nl.f29247a.l();
        lg.a.f27901b = true;
        e(Long.valueOf(ag.h0.m(ag.h0.t(10), ag.h0.t(25))), new e(2));
    }

    public static void h(long j10) {
        f763c = true;
        ScheduledThreadPoolExecutor scheduledThreadPoolExecutor = j;
        if (scheduledThreadPoolExecutor == null) {
            scheduledThreadPoolExecutor = new ScheduledThreadPoolExecutor(1);
        }
        if (scheduledThreadPoolExecutor.isShutdown()) {
            return;
        }
        scheduledThreadPoolExecutor.schedule(new z1(), j10, TimeUnit.MILLISECONDS);
    }

    public static void i(e2 e2Var) {
        Integer num = 2;
        double d10 = 1000L;
        Integer num2 = 20;
        long jM = ag.h0.m((long) (num.doubleValue() * d10), (long) (num2.doubleValue() * d10));
        e2Var.getClass();
        h(jM);
    }
}
