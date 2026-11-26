package rg;

import ag.g0;
import cc.n;
import nh.u;

/* JADX INFO: loaded from: classes4.dex */
public final class h implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ g f32194a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f32195b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ String f32196c;

    public h(g gVar, String str, String str2) {
        this.f32194a = gVar;
        this.f32195b = str;
        this.f32196c = str2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        g gVar = this.f32194a;
        try {
            n nVar = g0.f588c;
            gVar.c();
            gVar.b();
            u uVar = gVar.f29996a;
            gVar.f32188s = b.d(uVar.f29189a, this.f32195b, this.f32196c, uVar.f29190b, gVar, 112);
            a aVar = gVar.f32187r;
            if (aVar != null) {
                aVar.x();
            }
            a aVar2 = gVar.f32187r;
            if (aVar2 != null) {
                aVar2.B(true);
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
