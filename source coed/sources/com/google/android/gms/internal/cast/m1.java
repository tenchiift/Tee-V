package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class m1 extends i6 implements j7 {
    private static final m1 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private int zzh;
    private int zzi;
    private i1 zzj;
    private int zzk;

    static {
        m1 m1Var = new m1();
        zzb = m1Var;
        i6.d(m1.class, m1Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0000\u0000\u0001င\u0000\u0002ဌ\u0001\u0003င\u0002\u0004င\u0003\u0005ဉ\u0004\u0006ဌ\u0005", new Object[]{"zze", "zzf", "zzg", l1.f11060a, "zzh", "zzi", "zzj", "zzk", k1.f11046a});
        }
        if (i11 == 3) {
            return new m1();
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
