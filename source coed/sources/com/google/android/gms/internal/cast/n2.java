package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class n2 extends i6 implements j7 {
    private static final n2 zzb;
    private int zze;
    private String zzf = "";
    private String zzg = "";

    static {
        n2 n2Var = new n2();
        zzb = n2Var;
        i6.d(n2.class, n2Var);
    }

    public static m2 i() {
        return (m2) zzb.f();
    }

    public static /* synthetic */ void k(n2 n2Var, String str) {
        str.getClass();
        n2Var.zze |= 1;
        n2Var.zzf = str;
    }

    public static /* synthetic */ void l(n2 n2Var, String str) {
        str.getClass();
        n2Var.zze |= 2;
        n2Var.zzg = str;
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001ဈ\u0000\u0002ဈ\u0001", new Object[]{"zze", "zzf", "zzg"});
        }
        if (i11 == 3) {
            return new n2();
        }
        if (i11 == 4) {
            return new m2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
