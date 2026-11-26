package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class x2 extends i6 implements j7 {
    private static final x2 zzb;
    private o6<a3> zzA;
    private o6<p4> zzB;
    private int zzC;
    private int zzD;
    private f3 zzE;
    private int zzF;
    private v2 zzG;
    private o6<f3> zzH;
    private f3 zzI;
    private int zzJ;
    private int zzK;
    private int zzL;
    private int zzM;
    private int zzN;
    private int zzO;
    private v4 zzP;
    private p2 zzQ;
    private f2 zzR;
    private z3 zzS;
    private n4 zzT;
    private d4 zzU;
    private o6<n2> zzV;
    private int zzW;
    private h4 zzX;
    private o6<r2> zzY;
    private boolean zzZ;
    private boolean zzaa;
    private int zzab;
    private h2 zzac;
    private l4 zzad;
    private u3 zzae;
    private g4 zzaf;
    private s4 zzag;
    private y2 zzah;
    private int zzai;
    private int zzaj;
    private int zzak;
    private int zze;
    private int zzf;
    private long zzg;
    private long zzh;
    private int zzi;
    private q3 zzj;
    private k4 zzk;
    private o3 zzl;
    private k3 zzm;
    private t2 zzn;
    private j4 zzo;
    private l2 zzp;
    private u4 zzq;
    private j3 zzs;
    private m1 zzt;
    private f4 zzv;
    private o6<s3> zzy;
    private o6<w3> zzz;
    private byte zzal = 2;
    private String zzr = "";
    private String zzu = "";
    private String zzw = "";
    private l6 zzx = j6.f11038d;

    static {
        x2 x2Var = new x2();
        zzb = x2Var;
        i6.d(x2.class, x2Var);
    }

    public x2() {
        r7<Object> r7Var = r7.f11151d;
        this.zzy = r7Var;
        this.zzz = r7Var;
        this.zzA = r7Var;
        this.zzB = r7Var;
        this.zzH = r7Var;
        this.zzV = r7Var;
        this.zzY = r7Var;
    }

    public static w2 j() {
        return (w2) zzb.f();
    }

    public static w2 k(x2 x2Var) {
        g6 g6VarF = zzb.f();
        g6VarF.c(x2Var);
        return (w2) g6VarF;
    }

    public static /* synthetic */ void o(x2 x2Var, int i10) {
        x2Var.zze |= 268435456;
        x2Var.zzO = i10;
    }

    public static /* synthetic */ void p(x2 x2Var, p2 p2Var) {
        x2Var.zzQ = p2Var;
        x2Var.zze |= 1073741824;
    }

    public static /* synthetic */ void q(x2 x2Var, n2 n2Var) {
        o6<n2> o6Var = x2Var.zzV;
        if (!o6Var.zzc()) {
            int size = o6Var.size();
            x2Var.zzV = o6Var.c(size == 0 ? 10 : size + size);
        }
        x2Var.zzV.add(n2Var);
    }

    public static /* synthetic */ void r(x2 x2Var, h2 h2Var) {
        x2Var.zzac = h2Var;
        x2Var.zzf |= 256;
    }

    public static /* synthetic */ void s(x2 x2Var, long j) {
        x2Var.zze |= 2;
        x2Var.zzh = j;
    }

    public static /* synthetic */ void t(x2 x2Var, String str) {
        x2Var.zze |= 2048;
        x2Var.zzr = str;
    }

    public static /* synthetic */ void u(x2 x2Var, String str) {
        str.getClass();
        x2Var.zze |= 16384;
        x2Var.zzu = str;
    }

    public static /* synthetic */ void v(x2 x2Var, String str) {
        x2Var.zze |= 65536;
        x2Var.zzw = str;
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return Byte.valueOf(this.zzal);
        }
        if (i11 == 2) {
            return new s7(zzb, "\u00019\u0000\u0002\u000199\u0000\b\u0001\u0001ဂ\u0000\u0002ဂ\u0001\u0003ဌ\u0002\u0004ဉ\u0003\u0005ဉ\u0004\u0006ဉ\u0005\u0007ဉ\u0006\bဉ\u0007\tဈ\u000e\nဉ\b\u000bဉ\t\fဉ\n\rဈ\u000b\u000eဉ\f\u000fဉ\r\u0010ဉ\u000f\u0011ဈ\u0010\u0012\u0016\u0013\u001b\u0014\u001b\u0015\u001b\u0016\u001b\u0017ဌ\u0011\u0018ဉ\u0015\u0019\u001b\u001aဉ\u0016\u001bဌ\u0018\u001cင\u0019\u001dင\u001a\u001eင\u001b\u001fဆ\u001c ဉ\u001d!ဉ\u001e\"ဉ\u001f#ဌ\u0012$ဉ\u0013%ᐉ &ဉ!'ဉ\"(\u001b)ဌ#*ဉ$+\u001b,ဌ\u0017-ဇ%.ဇ&/ဌ'0ဉ(1င\u00142ဉ)3ဉ*4ဉ+5ဉ,6ဉ-7ဌ.8ဌ/9ဌ0", new Object[]{"zze", "zzf", "zzg", "zzh", "zzi", h1.f11015c, "zzj", "zzk", "zzl", "zzm", "zzn", "zzu", "zzo", "zzp", "zzq", "zzr", "zzs", "zzt", "zzv", "zzw", "zzx", "zzy", s3.class, "zzz", w3.class, "zzA", a3.class, "zzB", p4.class, "zzC", f1.f10994c, "zzG", "zzH", f3.class, "zzI", "zzK", n1.f11090b, "zzL", "zzM", "zzN", "zzO", "zzP", "zzQ", "zzR", "zzD", x1.f11223b, "zzE", "zzS", "zzT", "zzU", "zzV", n2.class, "zzW", e1.f10983c, "zzX", "zzY", r2.class, "zzJ", l1.f11061b, "zzZ", "zzaa", "zzab", y1.f11234a, "zzac", "zzF", "zzad", "zzae", "zzaf", "zzag", "zzah", "zzai", t1.f11180a, "zzaj", s1.f11167b, "zzak", s1.f11166a});
        }
        if (i11 == 3) {
            return new x2();
        }
        if (i11 == 4) {
            return new w2(zzb);
        }
        if (i11 == 5) {
            return zzb;
        }
        this.zzal = i6Var == null ? (byte) 0 : (byte) 1;
        return null;
    }

    public final p2 i() {
        p2 p2Var = this.zzQ;
        return p2Var == null ? p2.l() : p2Var;
    }
}
