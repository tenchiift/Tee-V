package oh;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30411a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f30412b;

    public /* synthetic */ l(Activity activity, int i10) {
        this.f30411a = i10;
        this.f30412b = activity;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30411a;
        Activity activity = this.f30412b;
        switch (i10) {
            case 0:
                cc.n nVar = ah.x3.f1092a;
                ah.x3.f(activity, new ch.f(activity, 7));
                break;
            default:
                vh.m1.t(activity, null);
                break;
        }
        return cc.r.f5602a;
    }
}
