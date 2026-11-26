package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class z3 extends i6 implements j7 {
    private static final z3 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private int zzh;
    private byte zzi = 2;

    static {
        z3 z3Var = new z3();
        zzb = z3Var;
        i6.d(z3.class, z3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return Byte.valueOf(this.zzi);
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0001\u0001ᔌ\u0000\u0002င\u0001\u0003ဌ\u0002", new Object[]{"zze", "zzf", p1.f11104b, "zzg", "zzh", q1.f11122c});
        }
        if (i11 == 3) {
            return new z3();
        }
        if (i11 == 4) {
            return new e2(zzb);
        }
        if (i11 == 5) {
            return zzb;
        }
        this.zzi = i6Var == null ? (byte) 0 : (byte) 1;
        return null;
    }
}
