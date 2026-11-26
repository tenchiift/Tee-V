package androidx.lifecycle;

import ah.p5;
import android.app.Activity;
import android.app.Application;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public final class a0 implements r {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final a0 f2908i = new a0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2909a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f2910b;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Handler f2913e;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f2911c = true;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2912d = true;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final t f2914f = new t(this);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final p5 f2915g = new p5(this, 1);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final b f2916h = new b();

    public static final class a {
        public static final void a(Activity activity, Application.ActivityLifecycleCallbacks activityLifecycleCallbacks) {
            activity.registerActivityLifecycleCallbacks(activityLifecycleCallbacks);
        }
    }

    public static final class b {
        public b() {
        }
    }

    public final void a() {
        int i10 = this.f2910b + 1;
        this.f2910b = i10;
        if (i10 == 1) {
            if (!this.f2911c) {
                this.f2913e.removeCallbacks(this.f2915g);
            } else {
                this.f2914f.f(k.a.ON_RESUME);
                this.f2911c = false;
            }
        }
    }

    @Override // androidx.lifecycle.r
    public final k getLifecycle() {
        return this.f2914f;
    }
}
