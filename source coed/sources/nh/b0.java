package nh;

import ag.g0;
import og.i0;

/* JADX INFO: loaded from: classes4.dex */
public final class b0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ng.e f29099a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ d0 f29100b;

    public b0(ng.e eVar, d0 d0Var) {
        this.f29099a = eVar;
        this.f29100b = d0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            if (this.f29099a.equals(this.f29100b.f29107a.f29190b)) {
                d0 d0Var = this.f29100b;
                u uVar = d0Var.f29107a;
                if (uVar.f29191c != 1) {
                    d0.e(d0Var, null, 3);
                    return;
                }
                ng.h hVar = uVar.f29192d;
                if (hVar == null) {
                    d0.e(d0Var, uVar.f29190b, 2);
                    return;
                }
                long j = uVar.f29194f;
                i0 i0Var = uVar.f29189a.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                d0.c(d0Var, hVar, i0Var.f() + j);
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
