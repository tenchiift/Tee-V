package oh;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30704a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ b0 f30705b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f30706c;

    public /* synthetic */ y(Activity activity, b0 b0Var) {
        this.f30706c = activity;
        this.f30705b = b0Var;
    }

    public /* synthetic */ y(b0 b0Var, Activity activity) {
        this.f30705b = b0Var;
        this.f30706c = activity;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f30704a) {
            case 0:
                b0 b0Var = this.f30705b;
                Activity activity = this.f30706c;
                new n1(activity, null, null, new ah.w0(2, b0Var, activity), null, 38);
                break;
            default:
                this.f30705b.q(this.f30706c);
                break;
        }
        return cc.r.f5602a;
    }
}
