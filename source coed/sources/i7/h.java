package i7;

import android.util.Log;
import com.google.android.gms.cast.CastRemoteDisplayLocalService;

/* JADX INFO: loaded from: classes.dex */
public final class h implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ CastRemoteDisplayLocalService f24447a;

    public h(CastRemoteDisplayLocalService castRemoteDisplayLocalService) {
        this.f24447a = castRemoteDisplayLocalService;
    }

    @Override // java.lang.Runnable
    public final void run() {
        CastRemoteDisplayLocalService castRemoteDisplayLocalService = this.f24447a;
        boolean z10 = castRemoteDisplayLocalService.f10381a;
        StringBuilder sb2 = new StringBuilder(59);
        sb2.append("onCreate after delay. The local service been started: ");
        sb2.append(z10);
        castRemoteDisplayLocalService.a(sb2.toString());
        if (castRemoteDisplayLocalService.f10381a) {
            return;
        }
        o7.b bVar = CastRemoteDisplayLocalService.f10379d;
        Log.e(bVar.f29671a, bVar.d("[Instance: %s] %s", castRemoteDisplayLocalService, "The local service has not been been started, stopping it"));
        castRemoteDisplayLocalService.stopSelf();
    }
}
