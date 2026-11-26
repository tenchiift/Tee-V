package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class j2 extends i6 implements j7 {
    private static final j2 zzb;
    private int zze;
    private int zzf;
    private double zzg;
    private double zzh;
    private double zzi;
    private double zzj;

    static {
        j2 j2Var = new j2();
        zzb = j2Var;
        i6.d(j2.class, j2Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001ဋ\u0000\u0002က\u0001\u0003က\u0002\u0004က\u0003\u0005က\u0004", new Object[]{"zze", "zzf", "zzg", "zzh", "zzi", "zzj"});
        }
        if (i11 == 3) {
            return new j2();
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
