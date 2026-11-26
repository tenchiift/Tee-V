package rh;

import studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView;

/* JADX INFO: loaded from: classes4.dex */
public final class d implements h3.g.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ChannelInfoQuickSwitchView f32203b;

    public d(ChannelInfoQuickSwitchView channelInfoQuickSwitchView) {
        this.f32203b = channelInfoQuickSwitchView;
    }

    @Override // h3.g.b
    public final void a() {
        ((ChannelInfoQuickSwitchView.c) this.f32203b.f33677d.getValue()).f33686a.setVisibility(8);
    }

    @Override // h3.g.b
    public final void onSuccess() {
        ((ChannelInfoQuickSwitchView.c) this.f32203b.f33677d.getValue()).f33686a.setVisibility(0);
    }
}
