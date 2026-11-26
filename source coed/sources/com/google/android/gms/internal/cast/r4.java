package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class r4 extends i6 implements j7 {
    private static final r4 zzb;
    private int zze;
    private j2 zzf;

    static {
        r4 r4Var = new r4();
        zzb = r4Var;
        i6.d(r4.class, r4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0001\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u0000\u0001ဉ\u0000", new Object[]{"zze", "zzf"});
        }
        if (i11 == 3) {
            return new r4();
        }
        if (i11 == 4) {
            return new l3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
