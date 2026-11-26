package com.huawei.openalliance.ad.ppskit.download;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.download.DownloadTask;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ao;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes3.dex */
public class e<T extends DownloadTask> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f15393a = 100;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f15394g = "DownloadManager";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f15395h = 256000;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected Context f15396b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected String f15397c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected d<T> f15398d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected k f15399e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected g<T> f15400f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private ExecutorService f15401i;
    private Integer j;

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final DownloadTask f15402a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private Context f15403b;

        public a(Context context, DownloadTask downloadTask) {
            this.f15403b = context;
            this.f15402a = downloadTask;
        }

        @Override // java.lang.Runnable
        public void run() {
            DownloadTask downloadTask = this.f15402a;
            if (downloadTask == null) {
                return;
            }
            ao.a(this.f15403b, downloadTask.f());
            ao.a(this.f15403b, this.f15402a.e());
        }
    }

    public e(Context context) {
        this.f15396b = context.getApplicationContext();
    }

    public T a(String str) {
        return (T) this.f15400f.a(str);
    }

    public void a() {
        if (this.f15400f == null) {
            this.f15400f = new g();
        }
        this.f15401i = Executors.newFixedThreadPool(1, new i());
        k kVar = new k(this);
        this.f15399e = kVar;
        this.f15401i.execute(kVar);
    }

    public void a(T t10) {
        if (t10 != null) {
            if (lw.a()) {
                lw.a(f15394g, "onDownloadCompleted, taskId:%s, priority:", t10.o(), Integer.valueOf(t10.l()));
            }
            this.f15400f.c(t10);
        }
    }

    public void a(d<T> dVar) {
        this.f15398d = dVar;
    }

    public void a(Integer num) {
        this.j = num;
    }

    public boolean a(T t10, boolean z10) {
        if (t10 == null) {
            return false;
        }
        boolean zR = t10.r();
        t10.b(false);
        boolean zE = this.f15400f.e(t10);
        if (lw.a()) {
            lw.a(f15394g, "resumeTask, succ:%s, taskId:%s", Boolean.valueOf(zE), t10.o());
        }
        if (!zE) {
            t10.b(zR);
            return false;
        }
        t10.c(1);
        t10.g(0);
        c(t10, z10);
        return true;
    }

    public boolean a(T t10, boolean z10, boolean z11) {
        if (t10 == null) {
            return false;
        }
        if (z10) {
            t10.b(true);
        }
        lw.b(f15394g, "removeTask, succ:" + this.f15400f.f(t10) + ", fromUser:" + z10);
        if (z11) {
            com.huawei.openalliance.ad.ppskit.utils.r.d(new a(this.f15396b, t10));
        }
        d(t10, z10);
        return true;
    }

    public void a_(T t10, boolean z10) {
        if (t10 == null || t10.r()) {
            return;
        }
        if (lw.a()) {
            lw.a(f15394g, "onDownloadPaused, taskId:%s", t10.o());
        }
        d<T> dVar = this.f15398d;
        if (dVar != null) {
            dVar.b(t10, z10);
        }
    }

    public int b(String str) {
        Context context = this.f15396b;
        if (context != null) {
            return af.a(context).y(str);
        }
        return 5;
    }

    public void b() {
        lw.c(f15394g, "download manager is shutting down, no more tasks will be executed later");
        this.f15399e.a();
        ExecutorService executorService = this.f15401i;
        if (executorService != null) {
            executorService.shutdownNow();
        }
    }

    public void b(T t10, int i10) {
        if (t10 == null || t10.r()) {
            return;
        }
        if (lw.a() && i10 % 10 == 0) {
            lw.a(f15394g, "onDownloadProgress, progress:%s, taskId:%s", Integer.valueOf(i10), t10.o());
        }
        t10.f(i10);
        d<T> dVar = this.f15398d;
        if (dVar != null) {
            dVar.d(t10);
        }
    }

    public boolean b(T t10) {
        return this.f15400f.b(t10);
    }

    public void b_(T t10, int i10) {
        if (t10 == null) {
            return;
        }
        if (i10 == 2 && cf.e(this.f15396b) && t10.p()) {
            lw.b(f15394g, "allow mobile network, skip pause from network change.");
            return;
        }
        boolean zD = this.f15400f.d(t10);
        if (lw.a()) {
            lw.a(f15394g, "pauseTask, succ:%s, taskId:%s", Boolean.valueOf(zD), t10.o());
        }
        if (zD) {
            t10.g(i10);
            t10.c(0);
            a_(t10, 1 == i10);
        }
    }

    public T c() {
        return (T) this.f15400f.b();
    }

    public void c(T t10, boolean z10) {
        if (t10 == null || t10.r()) {
            return;
        }
        if (lw.a()) {
            lw.a(f15394g, "onDownloadResumed, taskId:%s", t10.o());
        }
        d<T> dVar = this.f15398d;
        if (dVar != null) {
            dVar.c(t10, z10);
        }
    }

    public boolean c(T t10) {
        int iJ = t10.j();
        boolean zR = t10.r();
        t10.c(1);
        t10.b(false);
        boolean zA = this.f15400f.a(t10);
        if (lw.a()) {
            lw.a(f15394g, "addTask, added:%s, task:%s, priority:%s", Boolean.valueOf(zA), t10.o(), Integer.valueOf(t10.l()));
        }
        if (zA) {
            e(t10);
            return zA;
        }
        t10.c(iJ);
        t10.b(zR);
        return zA;
    }

    public int d() {
        return this.f15400f.a();
    }

    public void d(T t10) {
        if (t10 == null) {
            return;
        }
        lw.b(f15394g, "removeTask, succ:" + this.f15400f.f(t10));
        com.huawei.openalliance.ad.ppskit.utils.r.d(new a(this.f15396b, t10));
    }

    public void d(T t10, boolean z10) {
        if (t10 == null) {
            return;
        }
        if (lw.a()) {
            lw.a(f15394g, "onDownloadDeleted, taskId:%s", t10.o());
        }
        d<T> dVar = this.f15398d;
        if (dVar != null) {
            dVar.a(t10, z10);
        }
    }

    public int e() {
        return f15395h;
    }

    public void e(T t10) {
        if (t10 == null || t10.r()) {
            return;
        }
        if (lw.a()) {
            lw.a(f15394g, "onDownloadWaiting, taskId:%s", t10.o());
        }
        d<T> dVar = this.f15398d;
        if (dVar != null) {
            dVar.a(t10);
        }
    }

    public void f(T t10) {
        if (t10 == null || t10.r()) {
            return;
        }
        if (lw.a()) {
            lw.a(f15394g, "onDownloadWaitingForWifi, taskId:%s", t10.o());
        }
        d<T> dVar = this.f15398d;
        if (dVar != null) {
            dVar.b(t10);
        }
    }

    public boolean f() {
        Integer num = this.j;
        return num != null && num.intValue() > 0;
    }

    public int g() {
        Integer num = this.j;
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    public void g(T t10) {
        if (t10 == null || t10.r()) {
            return;
        }
        if (lw.a()) {
            lw.a(f15394g, "onDownloadStart, taskId:%s", t10.o());
        }
        t10.c(2);
        d<T> dVar = this.f15398d;
        if (dVar != null) {
            dVar.c(t10);
        }
    }

    public void h(T t10) {
        if (t10 == null || t10.r()) {
            return;
        }
        if (lw.a()) {
            lw.a(f15394g, "onDownloadSuccess, taskId:%s", t10.o());
        }
        this.f15400f.b(t10);
        d<T> dVar = this.f15398d;
        if (dVar != null) {
            dVar.e(t10);
        }
    }

    public void i(T t10) {
        if (t10 == null || t10.r()) {
            return;
        }
        if (lw.a()) {
            lw.a(f15394g, "onDownloadSwitchSafeUrl, taskId:%s", t10.o());
        }
        d<T> dVar = this.f15398d;
        if (dVar != null) {
            dVar.f(t10);
        }
    }

    public void j(T t10) {
        if (t10 == null || t10.r()) {
            return;
        }
        if (lw.a()) {
            lw.a(f15394g, "onDownloadFail, taskId:%s", t10.o());
        }
        if (t10.K() == DownloadTask.a.DOWN_LOAD_MODE_FROM_SELF) {
            if (ao.c(t10.f()) || ao.b(this.f15396b, t10.e())) {
                b(t10);
            } else {
                t10.f(0);
            }
        }
        t10.c(4);
        d<T> dVar = this.f15398d;
        if (dVar != null) {
            dVar.g(t10);
        }
    }
}
