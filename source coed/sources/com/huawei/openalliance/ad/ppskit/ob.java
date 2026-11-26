package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class ob implements ow {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17198a = "HiAdRequestDataLogger";

    @Override // com.huawei.openalliance.ad.ppskit.ow
    public void a(final Object obj) {
        if (obj == null) {
            return;
        }
        final String name = Thread.currentThread().getName();
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ob.1
            @Override // java.lang.Runnable
            public void run() {
                lw.b(ob.f17198a, "upper thread name: %s request data: %s ", name, bq.c(obj));
            }
        });
    }
}
