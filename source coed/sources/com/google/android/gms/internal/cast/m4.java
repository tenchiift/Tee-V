package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class m4 extends i6 implements j7 {
    private static final m4 zzb;
    private int zze;
    private int zzf;
    private int zzg;

    static {
        m4 m4Var = new m4();
        zzb = m4Var;
        i6.d(m4.class, m4Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            w1 w1Var = w1.f11216b;
            return new s7(zzb, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001ဌ\u0000\u0002ဌ\u0001", new Object[]{"zze", "zzf", w1Var, "zzg", w1Var});
        }
        if (i11 == 3) {
            return new m4();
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
