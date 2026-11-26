package com.huawei.openalliance.ad.ppskit.download.local.base;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class b {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15477d = "LocalDownloadManager";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Context f15478a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected a<T> f15479b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected c<T> f15480c;

    public b(Context context) {
        this.f15478a = context.getApplicationContext();
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    public void a(LocalDownloadTask localDownloadTask) {
        this.f15480c.a(localDownloadTask);
        if (lw.a()) {
            lw.a(f15477d, "addTask, task:%s, priority:%s", localDownloadTask.g(), Integer.valueOf(localDownloadTask.v()));
        }
    }

    public void a(a<T> aVar) {
        this.f15479b = aVar;
    }

    /* JADX WARN: Incorrect return type in method signature: (Ljava/lang/String;)TT; */
    public LocalDownloadTask b(String str) {
        return this.f15480c.a(str);
    }

    public void b() {
        if (this.f15480c == null) {
            this.f15480c = new c();
        }
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    public void b(LocalDownloadTask localDownloadTask) {
        if (localDownloadTask == null) {
            return;
        }
        lw.b(f15477d, "deleteTask, succ:%s, taskId:%s", Boolean.valueOf(this.f15480c.b(localDownloadTask)), localDownloadTask.g());
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)Z */
    public boolean c(LocalDownloadTask localDownloadTask) {
        if (localDownloadTask == null) {
            return false;
        }
        boolean zB = this.f15480c.b(localDownloadTask);
        lw.b(f15477d, "removeTask, succ:" + zB);
        if (!zB) {
            return true;
        }
        d(localDownloadTask);
        return true;
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    public void d(LocalDownloadTask localDownloadTask) {
        if (localDownloadTask == null) {
            return;
        }
        if (lw.a()) {
            lw.a(f15477d, "onDownloadDeleted, taskId:%s", localDownloadTask.g());
        }
        a<T> aVar = this.f15479b;
        if (aVar != 0) {
            aVar.onDownloadDeleted(localDownloadTask);
        }
    }
}
