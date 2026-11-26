package sh;

import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32684a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f32685b;

    public /* synthetic */ a1(q1 q1Var, int i10) {
        this.f32684a = i10;
        this.f32685b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f32684a;
        q1 q1Var = this.f32685b;
        switch (i10) {
            case 0:
                ah.e2.f761a.getClass();
                ah.p2 p2Var = ah.e2.f764d;
                nh.u uVar = q1Var.f33159e;
                ng.e eVar = uVar.f29190b;
                p2Var.getClass();
                ah.p2.n(eVar, 3);
                og.i0.a.c(3, uVar, new jh.e(q1Var, 5));
                break;
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                q1Var.C(3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_sub), true);
                break;
            default:
                q1Var.y();
                break;
        }
        return cc.r.f5602a;
    }
}
