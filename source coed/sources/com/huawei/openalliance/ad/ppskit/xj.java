package com.huawei.openalliance.ad.ppskit;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public class xj {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static volatile xm f20153a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f20154b = new byte[0];

    public static xm a(Context context) {
        xm xmVar;
        if (f20153a != null) {
            return f20153a;
        }
        synchronized (f20154b) {
            try {
                if (f20153a == null) {
                    f20153a = new xp();
                }
                xmVar = f20153a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return xmVar;
    }

    public static void a(xm xmVar) {
        synchronized (f20154b) {
            f20153a = xmVar;
        }
    }
}
