package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class w3 extends i6 implements j7 {
    private static final w3 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private s3 zzh;

    static {
        w3 w3Var = new w3();
        zzb = w3Var;
        i6.d(w3.class, w3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001င\u0000\u0002င\u0001\u0003ဉ\u0002", new Object[]{"zze", "zzf", "zzg", "zzh"});
        }
        if (i11 == 3) {
            return new w3();
        }
        if (i11 == 4) {
            return new v3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
