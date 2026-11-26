package rh;

import ag.g0;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView;

/* JADX INFO: loaded from: classes4.dex */
public final class e implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ChannelInfoQuickSwitchView f32204a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ng.e f32205b;

    public e(ChannelInfoQuickSwitchView channelInfoQuickSwitchView, ng.e eVar) {
        this.f32204a = channelInfoQuickSwitchView;
        this.f32205b = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        try {
            ChannelInfoQuickSwitchView channelInfoQuickSwitchView = this.f32204a;
            nh.u uVar = channelInfoQuickSwitchView.f33674a;
            if (uVar == null) {
                uVar = null;
            }
            PlayerActivity playerActivity = uVar.f29189a;
            ng.c cVarB = channelInfoQuickSwitchView.b();
            ng.e eVar = this.f32205b;
            if (cVarB == null) {
                cVarB = eVar.f29048f;
            }
            if (cVarB != null) {
                str = cVarB.f29019c;
            } else {
                ng.c cVar = eVar.f29048f;
                str = cVar != null ? cVar.f29019c : null;
            }
            PlayerActivity.B(playerActivity, 0, null, eVar, new Bread(str, eVar.f29043a), 0, 0L, false, 112);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
