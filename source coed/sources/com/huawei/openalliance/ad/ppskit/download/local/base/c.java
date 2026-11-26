package com.huawei.openalliance.ad.ppskit.download.local.base;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.Iterator;
import java.util.Queue;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes3.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15481a = "LocalDownloadQueue";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Queue<T> f15482b = new ConcurrentLinkedQueue();

    /* JADX WARN: Incorrect return type in method signature: (Ljava/util/Queue<TT;>;Ljava/lang/String;)TT; */
    private LocalDownloadTask a(Queue queue, String str) {
        if (lw.a()) {
            lw.a(f15481a, "findTaskFromQueue, taskId:%s", str);
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        Iterator it = queue.iterator();
        while (it.hasNext()) {
            LocalDownloadTask localDownloadTask = (LocalDownloadTask) it.next();
            if (str.equals(localDownloadTask.g())) {
                return localDownloadTask;
            }
        }
        return null;
    }

    /* JADX WARN: Incorrect return type in method signature: (Ljava/lang/String;)TT; */
    public LocalDownloadTask a(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        if (lw.a()) {
            lw.a(f15481a, "findTask, workingQueue.size:%s", Integer.valueOf(this.f15482b.size()));
        }
        return a(this.f15482b, str);
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    public void a(LocalDownloadTask localDownloadTask) {
        if (localDownloadTask == null) {
            return;
        }
        lw.a(f15481a, " tasi is offe=%s", Boolean.valueOf(!this.f15482b.contains(localDownloadTask) ? this.f15482b.offer((T) localDownloadTask) : false));
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)Z */
    public boolean b(LocalDownloadTask localDownloadTask) {
        if (localDownloadTask == null || !this.f15482b.contains(localDownloadTask)) {
            return false;
        }
        this.f15482b.remove(localDownloadTask);
        return true;
    }
}
