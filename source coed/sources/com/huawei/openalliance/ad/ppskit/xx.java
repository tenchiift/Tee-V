package com.huawei.openalliance.ad.ppskit;

import j$.util.concurrent.ConcurrentHashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class xx {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final ThreadGroup f20247a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Map<String, Integer> f20248b = new ConcurrentHashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private volatile long f20249c;

    public xx(ThreadGroup threadGroup) {
        this.f20247a = threadGroup;
    }

    private StringBuilder e() {
        Set<Map.Entry<String, Integer>> setEntrySet = this.f20248b.entrySet();
        StringBuilder sb2 = new StringBuilder();
        for (Map.Entry<String, Integer> entry : setEntrySet) {
            sb2.append("thread name: ");
            sb2.append(entry.getKey());
            sb2.append(" run task count: ");
            sb2.append(entry.getValue());
            sb2.append(com.huawei.openalliance.ad.ppskit.constant.aw.kB);
        }
        return sb2;
    }

    public String a() {
        return this.f20247a.getName();
    }

    public synchronized void a(long j) {
        this.f20249c += j;
    }

    public synchronized void a(String str) {
        try {
            Integer num = this.f20248b.get(str);
            if (num == null) {
                num = 0;
            }
            this.f20248b.put(str, Integer.valueOf(num.intValue() + 1));
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public synchronized long b() {
        int iC = c();
        if (iC <= 0) {
            return 0L;
        }
        return this.f20249c / ((long) iC);
    }

    public int c() {
        Iterator<Integer> it = this.f20248b.values().iterator();
        int iIntValue = 0;
        while (it.hasNext()) {
            iIntValue += it.next().intValue();
        }
        return iIntValue;
    }

    public synchronized long d() {
        return this.f20249c;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("group name: ");
        sb2.append(a());
        sb2.append(", current active threads: ");
        sb2.append(this.f20247a.activeCount());
        sb2.append(", total task count: ");
        sb2.append(c());
        sb2.append(", total duration(ms): ");
        sb2.append(this.f20249c);
        sb2.append(", average duration(ms): ");
        sb2.append(b());
        String str = com.huawei.openalliance.ad.ppskit.constant.aw.kB;
        sb2.append(str);
        sb2.append("threads info:");
        sb2.append(str);
        sb2.append((Object) e());
        sb2.append(str);
        return sb2.toString();
    }
}
