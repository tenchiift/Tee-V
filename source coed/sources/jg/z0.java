package jg;

import android.app.Activity;
import android.view.KeyEvent;
import kg.f3;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.views.StudioVideoView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class z0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25824a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f25825b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25826c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ KeyEvent.Callback f25827d;

    public /* synthetic */ z0(int i10, sh.q1 q1Var, Activity activity) {
        this.f25825b = i10;
        this.f25826c = q1Var;
        this.f25827d = activity;
    }

    public /* synthetic */ z0(StudioActivity studioActivity, int i10, StudioVideoView studioVideoView) {
        this.f25826c = studioActivity;
        this.f25825b = i10;
        this.f25827d = studioVideoView;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f25824a;
        KeyEvent.Callback callback = this.f25827d;
        Object obj = this.f25826c;
        int i11 = this.f25825b;
        switch (i10) {
            case 0:
                int i12 = StudioActivity.u;
                ((StudioActivity) obj).z(i11, (StudioVideoView) callback);
                break;
            default:
                f3.M.e(Integer.valueOf(i11));
                ((sh.q1) obj).p((Activity) callback);
                break;
        }
        return cc.r.f5602a;
    }
}
