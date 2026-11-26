package com.huawei.openalliance.ad.ppskit;

import android.util.Log;
import java.util.concurrent.Executor;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public class ma extends lu {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f16791b = 60;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16792c = "LogExecutor";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final mc f16793d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Executor f16794e = new ThreadPoolExecutor(0, 1, 60, TimeUnit.SECONDS, new LinkedBlockingQueue(), new xw("FileLog"));

    public ma(mc mcVar) {
        this.f16793d = mcVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.mc
    public mc a(final String str, final String str2) {
        this.f16794e.execute(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ma.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    ma.this.f16793d.a(str, str2);
                } catch (Throwable th2) {
                    Log.w(ma.f16792c, "init err: ".concat(th2.getClass().getSimpleName()));
                }
            }
        });
        mc mcVar = this.f16769a;
        if (mcVar != null) {
            mcVar.a(str, str2);
        }
        return this;
    }

    @Override // com.huawei.openalliance.ad.ppskit.mc
    public void a(final me meVar, final int i10, final String str) {
        this.f16794e.execute(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ma.2
            @Override // java.lang.Runnable
            public void run() {
                String simpleName;
                String str2;
                try {
                    ma.this.f16793d.a(meVar, i10, str);
                } catch (RuntimeException e10) {
                    simpleName = e10.getClass().getSimpleName();
                    str2 = "log run ";
                    Log.w(ma.f16792c, str2.concat(simpleName));
                } catch (Throwable th2) {
                    simpleName = th2.getClass().getSimpleName();
                    str2 = "log run ex: ";
                    Log.w(ma.f16792c, str2.concat(simpleName));
                }
            }
        });
        mc mcVar = this.f16769a;
        if (mcVar != null) {
            mcVar.a(meVar, i10, str);
        }
    }
}
