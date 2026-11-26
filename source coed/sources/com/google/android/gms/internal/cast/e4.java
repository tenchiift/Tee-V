package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class e4 extends i6 implements j7 {
    private static final e4 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private boolean zzh;
    private boolean zzi;
    private int zzj;
    private int zzk;

    static {
        e4 e4Var = new e4();
        zzb = e4Var;
        i6.d(e4.class, e4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0000\u0000\u0001င\u0000\u0002ဌ\u0001\u0003ဇ\u0002\u0004ဇ\u0003\u0005ဌ\u0004\u0006ဆ\u0005", new Object[]{"zze", "zzf", "zzg", r1.f11149b, "zzh", "zzi", "zzj", c1.f10934b, "zzk"});
        }
        if (i11 == 3) {
            return new e4();
        }
        if (i11 == 4) {
            return new k2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
