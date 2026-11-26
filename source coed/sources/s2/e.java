package s2;

import android.app.Notification;
import androidx.work.impl.foreground.SystemForegroundService;

/* JADX INFO: loaded from: classes.dex */
public final class e implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32363a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Notification f32364b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ SystemForegroundService f32365c;

    public e(SystemForegroundService systemForegroundService, int i10, Notification notification) {
        this.f32365c = systemForegroundService;
        this.f32363a = i10;
        this.f32364b = notification;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f32365c.f4312e.notify(this.f32363a, this.f32364b);
    }
}
