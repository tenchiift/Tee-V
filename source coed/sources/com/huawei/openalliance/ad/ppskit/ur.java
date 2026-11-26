package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ImpEventRecord;
import java.util.concurrent.Executor;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
class ur extends un {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Executor f18083a = new ThreadPoolExecutor(0, 1, 60, TimeUnit.SECONDS, new LinkedBlockingQueue(), new xw("Imp-Event"));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private long f18084b;

    public ur(Context context, wz wzVar) {
        super(context, wzVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public Class<? extends EventRecord> a() {
        return ImpEventRecord.class;
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public void a(long j) {
        synchronized (ur.class) {
            this.f18084b = j;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public Executor b() {
        return f18083a;
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public String c() {
        return "ImpEventReporter";
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public long d() {
        long j;
        synchronized (ur.class) {
            j = this.f18084b;
        }
        return j;
    }
}
