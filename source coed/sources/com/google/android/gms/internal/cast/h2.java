package com.google.android.gms.internal.cast;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class h2 extends i6 implements j7 {
    private static final m6<Integer, c2> zzb = new t1();
    private static final h2 zze;
    private int zzf;
    private n2 zzg;
    private c4 zzh;
    private o6<y3> zzi = r7.f11151d;
    private l6 zzj = j6.f11038d;

    static {
        h2 h2Var = new h2();
        zze = h2Var;
        i6.d(h2.class, h2Var);
    }

    public static g2 i() {
        return (g2) zze.f();
    }

    public static /* synthetic */ void k(h2 h2Var, n2 n2Var) {
        h2Var.zzg = n2Var;
        h2Var.zzf |= 1;
    }

    public static void l(h2 h2Var, ArrayList arrayList) {
        List list = h2Var.zzj;
        if (!((o5) list).f11096a) {
            int size = list.size();
            int i10 = size == 0 ? 10 : size + size;
            j6 j6Var = (j6) list;
            if (i10 < j6Var.f11040c) {
                throw new IllegalArgumentException();
            }
            h2Var.zzj = new j6(j6Var.f11040c, Arrays.copyOf(j6Var.f11039b, i10));
        }
        int size2 = arrayList.size();
        int i11 = 0;
        while (i11 < size2) {
            Object obj = arrayList.get(i11);
            i11++;
            ((j6) h2Var.zzj).b(((c2) obj).f10959a);
        }
    }

    @Override // com.google.android.gms.internal.cast.i6
    public final Object e(int i10, i6 i6Var) {
        int i11 = i10 - 1;
        if (i11 == 0) {
            return (byte) 1;
        }
        if (i11 == 2) {
            return new s7(zze, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0002\u0000\u0001ဉ\u0000\u0002ဉ\u0001\u0003\u001b\u0004\u001e", new Object[]{"zzf", "zzg", "zzh", "zzi", y3.class, "zzj", p1.f11105c});
        }
        if (i11 == 3) {
            return new h2();
        }
        if (i11 == 4) {
            return new g2(zze);
        }
        if (i11 != 5) {
            return null;
        }
        return zze;
    }
}
