package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class h4 extends i6 implements j7 {
    private static final h4 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private int zzh;

    static {
        h4 h4Var = new h4();
        zzb = h4Var;
        i6.d(h4.class, h4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001င\u0000\u0002င\u0001\u0003င\u0002", new Object[]{"zze", "zzf", "zzg", "zzh"});
        }
        if (i11 == 3) {
            return new h4();
        }
        if (i11 == 4) {
            return new u2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
