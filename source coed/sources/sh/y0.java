package sh;

import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33361a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f33362b;

    public /* synthetic */ y0(q1 q1Var, int i10) {
        this.f33361a = i10;
        this.f33362b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f33361a;
        q1 q1Var = this.f33362b;
        switch (i10) {
            case 0:
                ah.e2.f761a.getClass();
                ah.p2 p2Var = ah.e2.f764d;
                nh.u uVar = q1Var.f33159e;
                ng.e eVar = uVar.f29190b;
                p2Var.getClass();
                ah.p2.n(eVar, 6);
                og.i0.a.c(6, uVar, new ch.g(q1Var, 7));
                break;
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                q1Var.C(1, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_audio), true);
                break;
            default:
                q1Var.y();
                break;
        }
        return cc.r.f5602a;
    }
}
