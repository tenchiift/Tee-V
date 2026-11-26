package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.utils.ar;

/* JADX INFO: loaded from: classes3.dex */
public class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17726a = "GrsManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static volatile ak f17727b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f17728c = new byte[0];

    public static ak a(Context context) {
        ak afVar;
        if (f17727b == null) {
            synchronized (f17728c) {
                try {
                    if (f17727b == null) {
                        if (s.f(context) && ar.c()) {
                            afVar = new ad(context);
                        } else {
                            afVar = ar.a() ? new af(context) : new ah(context);
                        }
                        f17727b = afVar;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f17727b;
    }
}
