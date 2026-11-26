package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class i1 extends i6 implements j7 {
    private static final i1 zzb;
    private int zze;
    private int zzf;
    private int zzg;
    private int zzh;
    private int zzi;
    private int zzj;
    private int zzk;
    private int zzl;
    private int zzm;
    private int zzn;
    private int zzo;
    private int zzp;
    private boolean zzq;

    static {
        i1 i1Var = new i1();
        zzb = i1Var;
        i6.d(i1.class, i1Var);
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zzb, "\u0001\f\u0000\u0001\u0001\f\f\u0000\u0000\u0000\u0001င\u0000\u0002င\u0001\u0003ဌ\u0002\u0004ဌ\u0003\u0005ဌ\u0004\u0006ဌ\u0005\u0007ဌ\u0006\bဌ\u0007\tင\b\nင\t\u000bင\n\fဇ\u000b", new Object[]{"zze", "zzf", "zzg", "zzh", e1.f10981a, "zzi", f1.f10992a, "zzj", c1.f10933a, "zzk", g1.f11001a, "zzl", h1.f11013a, "zzm", b1.f10907a, "zzn", "zzo", "zzp", "zzq"});
        }
        if (i11 == 3) {
            return new i1();
        }
        if (i11 == 4) {
            return new d1(zzb);
        }
        if (i11 != 5) {
            return null;
        }
        return zzb;
    }
}
