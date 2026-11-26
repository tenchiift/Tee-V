package jg;

import studio.scillarium.ottnavigator.StudioActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25743a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ StudioActivity f25744b;

    public /* synthetic */ o0(int i10, StudioActivity studioActivity) {
        this.f25743a = i10;
        this.f25744b = studioActivity;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f25743a;
        StudioActivity studioActivity = this.f25744b;
        switch (i10) {
            case 0:
                int i11 = StudioActivity.u;
                studioActivity.x();
                break;
            default:
                int i12 = StudioActivity.u;
                studioActivity.q(null);
                break;
        }
        return cc.r.f5602a;
    }
}
