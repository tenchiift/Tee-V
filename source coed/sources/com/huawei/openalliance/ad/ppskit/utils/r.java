package com.huawei.openalliance.ad.ppskit.utils;

import android.os.Looper;
import android.util.SparseArray;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.xw;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public abstract class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f18736a = 7;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18737b = "AsyncExec";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18738c = 3;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f18739d = 3;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f18740e = 1000;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f18741f = 3;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f18742g = 5;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f18743h = 10;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f18744i = 60;
    private static SparseArray<ExecutorService> j;

    public interface a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final int f18745a = 0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final int f18746b = 1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final int f18747c = 2;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final int f18748d = 3;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final int f18749e = 4;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final int f18750f = 5;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static final int f18751g = 6;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final int f18752h = 7;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public static final int f18753i = 8;
        public static final int j = 10;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public static final int f18754k = 11;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public static final int f18755l = 12;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public static final int f18756m = 13;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public static final int f18757n = 14;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public static final int f18758o = 15;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public static final int f18759p = 16;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public static final int f18760q = 17;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public static final int f18761r = 18;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public static final int f18762s = 19;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public static final int f18763t = 20;
        public static final int u = 21;
    }

    static {
        a();
    }

    public static <V> Future<V> a(Callable<V> callable, int i10) {
        return j.get(i10).submit(callable);
    }

    private static synchronized void a() {
        if (j == null) {
            SparseArray<ExecutorService> sparseArray = new SparseArray<>();
            TimeUnit timeUnit = TimeUnit.SECONDS;
            ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(3, 3, 60L, timeUnit, new LinkedBlockingQueue(), new xw("IO"));
            threadPoolExecutor.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor2 = new ThreadPoolExecutor(3, 5, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Net"));
            threadPoolExecutor2.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor3 = new ThreadPoolExecutor(3, 3, 60L, timeUnit, new LinkedBlockingQueue(1000), new xw("Download"), new ThreadPoolExecutor.DiscardOldestPolicy());
            threadPoolExecutor3.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor4 = new ThreadPoolExecutor(3, 3, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Cal"));
            threadPoolExecutor4.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor5 = new ThreadPoolExecutor(0, 1, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Seq"));
            threadPoolExecutor5.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor6 = new ThreadPoolExecutor(0, 1, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Event"));
            threadPoolExecutor6.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor7 = new ThreadPoolExecutor(3, 3, 60L, timeUnit, new LinkedBlockingQueue(), new xw("SyncCall", 10));
            threadPoolExecutor7.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor8 = new ThreadPoolExecutor(0, 3, 60L, timeUnit, new LinkedBlockingQueue(), new xw(com.huawei.openalliance.ad.ppskit.constant.aw.di, 10));
            threadPoolExecutor8.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor9 = new ThreadPoolExecutor(5, 5, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Cmd"));
            threadPoolExecutor9.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor10 = new ThreadPoolExecutor(4, 4, 60L, timeUnit, new LinkedBlockingQueue(), new xw("CmdAdReq", 10));
            threadPoolExecutor10.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor11 = new ThreadPoolExecutor(0, 1, 60L, timeUnit, new LinkedBlockingQueue(), new xw("agDownload"));
            threadPoolExecutor11.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor12 = new ThreadPoolExecutor(0, 1, 60L, timeUnit, new LinkedBlockingQueue(), new xw("DiskCache"));
            threadPoolExecutor12.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor13 = new ThreadPoolExecutor(0, 3, 60L, timeUnit, new LinkedBlockingQueue(), new xw("PreloadSplashNet", 10));
            threadPoolExecutor13.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor14 = new ThreadPoolExecutor(0, 1, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Device"));
            threadPoolExecutor14.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor15 = new ThreadPoolExecutor(0, 2, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Check"));
            threadPoolExecutor15.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor16 = new ThreadPoolExecutor(0, 1, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Tv_Screen_off_On"));
            threadPoolExecutor16.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor17 = new ThreadPoolExecutor(0, 1, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Cache_Insre"));
            threadPoolExecutor17.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor18 = new ThreadPoolExecutor(0, 7, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Media"));
            threadPoolExecutor18.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor19 = new ThreadPoolExecutor(0, 1, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Oaid"));
            threadPoolExecutor19.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor20 = new ThreadPoolExecutor(0, 3, 60L, timeUnit, new LinkedBlockingQueue(), new xw("Cache_webView"));
            threadPoolExecutor20.allowCoreThreadTimeOut(true);
            ThreadPoolExecutor threadPoolExecutor21 = new ThreadPoolExecutor(2, 2, 60L, timeUnit, new LinkedBlockingQueue(), new xw("PPS-FE"));
            threadPoolExecutor21.allowCoreThreadTimeOut(true);
            new ThreadPoolExecutor(0, 1, 60L, timeUnit, new LinkedBlockingQueue(), new xw("oaid_track")).allowCoreThreadTimeOut(true);
            sparseArray.put(0, threadPoolExecutor);
            sparseArray.put(1, threadPoolExecutor2);
            sparseArray.put(4, threadPoolExecutor3);
            sparseArray.put(2, threadPoolExecutor4);
            sparseArray.put(3, threadPoolExecutor5);
            sparseArray.put(5, threadPoolExecutor6);
            sparseArray.put(6, threadPoolExecutor7);
            sparseArray.put(7, threadPoolExecutor8);
            sparseArray.put(8, threadPoolExecutor11);
            sparseArray.put(10, threadPoolExecutor12);
            sparseArray.put(11, threadPoolExecutor9);
            sparseArray.put(12, threadPoolExecutor10);
            sparseArray.put(13, threadPoolExecutor13);
            sparseArray.put(14, threadPoolExecutor14);
            sparseArray.put(15, threadPoolExecutor15);
            sparseArray.put(16, threadPoolExecutor16);
            sparseArray.put(17, threadPoolExecutor17);
            sparseArray.put(18, threadPoolExecutor18);
            sparseArray.put(19, threadPoolExecutor19);
            sparseArray.put(20, threadPoolExecutor20);
            sparseArray.put(21, threadPoolExecutor21);
            j = sparseArray;
        }
    }

    public static void a(Runnable runnable) {
        a(runnable, 0, false);
    }

    public static void a(Runnable runnable, int i10, boolean z10) {
        if (runnable == null) {
            return;
        }
        if (z10 && !b()) {
            new dj(runnable).run();
            return;
        }
        ExecutorService executorService = j.get(i10);
        if (executorService != null) {
            executorService.execute(new dj(runnable));
        } else {
            lw.c(f18737b, "no executor for type: %s", Integer.valueOf(i10));
        }
    }

    public static void b(Runnable runnable) {
        a(runnable, 1, false);
    }

    private static boolean b() {
        Looper mainLooper = Looper.getMainLooper();
        return mainLooper != null && Thread.currentThread() == mainLooper.getThread();
    }

    public static void c(Runnable runnable) {
        a(runnable, 4, false);
    }

    public static void d(Runnable runnable) {
        a(runnable, 2, false);
    }

    public static void e(Runnable runnable) {
        a(runnable, 3, false);
    }

    public static void f(Runnable runnable) {
        a(runnable, 5, false);
    }

    public static void g(Runnable runnable) {
        a(runnable, 8, false);
    }

    public static void h(Runnable runnable) {
        a(runnable, 14, false);
    }

    public static void i(Runnable runnable) {
        a(runnable, 15, false);
    }

    public static void j(Runnable runnable) {
        a(runnable, 16, false);
    }

    public static void k(Runnable runnable) {
        a(runnable, 17, false);
    }

    public static void l(Runnable runnable) {
        a(runnable, 18, false);
    }

    public static void m(Runnable runnable) {
        a(runnable, 19, false);
    }

    public static void n(Runnable runnable) {
        a(runnable, 20, false);
    }

    public static void o(Runnable runnable) {
        a(runnable, 21, false);
    }
}
