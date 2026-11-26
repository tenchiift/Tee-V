package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public abstract class lg {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16532a = "RemoteCallUtil";

    /* JADX WARN: Multi-variable type inference failed */
    public static <T> T a(String str, Class<T> cls) {
        if (cls == null || cls == String.class) {
            return str;
        }
        if (!cls.isPrimitive()) {
            return (T) bq.b(str, cls, new Class[0]);
        }
        String str2 = "Response type: " + cls + " not supported!";
        lw.c(f16532a, str2);
        throw new IllegalArgumentException(str2);
    }
}
