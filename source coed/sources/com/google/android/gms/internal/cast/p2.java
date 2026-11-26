package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class p2 extends i6 implements j7 {
    private static final p2 zzb;
    private int zze;
    private f3 zzf;
    private boolean zzg;
    private long zzh;
    private int zzi;
    private int zzj;
    private int zzk;
    private int zzl;
    private int zzm;
    private m4 zzn;
    private int zzo;
    private int zzp;

    static {
        p2 p2Var = new p2();
        zzb = p2Var;
        i6.d(p2.class, p2Var);
    }

    public static o2 i() {
        return (o2) zzb.f();
    }

    public static o2 j(p2 p2Var) {
        g6 g6VarF = zzb.f();
        g6VarF.c(p2Var);
        return (o2) g6VarF;
    }

    public static p2 l() {
        return zzb;
    }

    public static /* synthetic */ void o(p2 p2Var, f3 f3Var) {
        p2Var.zzf = f3Var;
        p2Var.zze |= 1;
    }

    public static /* synthetic */ void p(p2 p2Var, boolean z10) {
        p2Var.zze |= 2;
        p2Var.zzg = z10;
    }

    public static /* synthetic */ void q(p2 p2Var, long j) {
        p2Var.zze |= 4;
        p2Var.zzh = j;
    }

    public static /* synthetic */ void r(p2 p2Var, int i10) {
        p2Var.zze |= 64;
        p2Var.zzl = i10;
    }

    public static /* synthetic */ void s(p2 p2Var, int i10) {
        p2Var.zze |= 128;
        p2Var.zzm = i10;
    }

    public static /* synthetic */ void t(p2 p2Var, int i10) {
        p2Var.zze |= 1024;
        p2Var.zzp = i10;
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\u000b\u0000\u0001\u0001\u000b\u000b\u0000\u0000\u0000\u0001ဉ\u0000\u0002ဇ\u0001\u0003စ\u0002\u0004ဆ\u0003\u0005ဌ\u0004\u0006ဌ\u0005\u0007င\u0006\bင\u0007\tဉ\b\nဌ\t\u000bင\n", new Object[]{"zze", "zzf", "zzg", "zzh", "zzi", "zzj", p1.f11103a, "zzk", o1.f11093a, "zzl", "zzm", "zzn", "zzo", g1.f11002b, "zzp"});
        }
        if (i11 == 3) {
            return new p2();
        }
        if (i11 == 4) {
            return new o2(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
