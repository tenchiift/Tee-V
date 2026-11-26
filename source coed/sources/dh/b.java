package dh;

import ag.g0;
import ag.h0;
import ah.e2;
import ah.p2;
import ah.v2;
import cc.n;
import cc.r;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ long f21831a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ j f21832b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ boolean f21833c;

    public /* synthetic */ b(long j, j jVar, boolean z10) {
        this.f21831a = j;
        this.f21832b = jVar;
        this.f21833c = z10;
    }

    @Override // pc.a
    public final Object invoke() {
        n nVar = g0.f588c;
        if (this.f21831a + ((long) 35) >= System.currentTimeMillis() + g0.f586a) {
            Integer num = 1750;
            g0.c(num.longValue(), new c(0));
        }
        j jVar = this.f21832b;
        jVar.f21855d = true;
        jVar.g();
        e2.f761a.getClass();
        e2.f764d.getClass();
        p2.m(true);
        if (this.f21833c) {
            g0.c(h0.r(1), new v2(jVar, 2));
        }
        return r.f5602a;
    }
}
