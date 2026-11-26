package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class v2 extends i6 implements j7 {
    private static final v2 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private int zzh;
    private boolean zzi;
    private int zzj;

    static {
        v2 v2Var = new v2();
        zzb = v2Var;
        i6.d(v2.class, v2Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001ဌ\u0000\u0002ဌ\u0001\u0003ဌ\u0002\u0004ဇ\u0003\u0005င\u0004", new Object[]{"zze", "zzf", w1.f11216b, "zzg", u1.f11198b, "zzh", v1.f11209b, "zzi", "zzj"});
        }
        if (i11 == 3) {
            return new v2();
        }
        if (i11 == 4) {
            return new u2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
