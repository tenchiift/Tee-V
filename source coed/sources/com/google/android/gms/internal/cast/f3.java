package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class f3 extends i6 implements j7 {
    private static final f3 zzb;
    private int zze;
    private String zzf = "";
    private String zzg = "";

    static {
        f3 f3Var = new f3();
        zzb = f3Var;
        i6.d(f3.class, f3Var);
    }

    public static e3 i() {
        return (e3) zzb.f();
    }

    public static /* synthetic */ void k(f3 f3Var, String str) {
        str.getClass();
        f3Var.zze |= 1;
        f3Var.zzf = str;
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
            return new f3();
        }
        if (i11 == 4) {
            return new e3(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
