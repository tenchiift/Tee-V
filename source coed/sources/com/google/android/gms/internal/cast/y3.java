package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class y3 extends i6 implements j7 {
    private static final y3 zzb;
    private int zze;
    private int zzf;
    private int zzg;

    static {
        y3 y3Var = new y3();
        zzb = y3Var;
        i6.d(y3.class, y3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001ဌ\u0000\u0002င\u0001", new Object[]{"zze", "zzf", e1.f10982b, "zzg"});
        }
        if (i11 == 3) {
            return new y3();
        }
        if (i11 == 4) {
            return new x3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
