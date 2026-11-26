package wh;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final class v implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f36559a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ t0.b f36560b;

    public v(e eVar, t0.b bVar) {
        this.f36559a = eVar;
        this.f36560b = bVar;
    }

    @Override // pc.a
    public final Object invoke() {
        Object obj = vh.g.f35870a;
        e eVar = this.f36559a;
        Activity activity = eVar.f36444a;
        t0.b bVar = this.f36560b;
        ag.g0.d(new vh.f(bVar.f36550b, false, activity, bVar.f36549a, new fh.p(eVar, 1)));
        return cc.r.f5602a;
    }
}
