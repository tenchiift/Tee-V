package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public class ik {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f16149a = "hiad_recd.db";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16150b = "DbSizeMonitor";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16151c = "hiad_recd";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f16152d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private kj f16153e;

    public ik(Context context) {
        this.f16152d = context;
        this.f16153e = com.huawei.openalliance.ad.ppskit.handlers.ad.a(context);
    }

    public void a() {
        try {
            long jA = this.f16153e.a(am.bu);
            lw.a(f16150b, "lastRptTime:%s", Long.valueOf(jA));
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (jCurrentTimeMillis - jA < 86400000) {
                lw.a(f16150b, "rpt once time a day");
                return;
            }
            this.f16153e.a(am.bu, jCurrentTimeMillis);
            File databasePath = com.huawei.openalliance.ad.ppskit.utils.ah.f(this.f16152d).getDatabasePath(f16149a);
            if (databasePath.exists()) {
                new ao(this.f16152d).a(f16151c, databasePath.length());
            }
        } catch (Throwable th2) {
            lw.c(f16150b, "check db size ex:%s", th2.getClass().getSimpleName());
        }
    }
}
