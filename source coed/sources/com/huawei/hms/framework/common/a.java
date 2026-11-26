package com.huawei.hms.framework.common;

import android.os.Build;
import java.util.concurrent.ForkJoinPool;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class a {
    public static /* synthetic */ void a(ScheduledThreadPoolExecutorEnhance scheduledThreadPoolExecutorEnhance) {
        boolean zIsTerminated;
        if ((Build.VERSION.SDK_INT <= 23 || scheduledThreadPoolExecutorEnhance != ForkJoinPool.commonPool()) && !(zIsTerminated = scheduledThreadPoolExecutorEnhance.isTerminated())) {
            scheduledThreadPoolExecutorEnhance.shutdown();
            boolean z10 = false;
            while (!zIsTerminated) {
                try {
                    zIsTerminated = scheduledThreadPoolExecutorEnhance.awaitTermination(1L, TimeUnit.DAYS);
                } catch (InterruptedException unused) {
                    if (!z10) {
                        scheduledThreadPoolExecutorEnhance.shutdownNow();
                        z10 = true;
                    }
                }
            }
            if (z10) {
                Thread.currentThread().interrupt();
            }
        }
    }
}
