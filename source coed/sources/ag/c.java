package ag;

import android.app.Activity;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile int f568a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public WeakReference<Activity> f569b;

    public final Activity a() {
        Activity activity;
        WeakReference<Activity> weakReference = this.f569b;
        if (weakReference == null || (activity = weakReference.get()) == null || activity.isFinishing()) {
            return null;
        }
        return activity;
    }
}
