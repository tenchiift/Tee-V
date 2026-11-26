package androidx.media;

import android.os.Bundle;
import android.os.IBinder;
import android.util.Log;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MediaBrowserServiceCompat.h f3065a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f3066b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ IBinder f3067c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ MediaBrowserServiceCompat.f f3068d;

    public d(MediaBrowserServiceCompat.f fVar, MediaBrowserServiceCompat.h hVar, String str, IBinder iBinder) {
        this.f3068d = fVar;
        this.f3065a = hVar;
        this.f3066b = str;
        this.f3067c = iBinder;
    }

    @Override // java.lang.Runnable
    public final void run() {
        MediaBrowserServiceCompat.b bVar = MediaBrowserServiceCompat.this.f3031d.get(this.f3065a.f3051a.getBinder());
        String str = this.f3066b;
        if (bVar == null) {
            Log.w("MBServiceCompat", "removeSubscription for callback that isn't registered id=" + str);
            return;
        }
        HashMap<String, List<s0.c<IBinder, Bundle>>> map = bVar.f3046e;
        IBinder iBinder = this.f3067c;
        boolean z10 = false;
        if (iBinder != null) {
            List<s0.c<IBinder, Bundle>> list = map.get(str);
            if (list != null) {
                Iterator<s0.c<IBinder, Bundle>> it = list.iterator();
                while (it.hasNext()) {
                    if (iBinder == it.next().f32332a) {
                        it.remove();
                        z10 = true;
                    }
                }
                if (list.size() == 0) {
                    map.remove(str);
                }
            }
        } else if (map.remove(str) != null) {
            z10 = true;
        }
        if (z10) {
            return;
        }
        Log.w("MBServiceCompat", "removeSubscription called for " + str + " which is not subscribed");
    }
}
