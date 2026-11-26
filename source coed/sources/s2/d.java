package s2;

import android.app.Notification;
import android.os.Build;
import androidx.work.impl.foreground.SystemForegroundService;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32359a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Notification f32360b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f32361c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ SystemForegroundService f32362d;

    public d(SystemForegroundService systemForegroundService, int i10, Notification notification, int i11) {
        this.f32362d = systemForegroundService;
        this.f32359a = i10;
        this.f32360b = notification;
        this.f32361c = i11;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = Build.VERSION.SDK_INT;
        Notification notification = this.f32360b;
        int i11 = this.f32359a;
        SystemForegroundService systemForegroundService = this.f32362d;
        if (i10 >= 29) {
            systemForegroundService.startForeground(i11, notification, this.f32361c);
        } else {
            systemForegroundService.startForeground(i11, notification);
        }
    }
}
