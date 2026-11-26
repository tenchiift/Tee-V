package androidx.media;

import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Log;
import androidx.media.MediaBrowserServiceCompat.b;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MediaBrowserServiceCompat.h f3073a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f3074b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ String f3075c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f3076d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ MediaBrowserServiceCompat.f f3077e;

    public f(int i10, int i11, Bundle bundle, MediaBrowserServiceCompat.f fVar, MediaBrowserServiceCompat.h hVar, String str) {
        this.f3077e = fVar;
        this.f3073a = hVar;
        this.f3074b = i10;
        this.f3075c = str;
        this.f3076d = i11;
    }

    @Override // java.lang.Runnable
    public final void run() {
        MediaBrowserServiceCompat.b bVar;
        MediaBrowserServiceCompat.h hVar = this.f3073a;
        IBinder binder = hVar.f3051a.getBinder();
        MediaBrowserServiceCompat.f fVar = this.f3077e;
        MediaBrowserServiceCompat.this.f3031d.remove(binder);
        MediaBrowserServiceCompat mediaBrowserServiceCompat = MediaBrowserServiceCompat.this;
        Iterator<MediaBrowserServiceCompat.b> it = mediaBrowserServiceCompat.f3030c.iterator();
        while (true) {
            bVar = null;
            if (!it.hasNext()) {
                break;
            }
            MediaBrowserServiceCompat.b next = it.next();
            if (next.f3044c == this.f3074b) {
                bVar = (TextUtils.isEmpty(this.f3075c) || this.f3076d <= 0) ? mediaBrowserServiceCompat.new b(next.f3042a, next.f3043b, next.f3044c, hVar) : null;
                it.remove();
                break;
            }
        }
        if (bVar == null) {
            bVar = mediaBrowserServiceCompat.new b(this.f3075c, this.f3076d, this.f3074b, hVar);
        }
        mediaBrowserServiceCompat.f3031d.put(binder, bVar);
        try {
            binder.linkToDeath(bVar, 0);
        } catch (RemoteException unused) {
            Log.w("MBServiceCompat", "IBinder is already dead.");
        }
    }
}
