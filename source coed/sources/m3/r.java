package m3;

import android.content.ComponentCallbacks2;
import android.content.Context;
import android.content.res.Configuration;
import android.net.ConnectivityManager;
import coil.memory.MemoryCache;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class r implements ComponentCallbacks2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakReference<y2.f> f28055a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Context f28056b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public g3.d f28057c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f28058d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f28059e = true;

    public r(y2.f fVar) {
        this.f28055a = new WeakReference<>(fVar);
    }

    public final synchronized void a() {
        g3.d aVar;
        try {
            y2.f fVar = this.f28055a.get();
            if (fVar == null) {
                b();
            } else if (this.f28057c == null) {
                if (fVar.f37018f.f28048b) {
                    Context context = fVar.f37013a;
                    ConnectivityManager connectivityManager = (ConnectivityManager) j0.a.e(context, ConnectivityManager.class);
                    if (connectivityManager == null || j0.a.a(context, "android.permission.ACCESS_NETWORK_STATE") != 0) {
                        aVar = new ah.a();
                    } else {
                        try {
                            aVar = new g3.f(connectivityManager, this);
                        } catch (Exception unused) {
                            aVar = new ah.a();
                        }
                    }
                } else {
                    aVar = new ah.a();
                }
                this.f28057c = aVar;
                this.f28059e = aVar.a();
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final synchronized void b() {
        try {
            if (this.f28058d) {
                return;
            }
            this.f28058d = true;
            Context context = this.f28056b;
            if (context != null) {
                context.unregisterComponentCallbacks(this);
            }
            g3.d dVar = this.f28057c;
            if (dVar != null) {
                dVar.shutdown();
            }
            this.f28055a.clear();
        } catch (Throwable th2) {
            throw th2;
        }
    }

    @Override // android.content.ComponentCallbacks
    public final synchronized void onConfigurationChanged(Configuration configuration) {
        if (this.f28055a.get() == null) {
            b();
        }
    }

    @Override // android.content.ComponentCallbacks
    public final synchronized void onLowMemory() {
        onTrimMemory(80);
    }

    @Override // android.content.ComponentCallbacks2
    public final synchronized void onTrimMemory(int i10) {
        y2.f fVar = this.f28055a.get();
        if (fVar != null) {
            MemoryCache memoryCache = (MemoryCache) fVar.f37015c.getValue();
            if (memoryCache != null) {
                memoryCache.a(i10);
            }
        } else {
            b();
        }
    }
}
