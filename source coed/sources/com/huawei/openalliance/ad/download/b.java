package com.huawei.openalliance.ad.download;

import android.content.Context;
import com.huawei.hms.ads.ex;
import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    private static final String Z = "DownloadManager";
    protected Context Code;
    protected c<T> I;
    protected DownloadListener<T> V;

    public b(Context context) {
        this.Code = context.getApplicationContext();
    }

    /* JADX WARN: Incorrect return type in method signature: (Ljava/lang/String;)TT; */
    public DownloadTask Code(String str) {
        return this.I.Code(str);
    }

    public void Code() {
        if (this.I == null) {
            this.I = new c();
        }
    }

    public void Code(DownloadListener<T> downloadListener) {
        this.V = downloadListener;
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    public void Code(DownloadTask downloadTask) {
        this.I.Code(downloadTask);
        if (ex.Code()) {
            ex.Code(Z, "addTask, task:%s, priority:%s", downloadTask.F(), Integer.valueOf(downloadTask.C()));
        }
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)Z */
    public boolean I(DownloadTask downloadTask) {
        if (downloadTask == null) {
            return false;
        }
        boolean zV = this.I.V(downloadTask);
        ex.V(Z, "removeTask, succ:" + zV);
        if (!zV) {
            return true;
        }
        Z(downloadTask);
        return true;
    }

    public void V() {
        ex.V(Z, "cancelAllDownload");
        Iterator it = this.I.Code().iterator();
        while (it.hasNext()) {
            Z((DownloadTask) it.next());
        }
        this.I.V();
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    public void V(DownloadTask downloadTask) {
        if (downloadTask == null) {
            return;
        }
        ex.V(Z, "deleteTask, succ:%s, taskId:%s", Boolean.valueOf(this.I.V(downloadTask)), downloadTask.F());
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    public void Z(DownloadTask downloadTask) {
        if (downloadTask == null) {
            return;
        }
        if (ex.Code()) {
            ex.Code(Z, "onDownloadDeleted, taskId:%s", downloadTask.F());
        }
        DownloadListener<T> downloadListener = this.V;
        if (downloadListener != 0) {
            downloadListener.onDownloadDeleted(downloadTask);
        }
    }
}
