package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class cn {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18520a = "\\+86";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18521b = "PNUM";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18522c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f18523d = 1;

    private static String a() {
        try {
            lw.a(f18521b, "get num, start time:%s", Long.valueOf(System.currentTimeMillis()));
            String strB = dh.b(0);
            if (de.a(strB)) {
                strB = dh.b(1);
            }
            lw.a(f18521b, "get num, end time:%s", Long.valueOf(System.currentTimeMillis()));
            return a(strB);
        } catch (Throwable th2) {
            a9.b.f("get hw num err: ", f18521b, th2);
            return "";
        }
    }

    public static String a(Context context) {
        if (context == null) {
            lw.c(f18521b, "context is null");
            return "";
        }
        String strB = b(context.getApplicationContext());
        return de.a(strB) ? a() : strB;
    }

    private static String a(String str) {
        return !de.a(str) ? str.trim().replaceAll(f18520a, "").replaceAll(com.huawei.openalliance.ad.ppskit.constant.aw.ky, "") : "";
    }

    private static String b(Context context) {
        try {
            lw.a(f18521b, "get msim num, start time:%s", Long.valueOf(System.currentTimeMillis()));
            String strC = dh.c(context, 0);
            if (de.a(strC)) {
                strC = dh.c(context, 1);
            }
            lw.a(f18521b, "get msim num, end time:%s", Long.valueOf(System.currentTimeMillis()));
            return a(strC);
        } catch (Throwable th2) {
            a9.b.f("get msim num err: ", f18521b, th2);
            return "";
        }
    }
}
