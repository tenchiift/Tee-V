package com.applovin.impl;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r9 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8072a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8073b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8074c;

    public /* synthetic */ r9(int i10, Object obj, Object obj2) {
        this.f8072a = i10;
        this.f8073b = obj;
        this.f8074c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8072a) {
            case 0:
                ((h4) this.f8073b).a((String) this.f8074c);
                break;
            default:
                g6.w wVar = (g6.w) this.f8073b;
                l5.u uVar = (l5.u) this.f8074c;
                wVar.f23299x = wVar.f23293q == null ? uVar : new l5.u.b(-9223372036854775807L);
                wVar.f23300y = uVar.d();
                boolean z10 = wVar.E == -1 && uVar.d() == -9223372036854775807L;
                wVar.f23301z = z10;
                wVar.A = z10 ? 7 : 1;
                wVar.f23284g.w(wVar.f23300y, uVar.c(), wVar.f23301z);
                if (!wVar.u) {
                    wVar.y();
                }
                break;
        }
    }
}
