package com.google.android.gms.internal.cast;

import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g5 {
    public static /* synthetic */ boolean a(Unsafe unsafe, k5 k5Var, long j, a5 a5Var, a5 a5Var2) {
        while (!unsafe.compareAndSwapObject(k5Var, j, a5Var, a5Var2)) {
            if (unsafe.getObject(k5Var, j) != a5Var) {
                return false;
            }
        }
        return true;
    }
}
