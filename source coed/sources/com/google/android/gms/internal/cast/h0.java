package com.google.android.gms.internal.cast;

import android.os.Build;

/* JADX INFO: loaded from: classes.dex */
public final class h0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f11012a;

    static {
        int i10 = Build.VERSION.SDK_INT;
        f11012a = i10 >= 23 ? 67108864 : 0;
        if (i10 < 31 && i10 >= 30) {
            String str = Build.VERSION.CODENAME;
            if (str.length() != 1 || str.charAt(0) < 'S') {
                return;
            }
            str.charAt(0);
        }
    }
}
