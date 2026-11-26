package com.google.android.gms.internal.cast;

import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f5 {
    public static /* synthetic */ boolean a(Unsafe unsafe, k5 k5Var, long j, j5 j5Var, j5 j5Var2) {
        while (!unsafe.compareAndSwapObject(k5Var, j, j5Var, j5Var2)) {
            if (unsafe.getObject(k5Var, j) != j5Var) {
                return false;
            }
        }
        return true;
    }
}
