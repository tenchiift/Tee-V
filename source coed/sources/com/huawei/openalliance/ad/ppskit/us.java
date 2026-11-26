package com.huawei.openalliance.ad.ppskit;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public class us {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18121a = "MultiEventReporter";

    public static void a(Context context, String str, wz wzVar) {
        if (lw.a()) {
            lw.a(f18121a, "reportAllEventsWhenConnect");
        }
        b(context, str, wzVar, true);
    }

    public static void a(Context context, String str, wz wzVar, boolean z10) {
        if (lw.a()) {
            lw.a(f18121a, "reportAllEvents");
        }
        if (com.huawei.openalliance.ad.ppskit.utils.cf.e(context) && com.huawei.openalliance.ad.ppskit.utils.cf.c(context)) {
            b(context, str, wzVar, z10);
        }
    }

    private static void b(Context context, String str, wz wzVar, boolean z10) {
        new ur(context, wzVar).a(str);
        new uo(context, wzVar).a(str);
        new ut(context, wzVar).a(str);
        new um(context, wzVar).a(str);
        if (z10) {
            new uu(context, wzVar).a(str);
        }
    }
}
