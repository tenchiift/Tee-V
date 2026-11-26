package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class w4 extends i6 implements j7 {
    private static final m6<Integer, Object> zzb = new r1();
    private static final w4 zze;
    private int zzf;
    private int zzg;
    private int zzh;
    private l6 zzi = j6.f11038d;
    private int zzj;

    static {
        w4 w4Var = new w4();
        zze = w4Var;
        i6.d(w4.class, w4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zze, "\u0001\u0004\u0000\u0001\u0001\u0005\u0004\u0000\u0001\u0000\u0001ဌ\u0000\u0002ဌ\u0001\u0003\u001e\u0005ဌ\u0002", new Object[]{"zzf", "zzg", o1.f11095c, "zzh", f1.f10993b, "zzi", n1.f11091c, "zzj", u1.f11197a});
        }
        if (i11 == 3) {
            return new w4();
        }
        if (i11 == 4) {
            return new x3(zze);
        }
        if (i11 != 5) {
            return null;
        }
        return zze;
    }
}
