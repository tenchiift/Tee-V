package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class k4 extends i6 implements j7 {
    private static final k4 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private int zzh;

    static {
        k4 k4Var = new k4();
        zzb = k4Var;
        i6.d(k4.class, k4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001င\u0000\u0002ဌ\u0001\u0003င\u0002", new Object[]{"zze", "zzf", "zzg", t1.f11181b, "zzh"});
        }
        if (i11 == 3) {
            return new k4();
        }
        if (i11 == 4) {
            return new b3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
