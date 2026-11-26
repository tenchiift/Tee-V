package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class ar {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18312a = "GrsUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18313b = "com.huawei.hms.framework.network.grs.GrsApp";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18314c = "com.hihonor.common.grs.HihonorGrsApp";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18315d = "getIssueCountryCode";

    public static boolean a() {
        return true;
    }

    public static boolean b() {
        return cs.a(f18313b, f18315d, (Class<?>[]) new Class[]{Context.class});
    }

    public static boolean c() {
        try {
            Class.forName("com.hihonor.common.grs.HihonorGrsApi");
            return true;
        } catch (Throwable unused) {
            lw.c(f18312a, "check honor grs available error");
            return false;
        }
    }

    public static boolean d() {
        return cs.a(f18314c, f18315d, (Class<?>[]) new Class[]{Context.class});
    }
}
