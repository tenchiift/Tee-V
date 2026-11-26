package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class q3 extends i6 implements j7 {
    private static final q3 zzb;
    private int zze;
    private int zzf;

    static {
        q3 q3Var = new q3();
        zzb = q3Var;
        i6.d(q3.class, q3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0001\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u0000\u0001ဌ\u0000", new Object[]{"zze", "zzf", k1.f11047b});
        }
        if (i11 == 3) {
            return new q3();
        }
        if (i11 == 4) {
            return new p3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
