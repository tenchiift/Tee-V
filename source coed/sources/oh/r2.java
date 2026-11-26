package oh;

import android.view.View;
import studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r2 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30588a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30589b;

    public /* synthetic */ r2(Object obj, int i10) {
        this.f30588a = i10;
        this.f30589b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) throws Throwable {
        switch (this.f30588a) {
            case 0:
                ((ah.u2) this.f30589b).invoke(view);
                break;
            case 1:
                ((sh.o) this.f30589b).d();
                break;
            case 2:
                ChannelInfoQuickSwitchView channelInfoQuickSwitchView = ((sh.i0) this.f30589b).f32898a.f29189a.u;
                if (channelInfoQuickSwitchView == null) {
                    channelInfoQuickSwitchView = null;
                }
                channelInfoQuickSwitchView.getClass();
                ag.g0.d(new rh.c(channelInfoQuickSwitchView, false));
                break;
            case 3:
                sh.n2 n2Var = (sh.n2) this.f30589b;
                if (n2Var.f33049h != n2Var.f33046e.indexOf(n2Var.f33047f)) {
                    n2Var.f33048g.invoke(Integer.valueOf(n2Var.f33049h));
                }
                n2Var.d();
                break;
            case 4:
                ((sh.r2) this.f30589b).f33221g.dismiss();
                break;
            default:
                sh.p3.g((sh.p3) this.f30589b, false, 3);
                break;
        }
    }
}
