package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class g4 extends i6 implements j7 {
    private static final g4 zzb;
    private int zze;
    private boolean zzf;
    private boolean zzg;
    private boolean zzh;
    private boolean zzi;
    private int zzj;
    private int zzk;
    private boolean zzl;

    static {
        g4 g4Var = new g4();
        zzb = g4Var;
        i6.d(g4.class, g4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            m0 m0Var = m0.f11077b;
            return new s7(zzb, "\u0001\u0007\u0000\u0001\u0001\u0007\u0007\u0000\u0000\u0000\u0001ဇ\u0000\u0002ဇ\u0001\u0003ဇ\u0002\u0004ဇ\u0003\u0005ဌ\u0004\u0006ဌ\u0005\u0007ဇ\u0006", new Object[]{"zze", "zzf", "zzg", "zzh", "zzi", "zzj", m0Var, "zzk", m0Var, "zzl"});
        }
        if (i11 == 3) {
            return new g4();
        }
        if (i11 == 4) {
            return new s2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
