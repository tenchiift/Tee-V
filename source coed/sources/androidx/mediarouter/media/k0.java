package androidx.mediarouter.media;

import android.media.MediaRouter;

/* JADX INFO: loaded from: classes.dex */
public final class k0 extends MediaRouter.VolumeCallback {

    /* JADX INFO: Incorrect field signature: TT; */
    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j0 f3425a;

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    public k0(j0 j0Var) {
        this.f3425a = j0Var;
    }

    @Override // android.media.MediaRouter.VolumeCallback
    public final void onVolumeSetRequest(MediaRouter.RouteInfo routeInfo, int i10) {
        this.f3425a.c(routeInfo, i10);
    }

    @Override // android.media.MediaRouter.VolumeCallback
    public final void onVolumeUpdateRequest(MediaRouter.RouteInfo routeInfo, int i10) {
        this.f3425a.b(routeInfo, i10);
    }
}
