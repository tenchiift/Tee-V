package androidx.lifecycle;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;

/* JADX INFO: loaded from: classes.dex */
public class LifecycleService extends Service implements r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final n0 f2907a = new n0(this);

    @Override // androidx.lifecycle.r
    public final k getLifecycle() {
        return this.f2907a.f2974a;
    }

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        this.f2907a.a(k.a.ON_START);
        return null;
    }

    @Override // android.app.Service
    public void onCreate() {
        this.f2907a.a(k.a.ON_CREATE);
        super.onCreate();
    }

    @Override // android.app.Service
    public void onDestroy() {
        k.a aVar = k.a.ON_STOP;
        n0 n0Var = this.f2907a;
        n0Var.a(aVar);
        n0Var.a(k.a.ON_DESTROY);
        super.onDestroy();
    }

    @Override // android.app.Service
    public final void onStart(Intent intent, int i10) {
        this.f2907a.a(k.a.ON_START);
        super.onStart(intent, i10);
    }
}
