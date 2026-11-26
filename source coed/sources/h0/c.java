package h0;

import android.app.Application;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Application f23593a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e.a f23594b;

    public c(Application application, e.a aVar) {
        this.f23593a = application;
        this.f23594b = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f23593a.unregisterActivityLifecycleCallbacks(this.f23594b);
    }
}
