package com.huawei.openalliance.ad.download.app;

import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.download.DownloadTask;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes3.dex */
public class n {
    private static final String Code = "TaskDelTimer";
    private static final long V = 2000;
    private AppDownloadTask I;
    private Timer Z;

    public static class a extends TimerTask {
        private AppDownloadTask Code;

        public a(AppDownloadTask appDownloadTask) {
            this.Code = appDownloadTask;
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            ex.Code(n.Code, "del task");
            g.I().V((DownloadTask) this.Code);
        }
    }

    public n(AppDownloadTask appDownloadTask) {
        this.I = appDownloadTask;
    }

    public void Code() {
        if (this.Z == null) {
            this.Z = new Timer();
        }
        ex.Code(Code, "start timer");
        this.Z.schedule(new a(this.I), V);
    }

    public void Code(AppDownloadTask appDownloadTask) {
        this.I = appDownloadTask;
    }

    public AppDownloadTask V() {
        return this.I;
    }
}
