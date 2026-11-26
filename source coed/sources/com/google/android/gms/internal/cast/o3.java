package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class o3 extends i6 implements j7 {
    private static final o3 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private l6 zzh;
    private l6 zzi;
    private o6<String> zzj;
    private o6<String> zzk;
    private int zzl;

    static {
        o3 o3Var = new o3();
        zzb = o3Var;
        i6.d(o3.class, o3Var);
    }

    public o3() {
        j6 j6Var = j6.f11038d;
        this.zzh = j6Var;
        this.zzi = j6Var;
        r7<Object> r7Var = r7.f11151d;
        this.zzj = r7Var;
        this.zzk = r7Var;
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0007\u0000\u0001\u0001\u0007\u0007\u0000\u0004\u0000\u0001င\u0000\u0002ဌ\u0001\u0003\u0016\u0004\u0016\u0005\u001a\u0006\u001a\u0007ဌ\u0002", new Object[]{"zze", "zzf", "zzg", k1.f11047b, "zzh", "zzi", "zzj", "zzk", "zzl", f1.f10993b});
        }
        if (i11 == 3) {
            return new o3();
        }
        if (i11 == 4) {
            return new n3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
