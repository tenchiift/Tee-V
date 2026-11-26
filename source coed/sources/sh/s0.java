package sh;

import android.widget.FrameLayout;
import studio.scillarium.ottnavigator.PlayerActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33273a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f33274b;

    public /* synthetic */ s0(q1 q1Var, int i10) {
        this.f33273a = i10;
        this.f33274b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f33273a;
        q1 q1Var = this.f33274b;
        switch (i10) {
            case 0:
                nh.u uVar = q1Var.f33159e;
                PlayerActivity playerActivity = uVar.f29189a;
                boolean zG = uVar.g();
                ng.e eVar = uVar.f29190b;
                ng.h hVar = uVar.f29192d;
                cc.n nVar = ag.g0.f588c;
                ah.e2.f(ah.e2.f761a, new nh.r(hVar, eVar, zG, playerActivity));
                uVar.f29189a.finish();
                break;
            case 1:
                q1Var.y();
                break;
            default:
                PlayerActivity playerActivity2 = q1Var.f33159e.f29189a;
                FrameLayout frameLayout = playerActivity2.f33409x;
                if (frameLayout == null) {
                    frameLayout = null;
                }
                lh.q.d(playerActivity2, frameLayout, new t0(q1Var, 2));
                break;
        }
        return cc.r.f5602a;
    }
}
