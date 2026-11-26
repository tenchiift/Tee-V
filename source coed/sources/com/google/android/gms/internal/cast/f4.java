package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class f4 extends i6 implements j7 {
    private static final f4 zzb;
    private int zze;
    private long zzf;
    private n6 zzg;
    private n6 zzh;

    static {
        f4 f4Var = new f4();
        zzb = f4Var;
        i6.d(f4.class, f4Var);
    }

    public f4() {
        x6 x6Var = x6.f11227d;
        this.zzg = x6Var;
        this.zzh = x6Var;
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0002\u0000\u0001စ\u0000\u0002\u0017\u0003\u0017", new Object[]{"zze", "zzf", "zzg", "zzh"});
        }
        if (i11 == 3) {
            return new f4();
        }
        if (i11 == 4) {
            return new q2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
