package sh;

import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32783a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q1 f32784b;

    public /* synthetic */ f1(q1 q1Var, int i10) {
        this.f32783a = i10;
        this.f32784b = q1Var;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f32783a;
        q1 q1Var = this.f32784b;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                q1Var.C(2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_video), true);
                return cc.r.f5602a;
            case 1:
                q1Var.y();
                return cc.r.f5602a;
            default:
                return q1.o(q1Var);
        }
    }
}
