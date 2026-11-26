package com.google.android.gms.internal.cast;

import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h5 {
    public static /* synthetic */ boolean a(Unsafe unsafe, k5 k5Var, long j, Object obj, Object obj2) {
        while (!unsafe.compareAndSwapObject(k5Var, j, obj, obj2)) {
            if (unsafe.getObject(k5Var, j) != obj) {
                return false;
            }
        }
        return true;
    }
}
