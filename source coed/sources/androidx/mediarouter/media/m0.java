package androidx.mediarouter.media;

import android.media.MediaRouter;

/* JADX INFO: loaded from: classes.dex */
public final class m0 extends i0 {
    @Override // android.media.MediaRouter.Callback
    public final void onRoutePresentationDisplayChanged(MediaRouter mediaRouter, MediaRouter.RouteInfo routeInfo) {
        ((l0) this.f3424a).a(routeInfo);
    }
}
