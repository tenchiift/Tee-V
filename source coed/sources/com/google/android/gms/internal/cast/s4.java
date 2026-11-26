package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class s4 extends i6 implements j7 {
    private static final s4 zzb;
    private int zze;
    private long zzf;
    private boolean zzg;
    private long zzh;
    private boolean zzi;

    static {
        s4 s4Var = new s4();
        zzb = s4Var;
        i6.d(s4.class, s4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001ဂ\u0000\u0002ဇ\u0001\u0003ဂ\u0002\u0004ဇ\u0003", new Object[]{"zze", "zzf", "zzg", "zzh", "zzi"});
        }
        if (i11 == 3) {
            return new s4();
        }
        if (i11 == 4) {
            return new n3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
