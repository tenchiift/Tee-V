package oh;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30395a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ng.e f30396b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f30397c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ pc.a f30398d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ pc.l f30399e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ pc.l f30400f;

    public /* synthetic */ k0(Activity activity, ng.e eVar, pc.a aVar, pc.l lVar, pc.l lVar2) {
        this.f30397c = activity;
        this.f30396b = eVar;
        this.f30398d = aVar;
        this.f30399e = lVar;
        this.f30400f = lVar2;
    }

    public /* synthetic */ k0(ng.e eVar, Activity activity, pc.a aVar, pc.l lVar, pc.l lVar2) {
        this.f30396b = eVar;
        this.f30397c = activity;
        this.f30398d = aVar;
        this.f30399e = lVar;
        this.f30400f = lVar2;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f30395a) {
            case 0:
                c1.d(this.f30397c, this.f30396b, this.f30398d, this.f30399e, this.f30400f);
                break;
            default:
                c1.a(this.f30397c, this.f30396b, this.f30398d, this.f30399e, this.f30400f);
                break;
        }
        return cc.r.f5602a;
    }
}
