package rh;

import ag.g0;
import android.view.View;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.ui.views.StudioVideoView;

/* JADX INFO: loaded from: classes4.dex */
public final class w implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f32260a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ StudioVideoView f32261b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ boolean f32262c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ pc.a f32263d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ fg.c f32264e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ ng.e f32265f;

    public w(WeakReference weakReference, StudioVideoView studioVideoView, boolean z10, pc.a aVar, fg.c cVar, ng.e eVar) {
        this.f32260a = weakReference;
        this.f32261b = studioVideoView;
        this.f32262c = z10;
        this.f32263d = aVar;
        this.f32264e = cVar;
        this.f32265f = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        StudioVideoView studioVideoView = this.f32261b;
        try {
            View view = (View) this.f32260a.get();
            if (view != null && view.isAttachedToWindow()) {
                studioVideoView.getPlayer().a();
                studioVideoView.getPlayer().f34463c = studioVideoView.f33846a;
                studioVideoView.getPlayer().f34464d = studioVideoView.f33847b;
                if (this.f32262c) {
                    studioVideoView.getPlayer().j();
                }
                tg.h player = studioVideoView.getPlayer();
                player.f34466f = new x(this.f32264e, this.f32265f);
                player.h(false);
                pc.a aVar = this.f32263d;
                if (aVar != null) {
                    aVar.invoke();
                }
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
