package rh;

import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ pc.a f32234a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f32235b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ShowDescriptionView f32236c;

    public /* synthetic */ p(pc.a aVar, int i10, ShowDescriptionView showDescriptionView) {
        this.f32234a = aVar;
        this.f32235b = i10;
        this.f32236c = showDescriptionView;
    }

    @Override // pc.a
    public final Object invoke() {
        pc.a aVar = this.f32234a;
        if (aVar != null) {
            if (this.f32235b == this.f32236c.f33814h.get()) {
                aVar.invoke();
            }
        } else {
            int i10 = ShowDescriptionView.U;
        }
        return cc.r.f5602a;
    }
}
