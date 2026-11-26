package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class u4 extends i6 implements j7 {
    private static final u4 zzb;
    private int zze;
    private int zzf;
    private o6<i4> zzg;
    private o6<i4> zzh;
    private int zzi;

    static {
        u4 u4Var = new u4();
        zzb = u4Var;
        i6.d(u4.class, u4Var);
    }

    public u4() {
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
            return new s7(zzb, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0002\u0000\u0001ဌ\u0000\u0002\u001b\u0003\u001b\u0004င\u0001", new Object[]{"zze", "zzf", y1.f11235b, "zzg", i4.class, "zzh", i4.class, "zzi"});
        }
        if (i11 == 3) {
            return new u4();
        }
        if (i11 == 4) {
            return new r3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
