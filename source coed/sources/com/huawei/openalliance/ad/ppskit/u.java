package com.huawei.openalliance.ad.ppskit;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static volatile al f18008a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f18009b = new byte[0];

    public static al a(Context context) {
        if (f18008a == null) {
            synchronized (f18009b) {
                try {
                    if (f18008a == null) {
                        f18008a = s.e(context) ? ac.b(context) : ag.b(context);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f18008a;
    }
}
