package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class u3 extends i6 implements j7 {
    private static final u3 zzb;
    private int zze;
    private o6<m3> zzf = r7.f11151d;
    private boolean zzg;
    private boolean zzh;

    static {
        u3 u3Var = new u3();
        zzb = u3Var;
        i6.d(u3.class, u3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0001\u0000\u0001\u001b\u0002ဇ\u0000\u0003ဇ\u0001", new Object[]{"zze", "zzf", m3.class, "zzg", "zzh"});
        }
        if (i11 == 3) {
            return new u3();
        }
        if (i11 == 4) {
            return new t3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
