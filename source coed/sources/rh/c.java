package rh;

import ag.g0;
import android.os.Handler;
import java.util.List;
import studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ChannelInfoQuickSwitchView f32201a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ boolean f32202b;

    public /* synthetic */ c(ChannelInfoQuickSwitchView channelInfoQuickSwitchView, boolean z10) {
        this.f32201a = channelInfoQuickSwitchView;
        this.f32202b = z10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        int i10 = ChannelInfoQuickSwitchView.f33673f;
        ChannelInfoQuickSwitchView channelInfoQuickSwitchView = this.f32201a;
        cc.o<ng.e, Integer, List<ng.e>> oVarC = channelInfoQuickSwitchView.c(this.f32202b);
        if (oVarC == null) {
            return cc.r.f5602a;
        }
        ng.e eVar = (ng.e) oVarC.f5598a;
        cc.n nVar = g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        e eVar2 = new e(channelInfoQuickSwitchView, eVar);
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(eVar2);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(eVar2, jLongValue);
        }
        return cc.r.f5602a;
    }
}
