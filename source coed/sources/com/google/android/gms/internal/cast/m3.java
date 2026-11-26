package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class m3 extends i6 implements j7 {
    private static final m6<Integer, Object> zzb = new k1();
    private static final m3 zze;
    private int zzf;
    private boolean zzh;
    private w4 zzi;
    private boolean zzj;
    private String zzg = "";
    private l6 zzk = j6.f11038d;

    static {
        m3 m3Var = new m3();
        zze = m3Var;
        i6.d(m3.class, m3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zze, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0001\u0000\u0001ဈ\u0000\u0002ဇ\u0001\u0003ဉ\u0002\u0004ဇ\u0003\u0005,", new Object[]{"zzf", "zzg", "zzh", "zzi", "zzj", "zzk", n1.f11091c});
        }
        if (i11 == 3) {
            return new m3();
        }
        if (i11 == 4) {
            return new l3(zze);
        }
        if (i11 != 5) {
            return null;
        }
        return zze;
    }
}
