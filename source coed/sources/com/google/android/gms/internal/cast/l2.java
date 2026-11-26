package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class l2 extends i6 implements j7 {
    private static final l2 zzb;
    private int zze;
    private int zzf;
    private boolean zzg;
    private int zzh;
    private boolean zzi;
    private o6<i4> zzj;
    private o6<i4> zzk;
    private String zzl;

    static {
        l2 l2Var = new l2();
        zzb = l2Var;
        i6.d(l2.class, l2Var);
    }

    public l2() {
        r7<Object> r7Var = r7.f11151d;
        this.zzj = r7Var;
        this.zzk = r7Var;
        this.zzl = "";
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0007\u0000\u0001\u0001\t\u0007\u0000\u0002\u0000\u0001ဌ\u0000\u0002ဇ\u0001\u0003ဌ\u0002\u0004ဇ\u0003\u0007\u001b\b\u001b\tဈ\u0004", new Object[]{"zze", "zzf", n1.f11089a, "zzg", "zzh", f1.f10993b, "zzi", "zzj", i4.class, "zzk", i4.class, "zzl"});
        }
        if (i11 == 3) {
            return new l2();
        }
        if (i11 == 4) {
            return new k2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
