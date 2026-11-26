package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class d4 extends i6 implements j7 {
    private static final d4 zzb;
    private int zze;
    private int zzf;
    private long zzg;
    private int zzh;

    static {
        d4 d4Var = new d4();
        zzb = d4Var;
        i6.d(d4.class, d4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001ဌ\u0000\u0002ဂ\u0001\u0003ဌ\u0002", new Object[]{"zze", "zzf", q1.f11121b, "zzg", "zzh", r1.f11148a});
        }
        if (i11 == 3) {
            return new d4();
        }
        if (i11 == 4) {
            return new i2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
