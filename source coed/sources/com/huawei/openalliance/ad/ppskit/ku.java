package com.huawei.openalliance.ad.ppskit;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public class ku {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static volatile kt f16455a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f16456b = new byte[0];

    public static kt a(Context context) {
        kt ktVar;
        if (f16455a != null) {
            return f16455a;
        }
        synchronized (f16456b) {
            try {
                if (f16455a == null) {
                    f16455a = new kv(context);
                }
                ktVar = f16455a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ktVar;
    }

    public static void a(kt ktVar) {
        synchronized (f16456b) {
            f16455a = ktVar;
        }
    }
}
