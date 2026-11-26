package oh;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30314a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ng.e f30315b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f30316c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ pc.a f30317d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ pc.l f30318e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ pc.l f30319f;

    public /* synthetic */ h0(Activity activity, ng.e eVar, pc.a aVar, pc.l lVar, pc.l lVar2) {
        this.f30316c = activity;
        this.f30315b = eVar;
        this.f30317d = aVar;
        this.f30318e = lVar;
        this.f30319f = lVar2;
    }

    public /* synthetic */ h0(ng.e eVar, Activity activity, pc.a aVar, pc.l lVar, pc.l lVar2) {
        this.f30315b = eVar;
        this.f30316c = activity;
        this.f30317d = aVar;
        this.f30318e = lVar;
        this.f30319f = lVar2;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f30314a) {
            case 0:
                final ng.e eVar = this.f30315b;
                final Activity activity = this.f30316c;
                final pc.a aVar = this.f30317d;
                final pc.l lVar = this.f30318e;
                final pc.l lVar2 = this.f30319f;
                vh.m1.i(activity, new pc.a() { // from class: oh.o0
                    @Override // pc.a
                    public final Object invoke() {
                        c1.a(activity, eVar, aVar, lVar, lVar2);
                        return cc.r.f5602a;
                    }
                }, new ah.q(2, eVar, aVar));
                break;
            default:
                c1.a(this.f30316c, this.f30315b, this.f30317d, this.f30318e, this.f30319f);
                break;
        }
        return cc.r.f5602a;
    }
}
