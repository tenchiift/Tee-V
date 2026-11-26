package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class c4 extends i6 implements j7 {
    private static final c4 zzb;
    private int zze;
    private String zzf = "";
    private String zzg = "";

    static {
        c4 c4Var = new c4();
        zzb = c4Var;
        i6.d(c4.class, c4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001ဈ\u0000\u0002ဈ\u0001", new Object[]{"zze", "zzf", "zzg"});
        }
        if (i11 == 3) {
            return new c4();
        }
        if (i11 == 4) {
            return new b4(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
