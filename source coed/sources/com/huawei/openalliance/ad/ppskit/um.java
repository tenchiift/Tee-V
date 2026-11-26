package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.AnalysisEventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;
import java.util.concurrent.Executor;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
class um extends un {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Executor f18059a = new ThreadPoolExecutor(0, 1, 60, TimeUnit.SECONDS, new LinkedBlockingQueue(), new xw("Analysis-Event"));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private long f18060b;

    public um(Context context, wz wzVar) {
        super(context, wzVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public Class<? extends EventRecord> a() {
        return AnalysisEventRecord.class;
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public void a(long j) {
        synchronized (um.class) {
            this.f18060b = j;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public Executor b() {
        return f18059a;
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public String c() {
        return "AnalysisEventReporter";
    }

    @Override // com.huawei.openalliance.ad.ppskit.un
    public long d() {
        long j;
        synchronized (um.class) {
            j = this.f18060b;
        }
        return j;
    }
}
