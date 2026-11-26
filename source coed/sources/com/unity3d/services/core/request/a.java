package com.unity3d.services.core.request;

import android.os.Build;
import java.util.concurrent.ForkJoinPool;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class a {
    public static /* synthetic */ void a(CancelableThreadPoolExecutor cancelableThreadPoolExecutor) {
        boolean zIsTerminated;
        if ((Build.VERSION.SDK_INT <= 23 || cancelableThreadPoolExecutor != ForkJoinPool.commonPool()) && !(zIsTerminated = cancelableThreadPoolExecutor.isTerminated())) {
            cancelableThreadPoolExecutor.shutdown();
            boolean z10 = false;
            while (!zIsTerminated) {
                try {
                    zIsTerminated = cancelableThreadPoolExecutor.awaitTermination(1L, TimeUnit.DAYS);
                } catch (InterruptedException unused) {
                    if (!z10) {
                        cancelableThreadPoolExecutor.shutdownNow();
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
