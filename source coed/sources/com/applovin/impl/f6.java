package com.applovin.impl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class f6 {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final ExecutorService f6637r = Executors.newFixedThreadPool(4);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6638a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f6639b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final ScheduledThreadPoolExecutor f6640c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final ScheduledThreadPoolExecutor f6641d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final ScheduledThreadPoolExecutor f6642e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final ScheduledThreadPoolExecutor f6643f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final ScheduledThreadPoolExecutor f6644g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final ScheduledThreadPoolExecutor f6645h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final ScheduledThreadPoolExecutor f6646i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private ExecutorService f6647k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private ExecutorService f6648l;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f6651o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f6652p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private final boolean f6653q;
    private final Map j = new HashMap();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final List f6649m = new ArrayList(5);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private final Object f6650n = new Object();

    public static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f6654a;

        static {
            int[] iArr = new int[b.values().length];
            f6654a = iArr;
            try {
                iArr[b.CORE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f6654a[b.CACHING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f6654a[b.MEDIATION.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f6654a[b.TIMEOUT.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    public enum b {
        CORE,
        CACHING,
        MEDIATION,
        TIMEOUT,
        OTHER
    }

    public static class c extends e {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private final long f6661f;

        public c(com.applovin.impl.sdk.l lVar, k5 k5Var, b bVar, long j) {
            super(lVar, k5Var, bVar);
            this.f6661f = j;
        }
    }

    public class d implements ThreadFactory {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f6662a;

        public class a implements Thread.UncaughtExceptionHandler {
            public a() {
            }

            @Override // java.lang.Thread.UncaughtExceptionHandler
            public void uncaughtException(Thread thread, Throwable th2) {
                com.applovin.impl.sdk.p unused = f6.this.f6639b;
                if (com.applovin.impl.sdk.p.a()) {
                    f6.this.f6639b.a("TaskManager", "Caught unhandled exception", th2);
                }
            }
        }

        public d(String str) {
            this.f6662a = str;
        }

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            Thread thread = new Thread(runnable, "AppLovinSdk:" + this.f6662a);
            thread.setDaemon(true);
            thread.setPriority(((Integer) f6.this.f6638a.a(z4.Q)).intValue());
            thread.setUncaughtExceptionHandler(new a());
            return thread;
        }
    }

    public static class e implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final com.applovin.impl.sdk.l f6665a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final String f6666b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final com.applovin.impl.sdk.p f6667c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        protected final k5 f6668d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        protected final b f6669e;

        public e(com.applovin.impl.sdk.l lVar, k5 k5Var, b bVar) {
            this.f6665a = lVar;
            this.f6667c = lVar.Q();
            this.f6666b = k5Var.c();
            this.f6668d = k5Var;
            this.f6669e = bVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                p0.a();
                if (!this.f6665a.G0() || this.f6668d.d()) {
                    ScheduledFuture scheduledFutureB = this.f6668d.b(Thread.currentThread(), ((Long) this.f6665a.a(z4.f9169v)).longValue());
                    this.f6668d.run();
                    if (scheduledFutureB != null) {
                        scheduledFutureB.cancel(false);
                    }
                } else {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6667c.d(this.f6666b, "Task re-scheduled...");
                    }
                    this.f6665a.s0().a(this.f6668d, this.f6669e, 2000L);
                }
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6667c.d(this.f6666b, this.f6669e + " queue finished task " + this.f6668d.c());
                }
            } catch (Throwable th2) {
                try {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6667c.a(this.f6666b, "Task failed execution", th2);
                    }
                    this.f6668d.a(th2);
                } finally {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6667c.d(this.f6666b, this.f6669e + " queue finished task " + this.f6668d.c());
                    }
                }
            }
        }
    }

    public f6(com.applovin.impl.sdk.l lVar) {
        this.f6638a = lVar;
        this.f6639b = lVar.Q();
        this.f6652p = ((Boolean) lVar.a(z4.T)).booleanValue();
        this.f6653q = ((Boolean) lVar.a(z4.W6)).booleanValue();
        this.f6640c = b("auxiliary_operations", ((Integer) lVar.a(z4.O)).intValue());
        this.f6641d = b("shared_thread_pool", ((Integer) lVar.a(z4.N)).intValue());
        this.f6642e = b("core", ((Integer) lVar.a(z4.U)).intValue());
        this.f6644g = b("caching", ((Integer) lVar.a(z4.V)).intValue());
        this.f6645h = b("mediation", ((Integer) lVar.a(z4.W)).intValue());
        this.f6643f = b("timeout", ((Integer) lVar.a(z4.X)).intValue());
        this.f6646i = b("other", ((Integer) lVar.a(z4.Y)).intValue());
        if (((Boolean) lVar.a(z4.J0)).booleanValue() && ((Boolean) lVar.a(z4.K0)).booleanValue()) {
            this.f6647k = Executors.newFixedThreadPool(((Integer) lVar.a(z4.L0)).intValue(), new d("com.applovin.sdk.caching.shared"));
            this.f6648l = Executors.newFixedThreadPool(((Integer) lVar.a(z4.M0)).intValue(), new d("com.applovin.sdk.caching.html.shared"));
        }
    }

    private ScheduledThreadPoolExecutor a(e eVar) {
        int i10 = a.f6654a[eVar.f6669e.ordinal()];
        if (i10 == 1) {
            return this.f6642e;
        }
        if (i10 == 2) {
            return this.f6644g;
        }
        if (i10 != 3) {
            return i10 != 4 ? this.f6646i : this.f6643f;
        }
        return this.f6645h;
    }

    private void a(final e eVar, long j, boolean z10) {
        final ScheduledThreadPoolExecutor scheduledThreadPoolExecutorA = this.f6652p ? a(eVar) : this.f6641d;
        if (j <= 0) {
            scheduledThreadPoolExecutorA.submit(eVar);
        } else if (z10) {
            i0.a(j, this.f6638a, new Runnable() { // from class: com.applovin.impl.g9
                @Override // java.lang.Runnable
                public final void run() {
                    scheduledThreadPoolExecutorA.execute(eVar);
                }
            });
        } else {
            scheduledThreadPoolExecutorA.schedule(eVar, j, TimeUnit.MILLISECONDS);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(String str, Runnable runnable) {
        a(new u6(this.f6638a, str, runnable));
    }

    private ScheduledThreadPoolExecutor b(String str, int i10) {
        return new ScheduledThreadPoolExecutor(i10, new d(str));
    }

    private boolean b(e eVar) {
        if (eVar.f6668d.d()) {
            return false;
        }
        synchronized (this.f6650n) {
            try {
                if (this.f6651o) {
                    return false;
                }
                this.f6649m.add(eVar);
                return true;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public List a(List list, ExecutorService executorService) {
        try {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6639b.a("TaskManager", "Awaiting " + list.size() + " tasks...");
            }
            return executorService.invokeAll(list);
        } catch (Throwable th2) {
            if (!com.applovin.impl.sdk.p.a()) {
                return null;
            }
            this.f6639b.a("TaskManager", "Awaiting tasks were interrupted", th2);
            return null;
        }
    }

    public Executor a(final String str) {
        return new Executor() { // from class: com.applovin.impl.f9
            @Override // java.util.concurrent.Executor
            public final void execute(Runnable runnable) {
                this.f6680a.a(str, runnable);
            }
        };
    }

    public ExecutorService a() {
        return this.f6647k;
    }

    public ExecutorService a(String str, int i10) {
        return Executors.newFixedThreadPool(i10, new d(str));
    }

    public void a(k5 k5Var) {
        if (k5Var == null) {
            throw new IllegalArgumentException("No task specified");
        }
        ScheduledThreadPoolExecutor scheduledThreadPoolExecutor = this.f6652p ? this.f6642e : this.f6641d;
        try {
            if (q7.i()) {
                scheduledThreadPoolExecutor.submit(new e(this.f6638a, k5Var, b.CORE));
                return;
            }
            ScheduledFuture scheduledFutureB = k5Var.b(Thread.currentThread(), ((Long) this.f6638a.a(z4.f9169v)).longValue());
            k5Var.run();
            if (scheduledFutureB != null) {
                scheduledFutureB.cancel(false);
            }
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6639b.a(k5Var.c(), "Task failed execution", th2);
            }
            k5Var.a(th2);
        }
    }

    public void a(k5 k5Var, b bVar) {
        a(k5Var, bVar, 0L);
    }

    public void a(k5 k5Var, b bVar, long j) {
        a(k5Var, bVar, j, false);
    }

    public void a(k5 k5Var, b bVar, long j, boolean z10) {
        k5 k5Var2;
        long j10;
        e eVar;
        if (k5Var == null) {
            throw new IllegalArgumentException("No task specified");
        }
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "Invalid delay (millis) specified: "));
        }
        if (this.f6653q) {
            k5Var2 = k5Var;
            j10 = j;
            eVar = new c(this.f6638a, k5Var2, bVar, j10);
        } else {
            k5Var2 = k5Var;
            j10 = j;
            eVar = new e(this.f6638a, k5Var2, bVar);
        }
        if (!b(eVar)) {
            a(eVar, j10, z10);
        } else if (com.applovin.impl.sdk.p.a()) {
            this.f6639b.d(k5Var2.c(), "Task execution delayed until after init");
        }
    }

    public void a(k5 k5Var, m3 m3Var) {
        String strB = m3Var.b();
        ScheduledThreadPoolExecutor scheduledThreadPoolExecutorB = (ScheduledThreadPoolExecutor) this.j.get(strB);
        if (scheduledThreadPoolExecutorB == null) {
            scheduledThreadPoolExecutorB = b(strB, 1);
            this.j.put(strB, scheduledThreadPoolExecutorB);
        }
        scheduledThreadPoolExecutorB.submit(new e(this.f6638a, k5Var, b.MEDIATION));
    }

    public void a(Runnable runnable, b bVar) {
        if (!this.f6652p) {
            this.f6640c.submit(runnable);
            return;
        }
        com.applovin.impl.sdk.l lVar = this.f6638a;
        e eVar = new e(lVar, new u6(lVar, "auxiliaryOperation", runnable), bVar);
        a(eVar).submit(eVar);
    }

    public ExecutorService b() {
        return this.f6652p ? this.f6644g : f6637r;
    }

    public ScheduledFuture b(k5 k5Var, b bVar, long j) {
        return this.f6652p ? a(new e(this.f6638a, k5Var, bVar)).schedule(k5Var, j, TimeUnit.MILLISECONDS) : this.f6640c.schedule(k5Var, j, TimeUnit.MILLISECONDS);
    }

    public Executor c() {
        return this.f6652p ? this.f6642e : this.f6641d;
    }

    public ExecutorService d() {
        return this.f6648l;
    }

    public boolean e() {
        return (a() == null || d() == null) ? false : true;
    }

    public boolean f() {
        return this.f6651o;
    }

    public void g() {
        synchronized (this.f6650n) {
            try {
                this.f6651o = true;
                for (e eVar : this.f6649m) {
                    if (this.f6653q) {
                        c cVar = (c) eVar;
                        a(cVar.f6668d, cVar.f6669e, cVar.f6661f);
                    } else {
                        a(eVar.f6668d, eVar.f6669e);
                    }
                }
                this.f6649m.clear();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void h() {
        synchronized (this.f6650n) {
            this.f6651o = false;
        }
    }
}
