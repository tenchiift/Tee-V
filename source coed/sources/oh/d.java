package oh;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30206a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30207b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30208c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ cc.a f30209d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f30210e;

    public /* synthetic */ d(Object obj, Object obj2, cc.a aVar, Object obj3, int i10) {
        this.f30206a = i10;
        this.f30207b = obj;
        this.f30208c = obj2;
        this.f30209d = aVar;
        this.f30210e = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f30206a) {
            case 0:
                Activity activity = (Activity) this.f30207b;
                ng.c cVar = (ng.c) this.f30208c;
                lh.f fVar = (lh.f) this.f30209d;
                hh.f0.a(activity, null, cVar.f29018b, fVar, new m(activity, fVar, (cc.n) this.f30210e, 0));
                break;
            default:
                ((zf.h.a) this.f30207b).a((zf.a) this.f30208c, (pc.p) this.f30209d, (pc.l) this.f30210e);
                break;
        }
        return cc.r.f5602a;
    }
}
