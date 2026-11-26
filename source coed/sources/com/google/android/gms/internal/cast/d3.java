package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class d3 extends i6 implements j7 {
    private static final d3 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private j2 zzh;

    static {
        d3 d3Var = new d3();
        zzb = d3Var;
        i6.d(d3.class, d3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001ဌ\u0000\u0002ဋ\u0001\u0003ဉ\u0002", new Object[]{"zze", "zzf", x1.f11222a, "zzg", "zzh"});
        }
        if (i11 == 3) {
            return new d3();
        }
        if (i11 == 4) {
            return new b3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
