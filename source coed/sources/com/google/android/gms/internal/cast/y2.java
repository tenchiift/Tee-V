package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class y2 extends i6 implements j7 {
    private static final y2 zzb;
    private int zze;
    private int zzf;
    private int zzg;

    static {
        y2 y2Var = new y2();
        zzb = y2Var;
        i6.d(y2.class, y2Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001ဌ\u0000\u0002ဌ\u0001", new Object[]{"zze", "zzf", w1.f11215a, "zzg", v1.f11208a});
        }
        if (i11 == 3) {
            return new y2();
        }
        if (i11 == 4) {
            return new d1(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
