package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class m8 extends o8 {
    @Override // com.google.android.gms.internal.cast.o8
    public final double a(Object obj, long j) {
        return Double.longBitsToDouble(k(obj, j));
    }

    @Override // com.google.android.gms.internal.cast.o8
    public final float b(Object obj, long j) {
        return Float.intBitsToFloat(j(obj, j));
    }

    @Override // com.google.android.gms.internal.cast.o8
    public final void c(Object obj, long j, boolean z10) {
        if (p8.f11115g) {
            p8.c(obj, j, z10 ? (byte) 1 : (byte) 0);
        } else {
            p8.d(obj, j, z10 ? (byte) 1 : (byte) 0);
        }
    }

    @Override // com.google.android.gms.internal.cast.o8
    public final void d(Object obj, long j, byte b10) {
        if (p8.f11115g) {
            p8.c(obj, j, b10);
        } else {
            p8.d(obj, j, b10);
        }
    }

    @Override // com.google.android.gms.internal.cast.o8
    public final void e(Object obj, long j, double d10) {
        o(obj, j, Double.doubleToLongBits(d10));
    }

    @Override // com.google.android.gms.internal.cast.o8
    public final void f(Object obj, long j, float f10) {
        n(obj, j, Float.floatToIntBits(f10));
    }

    @Override // com.google.android.gms.internal.cast.o8
    public final boolean g(Object obj, long j) {
        return p8.f11115g ? p8.i(obj, j) : p8.j(obj, j);
    }
}
