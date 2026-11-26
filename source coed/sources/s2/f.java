package s2;

import androidx.work.impl.foreground.SystemForegroundService;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32366a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ SystemForegroundService f32367b;

    public f(SystemForegroundService systemForegroundService, int i10) {
        this.f32367b = systemForegroundService;
        this.f32366a = i10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f32367b.f4312e.cancel(this.f32366a);
    }
}
