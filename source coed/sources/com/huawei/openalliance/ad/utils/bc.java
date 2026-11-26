package com.huawei.openalliance.ad.utils;

import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public class bc implements Runnable {
    private static final String Code = "TaskWrapper";
    private Runnable V;

    public bc(Runnable runnable) {
        this.V = runnable;
    }

    @Override // java.lang.Runnable
    public void run() {
        Runnable runnable = this.V;
        if (runnable != null) {
            try {
                runnable.run();
                this.V = null;
            } catch (Throwable th2) {
                try {
                    ex.Z(Code, "exception in task run");
                    ex.Code(5, th2);
                } finally {
                    this.V = null;
                }
            }
        }
    }
}
