package com.huawei.openalliance.ad.ppskit;

import a0.a;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes3.dex */
public class xw implements ThreadFactory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final ThreadGroup f20243a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final AtomicInteger f20244b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f20245c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f20246d;

    public xw(String str) {
        this(str, 5);
    }

    public xw(String str, int i10) {
        this.f20244b = new AtomicInteger(1);
        this.f20246d = i10;
        this.f20243a = new ThreadGroup(str);
        this.f20245c = a.b("PPS-", str, "-pool-thread-");
    }

    @Override // java.util.concurrent.ThreadFactory
    public Thread newThread(Runnable runnable) {
        Thread thread = new Thread(this.f20243a, runnable, this.f20245c + this.f20244b.getAndIncrement(), 0L);
        if (thread.isDaemon()) {
            thread.setDaemon(false);
        }
        int priority = thread.getPriority();
        int i10 = this.f20246d;
        if (priority != i10) {
            thread.setPriority(i10);
        }
        return thread;
    }
}
