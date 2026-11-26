package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class p4 extends i6 implements j7 {
    private static final p4 zzb;
    private int zze;
    private String zzf = "";
    private o6<s3> zzg;
    private o6<f3> zzh;
    private boolean zzi;

    static {
        p4 p4Var = new p4();
        zzb = p4Var;
        i6.d(p4.class, p4Var);
    }

    public p4() {
        r7<Object> r7Var = r7.f11151d;
        this.zzg = r7Var;
        this.zzh = r7Var;
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0002\u0000\u0001ဈ\u0000\u0002\u001b\u0003\u001b\u0004ဇ\u0001", new Object[]{"zze", "zzf", "zzg", s3.class, "zzh", f3.class, "zzi"});
        }
        if (i11 == 3) {
            return new p4();
        }
        if (i11 == 4) {
            return new o4(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
