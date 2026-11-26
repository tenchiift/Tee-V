package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class s3 extends i6 implements j7 {
    private static final s3 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private int zzh;

    static {
        s3 s3Var = new s3();
        zzb = s3Var;
        i6.d(s3.class, s3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001ဌ\u0000\u0002င\u0001\u0003င\u0002", new Object[]{"zze", "zzf", k1.f11047b, "zzg", "zzh"});
        }
        if (i11 == 3) {
            return new s3();
        }
        if (i11 == 4) {
            return new r3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
