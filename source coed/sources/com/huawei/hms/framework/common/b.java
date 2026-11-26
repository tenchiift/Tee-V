package com.huawei.hms.framework.common;

import android.os.Build;
import java.util.concurrent.ForkJoinPool;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class b {
    public static /* synthetic */ void a(ThreadPoolExcutorEnhance threadPoolExcutorEnhance) {
        boolean zIsTerminated;
        if ((Build.VERSION.SDK_INT <= 23 || threadPoolExcutorEnhance != ForkJoinPool.commonPool()) && !(zIsTerminated = threadPoolExcutorEnhance.isTerminated())) {
            threadPoolExcutorEnhance.shutdown();
            boolean z10 = false;
            while (!zIsTerminated) {
                try {
                    zIsTerminated = threadPoolExcutorEnhance.awaitTermination(1L, TimeUnit.DAYS);
                } catch (InterruptedException unused) {
                    if (!z10) {
                        threadPoolExcutorEnhance.shutdownNow();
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
