package com.google.android.gms.internal.cast;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class h8 extends f8 {
    @Override // com.google.android.gms.internal.cast.f8
    public final int a(Object obj) {
        g8 g8Var = (g8) obj;
        int i10 = g8Var.f11010c;
        if (i10 != -1) {
            return i10;
        }
        g8Var.f11010c = 0;
        return 0;
    }

    @Override // com.google.android.gms.internal.cast.f8
    public final int b(Object obj) {
        g8 g8Var = (g8) obj;
        int i10 = g8Var.f11010c;
        if (i10 != -1) {
            return i10;
        }
        g8Var.f11010c = 0;
        return 0;
    }

    @Override // com.google.android.gms.internal.cast.f8
    public final /* synthetic */ g8 c(Object obj) {
        return ((i6) obj).zzc;
    }

    @Override // com.google.android.gms.internal.cast.f8
    public final Object d(Object obj, Object obj2) {
        g8 g8Var = (g8) obj2;
        if (g8Var.equals(g8.f11007d)) {
            return obj;
        }
        g8 g8Var2 = (g8) obj;
        g8Var2.getClass();
        int[] iArrCopyOf = Arrays.copyOf(g8Var2.f11008a, 0);
        System.arraycopy(g8Var.f11008a, 0, iArrCopyOf, 0, 0);
        Object[] objArrCopyOf = Arrays.copyOf(g8Var2.f11009b, 0);
        System.arraycopy(g8Var.f11009b, 0, objArrCopyOf, 0, 0);
        return new g8(iArrCopyOf, objArrCopyOf);
    }

    @Override // com.google.android.gms.internal.cast.f8
    public final void e(Object obj) {
        g8 g8Var = ((i6) obj).zzc;
    }

    @Override // com.google.android.gms.internal.cast.f8
    public final /* synthetic */ void f(Object obj, Object obj2) {
        ((i6) obj).zzc = (g8) obj2;
    }
}
