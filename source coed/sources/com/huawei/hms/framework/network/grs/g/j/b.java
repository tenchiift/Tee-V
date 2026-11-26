package com.huawei.hms.framework.network.grs.g.j;

import android.os.SystemClock;
import java.util.concurrent.Future;

/* JADX INFO: loaded from: classes3.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Future<com.huawei.hms.framework.network.grs.g.d> f13053a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final long f13054b = SystemClock.elapsedRealtime();

    public b(Future<com.huawei.hms.framework.network.grs.g.d> future) {
        this.f13053a = future;
    }

    public Future<com.huawei.hms.framework.network.grs.g.d> a() {
        return this.f13053a;
    }

    public boolean b() {
        return SystemClock.elapsedRealtime() - this.f13054b <= 300000;
    }
}
