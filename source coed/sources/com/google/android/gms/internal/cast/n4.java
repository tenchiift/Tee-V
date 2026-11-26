package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class n4 extends i6 implements j7 {
    private static final n4 zzb;
    private int zze;
    private f3 zzf;
    private int zzg;
    private int zzh;
    private int zzi;
    private int zzj;
    private long zzk;
    private o6<f3> zzl = r7.f11151d;

    static {
        n4 n4Var = new n4();
        zzb = n4Var;
        i6.d(n4.class, n4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0007\u0000\u0001\u0001\u0007\u0007\u0000\u0001\u0000\u0001ဉ\u0000\u0002ဌ\u0001\u0003ဌ\u0002\u0004ဌ\u0003\u0005ဌ\u0004\u0006ဂ\u0005\u0007\u001b", new Object[]{"zze", "zzf", "zzg", c1.f10935c, "zzh", b1.f10908b, "zzi", f1.f10993b, "zzj", r1.f11148a, "zzk", "zzl", f3.class});
        }
        if (i11 == 3) {
            return new n4();
        }
        if (i11 == 4) {
            return new j1(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
