package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class t2 extends i6 implements j7 {
    private static final t2 zzb;
    private int zze;
    private int zzf;

    static {
        t2 t2Var = new t2();
        zzb = t2Var;
        i6.d(t2.class, t2Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0001\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u0000\u0001ဌ\u0000", new Object[]{"zze", "zzf", m0.f11076a});
        }
        if (i11 == 3) {
            return new t2();
        }
        if (i11 == 4) {
            return new s2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
