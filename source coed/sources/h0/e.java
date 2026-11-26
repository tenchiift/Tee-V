package h0;

import android.app.Activity;
import android.app.Application;
import android.content.res.Configuration;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.util.Log;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Class<?> f23598a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Field f23599b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Field f23600c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Method f23601d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Method f23602e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Method f23603f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Handler f23604g = new Handler(Looper.getMainLooper());

    public static final class a implements Application.ActivityLifecycleCallbacks {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Object f23605a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Activity f23606b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f23607c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f23608d = false;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f23609e = false;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f23610f = false;

        public a(Activity activity) {
            this.f23606b = activity;
            this.f23607c = activity.hashCode();
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public final void onActivityCreated(Activity activity, Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public final void onActivityDestroyed(Activity activity) {
            if (this.f23606b == activity) {
                this.f23606b = null;
                this.f23609e = true;
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public final void onActivityPaused(Activity activity) {
            if (!this.f23609e || this.f23610f || this.f23608d) {
                return;
            }
            Object obj = this.f23605a;
            try {
                Object obj2 = e.f23600c.get(activity);
                if (obj2 == obj && activity.hashCode() == this.f23607c) {
                    e.f23604g.postAtFrontOfQueue(new d(0, e.f23599b.get(activity), obj2));
                    this.f23610f = true;
                    this.f23605a = null;
                }
            } catch (Throwable th2) {
                Log.e("ActivityRecreator", "Exception while fetching field values", th2);
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public final void onActivityResumed(Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public final void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public final void onActivityStarted(Activity activity) {
            if (this.f23606b == activity) {
                this.f23608d = true;
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public final void onActivityStopped(Activity activity) {
        }
    }

    static {
        Class<?> cls;
        Field declaredField;
        Field declaredField2;
        Method declaredMethod;
        Method declaredMethod2;
        Method method = null;
        try {
            cls = Class.forName("android.app.ActivityThread");
        } catch (Throwable unused) {
            cls = null;
        }
        f23598a = cls;
        try {
            declaredField = Activity.class.getDeclaredField("mMainThread");
            declaredField.setAccessible(true);
        } catch (Throwable unused2) {
            declaredField = null;
        }
        f23599b = declaredField;
        try {
            declaredField2 = Activity.class.getDeclaredField("mToken");
            declaredField2.setAccessible(true);
        } catch (Throwable unused3) {
            declaredField2 = null;
        }
        f23600c = declaredField2;
        Class<?> cls2 = f23598a;
        Class<?> cls3 = Boolean.TYPE;
        if (cls2 == null) {
            declaredMethod = null;
        } else {
            try {
                declaredMethod = cls2.getDeclaredMethod("performStopActivity", IBinder.class, cls3, String.class);
                declaredMethod.setAccessible(true);
            } catch (Throwable unused4) {
                declaredMethod = null;
            }
        }
        f23601d = declaredMethod;
        Class<?> cls4 = f23598a;
        if (cls4 == null) {
            declaredMethod2 = null;
        } else {
            try {
                declaredMethod2 = cls4.getDeclaredMethod("performStopActivity", IBinder.class, cls3);
                declaredMethod2.setAccessible(true);
            } catch (Throwable unused5) {
                declaredMethod2 = null;
            }
        }
        f23602e = declaredMethod2;
        Class<?> cls5 = f23598a;
        int i10 = Build.VERSION.SDK_INT;
        if ((i10 == 26 || i10 == 27) && cls5 != null) {
            try {
                Method declaredMethod3 = cls5.getDeclaredMethod("requestRelaunchActivity", IBinder.class, List.class, List.class, Integer.TYPE, cls3, Configuration.class, Configuration.class, cls3, cls3);
                declaredMethod3.setAccessible(true);
                method = declaredMethod3;
            } catch (Throwable unused6) {
            }
        }
        f23603f = method;
    }
}
