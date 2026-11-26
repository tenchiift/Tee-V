package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class f2 extends i6 implements j7 {
    private static final m6<Integer, c2> zzb = new r1();
    private static final f2 zze;
    private int zzf;
    private String zzg = "";
    private String zzh = "";
    private l6 zzi = j6.f11038d;

    static {
        f2 f2Var = new f2();
        zze = f2Var;
        i6.d(f2.class, f2Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zze, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0001\u0000\u0001ဈ\u0000\u0002ဈ\u0001\u0003\u001e", new Object[]{"zzf", "zzg", "zzh", "zzi", p1.f11105c});
        }
        if (i11 == 3) {
            return new f2();
        }
        if (i11 == 4) {
            return new e2(zze);
        }
        if (i11 != 5) {
            return null;
        }
        return zze;
    }
}
