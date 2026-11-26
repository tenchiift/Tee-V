package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.hms.app.CoreApplication;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class dj implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18639a = "TaskWrapper";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Runnable f18640b;

    public dj(Runnable runnable) {
        this.f18640b = runnable;
    }

    @Override // java.lang.Runnable
    public void run() {
        Runnable runnable = this.f18640b;
        if (runnable != null) {
            try {
                runnable.run();
                this.f18640b = null;
            } catch (Throwable th2) {
                try {
                    lw.d(f18639a, "exception in task run");
                    lw.a(5, th2);
                    new com.huawei.openalliance.ad.ppskit.ao(CoreApplication.getCoreBaseContext()).a(th2);
                } catch (Throwable th3) {
                    try {
                        lw.c(f18639a, "run ex:".concat(th3.getClass().getSimpleName()));
                    } finally {
                        this.f18640b = null;
                    }
                }
            }
        }
    }
}
