package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class l4 extends i6 implements j7 {
    private static final l4 zzb;
    private int zze;
    private o6<t4> zzf;
    private o6<d3> zzg;
    private r4 zzh;

    static {
        l4 l4Var = new l4();
        zzb = l4Var;
        i6.d(l4.class, l4Var);
    }

    public l4() {
        r7<Object> r7Var = r7.f11151d;
        this.zzf = r7Var;
        this.zzg = r7Var;
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0002\u0000\u0001\u001b\u0002\u001b\u0003ဉ\u0000", new Object[]{"zze", "zzf", t4.class, "zzg", d3.class, "zzh"});
        }
        if (i11 == 3) {
            return new l4();
        }
        if (i11 == 4) {
            return new g3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
