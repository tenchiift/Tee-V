package androidx.media;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MediaBrowserServiceCompat.h f3058a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ MediaBrowserServiceCompat.f f3059b;

    public b(MediaBrowserServiceCompat.f fVar, MediaBrowserServiceCompat.h hVar) {
        this.f3059b = fVar;
        this.f3058a = hVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        MediaBrowserServiceCompat.b bVarRemove = MediaBrowserServiceCompat.this.f3031d.remove(this.f3058a.f3051a.getBinder());
        if (bVarRemove != null) {
            ((MediaBrowserServiceCompat.h) bVarRemove.f3045d).f3051a.getBinder().unlinkToDeath(bVarRemove, 0);
        }
    }
}
