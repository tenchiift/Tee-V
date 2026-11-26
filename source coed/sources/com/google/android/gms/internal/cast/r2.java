package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class r2 extends i6 implements j7 {
    private static final r2 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private int zzh;
    private int zzi;

    static {
        r2 r2Var = new r2();
        zzb = r2Var;
        i6.d(r2.class, r2Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001ဋ\u0000\u0002ဋ\u0001\u0003ဌ\u0002\u0004င\u0003", new Object[]{"zze", "zzf", "zzg", "zzh", o1.f11094b, "zzi"});
        }
        if (i11 == 3) {
            return new r2();
        }
        if (i11 == 4) {
            return new q2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
