package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class j3 extends i6 implements j7 {
    private static final j3 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private int zzh;
    private o6<i3> zzi = r7.f11151d;

    static {
        j3 j3Var = new j3();
        zzb = j3Var;
        i6.d(j3.class, j3Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0001\u0000\u0001င\u0000\u0002င\u0001\u0003င\u0002\u0004\u001b", new Object[]{"zze", "zzf", "zzg", "zzh", "zzi", i3.class});
        }
        if (i11 == 3) {
            return new j3();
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
