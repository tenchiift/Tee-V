package nh;

import ag.g0;
import ah.k5;
import og.i0;

/* JADX INFO: loaded from: classes4.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final fg.c f29133a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f29134b;

    public static final class a {
        public static final void a(h hVar, fg.c cVar, u uVar) {
            long jF;
            if (hVar.f29134b < 1) {
                return;
            }
            if (uVar.f29191c == 0) {
                cc.n nVar = g0.f588c;
                jF = (System.currentTimeMillis() + g0.f586a) - cVar.f22874g;
            } else {
                long j = uVar.f29194f;
                i0 i0Var = uVar.f29189a.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                jF = j + i0Var.f();
            }
            int i10 = uVar.f29191c;
            if (i10 == 0) {
                k5.d(null, null, new ng.h(cVar), Integer.valueOf((int) (jF / 1000)), 3);
            } else {
                if (i10 != 1) {
                    return;
                }
                k5.d(null, cVar, null, Integer.valueOf((int) (jF / 1000)), 5);
            }
        }
    }

    public h(fg.c cVar) {
        this.f29133a = cVar;
    }
}
