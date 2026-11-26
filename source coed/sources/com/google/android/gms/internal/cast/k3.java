package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class k3 extends i6 implements j7 {
    private static final k3 zzb;
    private int zze;
    private boolean zzf;
    private int zzg;
    private int zzh;
    private int zzi;
    private e4 zzj;
    private int zzk;

    static {
        k3 k3Var = new k3();
        zzb = k3Var;
        i6.d(k3.class, k3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0000\u0000\u0001ဇ\u0000\u0002ဌ\u0001\u0003ဌ\u0002\u0004ဌ\u0003\u0005ဉ\u0004\u0006ဌ\u0005", new Object[]{"zze", "zzf", "zzg", f1.f10993b, "zzh", h1.f11014b, "zzi", q1.f11120a, "zzj", "zzk", g1.f11002b});
        }
        if (i11 == 3) {
            return new k3();
        }
        if (i11 == 4) {
            return new j1(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
