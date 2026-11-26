package androidx.media;

import android.os.IBinder;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MediaBrowserServiceCompat.h f3078a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ MediaBrowserServiceCompat.f f3079b;

    public g(MediaBrowserServiceCompat.f fVar, MediaBrowserServiceCompat.h hVar) {
        this.f3079b = fVar;
        this.f3078a = hVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        IBinder binder = this.f3078a.f3051a.getBinder();
        MediaBrowserServiceCompat.b bVarRemove = MediaBrowserServiceCompat.this.f3031d.remove(binder);
        if (bVarRemove != null) {
            binder.unlinkToDeath(bVarRemove, 0);
        }
    }
}
