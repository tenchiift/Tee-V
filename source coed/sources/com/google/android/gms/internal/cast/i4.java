package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class i4 extends i6 implements j7 {
    private static final i4 zzb;
    private int zze;
    private int zzf;
    private String zzg = "";

    static {
        i4 i4Var = new i4();
        zzb = i4Var;
        i6.d(i4.class, i4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001င\u0000\u0002ဈ\u0001", new Object[]{"zze", "zzf", "zzg"});
        }
        if (i11 == 3) {
            return new i4();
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
