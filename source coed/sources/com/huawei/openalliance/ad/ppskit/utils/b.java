package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18353a = "AccountInfoUtil";

    public static boolean a(Context context) {
        boolean z10 = 1 == f.b(context, true);
        boolean zN = ConfigSpHandler.a(context).N();
        long jB = com.huawei.openalliance.ad.ppskit.handlers.ab.a(context).b();
        lw.a(f18353a, "lastReadTime is " + jB);
        if (System.currentTimeMillis() - jB >= 86400000) {
            b(context);
            lw.b(f18353a, "parent control child: %s, child account: %s", Boolean.valueOf(z10), Boolean.valueOf(zN));
        } else {
            lw.a(f18353a, "query account info frequently");
        }
        return z10 || zN;
    }

    public static void b(final Context context) {
        if (ay.b(context)) {
            com.huawei.openalliance.ad.ppskit.handlers.ab.a(context).b(System.currentTimeMillis());
            r.e(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.b.1
                @Override // java.lang.Runnable
                public void run() {
                    ac.a(context);
                }
            });
        }
    }
}
