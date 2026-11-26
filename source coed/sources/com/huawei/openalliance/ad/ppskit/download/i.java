package com.huawei.openalliance.ad.ppskit.download;

import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes3.dex */
public class i implements ThreadFactory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final AtomicInteger f15417a = new AtomicInteger(1);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final AtomicInteger f15419c = new AtomicInteger(1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final ThreadGroup f15418b = Thread.currentThread().getThreadGroup();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f15420d = "PPS-download-pool-" + f15417a.getAndIncrement() + "-thread-";

    @Override // java.util.concurrent.ThreadFactory
    public Thread newThread(Runnable runnable) {
        Thread thread = new Thread(this.f15418b, runnable, this.f15420d + this.f15419c.getAndIncrement(), 0L);
        if (thread.isDaemon()) {
            thread.setDaemon(false);
        }
        thread.setPriority(1);
        return thread;
    }
}
