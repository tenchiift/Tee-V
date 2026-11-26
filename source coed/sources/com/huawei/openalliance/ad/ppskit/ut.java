package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;
import java.util.concurrent.Executor;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
class ut extends un {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Executor f18122a = new ThreadPoolExecutor(0, 1, 60, TimeUnit.SECONDS, new LinkedBlockingQueue(), new xw("Normal-Event"));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private long f18123b;

    public ut(Context context, wz wzVar) {
        super(context, wzVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public Class<? extends EventRecord> a() {
        return EventRecord.class;
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public void a(long j) {
        synchronized (ut.class) {
            this.f18123b = j;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public Executor b() {
        return f18122a;
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public String c() {
        return "NormalEventReporter";
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public long d() {
        long j;
        synchronized (ut.class) {
            j = this.f18123b;
        }
        return j;
    }
}
