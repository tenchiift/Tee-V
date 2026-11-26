package com.huawei.openalliance.ad.ppskit.download;

import a9.b;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Queue;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.PriorityBlockingQueue;

/* JADX INFO: loaded from: classes3.dex */
public class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15406a = "DownloadQueue";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private BlockingQueue<T> f15407b = new PriorityBlockingQueue();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Queue<T> f15408c = new ConcurrentLinkedQueue();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Queue<T> f15409d = new ConcurrentLinkedQueue();

    /* JADX WARN: Incorrect return type in method signature: (Ljava/util/Queue<TT;>;Ljava/lang/String;)TT; */
    private DownloadTask a(Queue queue, String str) {
        if (lw.a()) {
            lw.a(f15406a, "findTaskFromQueue, taskId:%s", str);
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        Iterator it = queue.iterator();
        while (it.hasNext()) {
            DownloadTask downloadTask = (DownloadTask) it.next();
            if (str.equals(downloadTask.o())) {
                return downloadTask;
            }
        }
        return null;
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)Z */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    private boolean g(DownloadTask downloadTask) {
        if (downloadTask == null || this.f15409d.contains(downloadTask)) {
            return false;
        }
        if (this.f15407b.contains(downloadTask)) {
            return true;
        }
        boolean zOffer = this.f15407b.offer((T) downloadTask);
        if (zOffer) {
            this.f15408c.remove(downloadTask);
        }
        return zOffer;
    }

    public int a() {
        return this.f15407b.size();
    }

    /* JADX WARN: Incorrect return type in method signature: (Ljava/lang/String;)TT; */
    public DownloadTask a(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        if (lw.a()) {
            lw.a(f15406a, "takeTask, workingQueue.size:%s, waitingQueue.size:%s, idleQueue.size:%s", Integer.valueOf(this.f15409d.size()), Integer.valueOf(this.f15407b.size()), Integer.valueOf(this.f15408c.size()));
        }
        DownloadTask downloadTaskA = a(this.f15409d, str);
        return (downloadTaskA == null && (downloadTaskA = a(this.f15407b, str)) == null) ? a(this.f15408c, str) : downloadTaskA;
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)Z */
    public boolean a(DownloadTask downloadTask) {
        if (downloadTask == null) {
            return false;
        }
        boolean zG = g(downloadTask);
        if (lw.a()) {
            lw.a(f15406a, "addTask, succ:%s, taskId:%s, priority:%s, seqNum:%s", Boolean.valueOf(zG), downloadTask.o(), Integer.valueOf(downloadTask.l()), Long.valueOf(downloadTask.n()));
        }
        return zG;
    }

    /* JADX WARN: Incorrect return type in method signature: ()TT; */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    public DownloadTask b() {
        try {
            if (lw.a()) {
                lw.a(f15406a, "takeTask, workingQueue.size:%s, waitingQueue.size:%s, idleQueue.size:%s", Integer.valueOf(this.f15409d.size()), Integer.valueOf(this.f15407b.size()), Integer.valueOf(this.f15408c.size()));
            }
            DownloadTask downloadTask = (DownloadTask) this.f15407b.take();
            if (!this.f15409d.offer((T) downloadTask)) {
                lw.b(f15406a, "taskTask - workingQueue fail to offer ");
            }
            if (lw.a()) {
                lw.a(f15406a, "takeTask, task:%s", downloadTask);
            }
            return downloadTask;
        } catch (Throwable th2) {
            b.f("takeTask:", f15406a, th2);
            return null;
        }
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)Z */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    public boolean b(DownloadTask downloadTask) {
        if (lw.a()) {
            lw.a(f15406a, "addIdleTask, task:%s", downloadTask);
        }
        if (downloadTask == null || this.f15408c.contains(downloadTask)) {
            return false;
        }
        return this.f15408c.offer((T) downloadTask);
    }

    public List<T> c() {
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.f15408c);
        return arrayList;
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    public void c(DownloadTask downloadTask) {
        this.f15409d.remove(downloadTask);
    }

    public List<T> d() {
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.f15407b);
        arrayList.addAll(this.f15409d);
        return arrayList;
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)Z */
    public boolean d(DownloadTask downloadTask) {
        if (downloadTask == null) {
            return false;
        }
        if (this.f15407b.contains(downloadTask)) {
            if (lw.a()) {
                lw.a(f15406a, "pauseTask, from waitingQueue, taskId:%s", downloadTask.o());
            }
            this.f15407b.remove(downloadTask);
        } else {
            if (!this.f15409d.contains(downloadTask)) {
                if (!this.f15408c.contains(downloadTask)) {
                    return false;
                }
                if (lw.a()) {
                    lw.a(f15406a, "pauseTask, from idleQueue, taskId:%s", downloadTask.o());
                }
                return true;
            }
            if (lw.a()) {
                lw.a(f15406a, "pauseTask, from workingQueue, taskId:%s", downloadTask.o());
            }
            downloadTask.G();
        }
        b(downloadTask);
        return true;
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)Z */
    public boolean e(DownloadTask downloadTask) {
        if (downloadTask == null) {
            return false;
        }
        boolean zA = a(downloadTask);
        if (lw.a()) {
            lw.a(f15406a, "resumeTask, succ:%s, taskId:%s", Boolean.valueOf(zA), downloadTask.o());
        }
        return zA;
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)Z */
    public boolean f(DownloadTask downloadTask) {
        if (downloadTask == null) {
            return false;
        }
        boolean zRemove = this.f15407b.remove(downloadTask);
        if (this.f15408c.remove(downloadTask)) {
            zRemove = true;
        }
        if (!this.f15409d.contains(downloadTask)) {
            return zRemove;
        }
        downloadTask.G();
        return true;
    }
}
