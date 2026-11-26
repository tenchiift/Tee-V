package com.huawei.hms.ads;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public class cm {
    private static volatile cx Code;
    private static final byte[] V = new byte[0];

    public static cx Code(Context context) {
        if (Code == null) {
            synchronized (V) {
                try {
                    if (Code == null) {
                        Code = cl.Z(context) ? cs.Code(context) : cu.Code(context);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return Code;
    }
}
