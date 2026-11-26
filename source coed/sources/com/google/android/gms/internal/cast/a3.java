package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class a3 extends i6 implements j7 {
    private static final a3 zzb;
    private int zze;
    private int zzf = 0;
    private Object zzg;
    private long zzh;

    static {
        a3 a3Var = new a3();
        zzb = a3Var;
        i6.d(a3.class, a3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0004\u0001\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001စ\u0000\u0002်\u0000\u0003ဵ\u0000\u0004း\u0000", new Object[]{"zzg", "zzf", "zze", "zzh"});
        }
        if (i11 == 3) {
            return new a3();
        }
        if (i11 == 4) {
            return new z2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
