package rh;

import studio.scillarium.ottnavigator.ui.views.ChannelIconView;

/* JADX INFO: loaded from: classes4.dex */
public final class b implements h3.g.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ChannelIconView f32199b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ng.c f32200c;

    public b(ChannelIconView channelIconView, ng.c cVar) {
        this.f32199b = channelIconView;
        this.f32200c = cVar;
    }

    @Override // h3.g.b
    public final void a() {
        int i10 = ChannelIconView.f33666e;
        this.f32199b.f(this.f32200c);
    }

    @Override // h3.g.b
    public final void onSuccess() {
    }
}
