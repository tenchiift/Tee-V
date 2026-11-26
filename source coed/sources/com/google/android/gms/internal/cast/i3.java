package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class i3 extends i6 implements j7 {
    private static final i3 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private int zzh;
    private int zzi;

    static {
        i3 i3Var = new i3();
        zzb = i3Var;
        i6.d(i3.class, i3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001င\u0000\u0002င\u0001\u0003င\u0002\u0004င\u0003", new Object[]{"zze", "zzf", "zzg", "zzh", "zzi"});
        }
        if (i11 == 3) {
            return new i3();
        }
        if (i11 == 4) {
            return new h3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
