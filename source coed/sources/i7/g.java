package i7;

import com.google.android.gms.cast.CastRemoteDisplayLocalService;

/* JADX INFO: loaded from: classes.dex */
public final class g extends androidx.mediarouter.media.w.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ CastRemoteDisplayLocalService f24446a;

    public g(CastRemoteDisplayLocalService castRemoteDisplayLocalService) {
        this.f24446a = castRemoteDisplayLocalService;
    }

    @Override // androidx.mediarouter.media.w.a
    public final void i() {
        o7.b bVar = CastRemoteDisplayLocalService.f10379d;
        CastRemoteDisplayLocalService castRemoteDisplayLocalService = this.f24446a;
        castRemoteDisplayLocalService.a("onRouteUnselected");
        castRemoteDisplayLocalService.a("onRouteUnselected, no device was selected");
    }
}
