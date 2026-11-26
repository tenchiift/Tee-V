package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class v4 extends i6 implements j7 {
    private static final v4 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private o6<f3> zzh;
    private o6<f3> zzi;
    private int zzj;

    static {
        v4 v4Var = new v4();
        zzb = v4Var;
        i6.d(v4.class, v4Var);
    }

    public v4() {
        r7<Object> r7Var = r7.f11151d;
        this.zzh = r7Var;
        this.zzi = r7Var;
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0002\u0000\u0001ဌ\u0000\u0002ဌ\u0001\u0003\u001b\u0004\u001b\u0005ဌ\u0002", new Object[]{"zze", "zzf", k1.f11048c, "zzg", l1.f11062c, "zzh", f3.class, "zzi", f3.class, "zzj", f1.f10993b});
        }
        if (i11 == 3) {
            return new v4();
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
