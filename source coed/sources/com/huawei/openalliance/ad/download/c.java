package com.huawei.openalliance.ad.download;

import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import java.util.Iterator;
import java.util.Queue;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes3.dex */
public class c {
    private static final String Code = "DownloadQueue";
    private Queue<T> V = new ConcurrentLinkedQueue();

    /* JADX WARN: Incorrect return type in method signature: (Ljava/util/Queue<TT;>;Ljava/lang/String;)TT; */
    private DownloadTask Code(Queue queue, String str) {
        if (ex.Code()) {
            ex.Code(Code, "findTaskFromQueue, taskId:%s", str);
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        Iterator it = queue.iterator();
        while (it.hasNext()) {
            DownloadTask downloadTask = (DownloadTask) it.next();
            if (str.equals(downloadTask.F())) {
                return downloadTask;
            }
        }
        return null;
    }

    /* JADX WARN: Incorrect return type in method signature: (Ljava/lang/String;)TT; */
    public DownloadTask Code(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        if (ex.Code()) {
            ex.Code(Code, "findTask, workingQueue.size:%s", Integer.valueOf(this.V.size()));
        }
        return Code(this.V, str);
    }

    public Queue<T> Code() {
        return this.V;
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    public void Code(DownloadTask downloadTask) {
        if (downloadTask == null || this.V.contains(downloadTask)) {
            return;
        }
        this.V.offer((T) downloadTask);
    }

    public void V() {
        this.V.clear();
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)Z */
    public boolean V(DownloadTask downloadTask) {
        if (downloadTask == null || !this.V.contains(downloadTask)) {
            return false;
        }
        this.V.remove(downloadTask);
        return true;
    }
}
