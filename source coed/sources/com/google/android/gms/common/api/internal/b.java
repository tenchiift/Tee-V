package com.google.android.gms.common.api.internal;

import android.app.Activity;
import android.app.Application;
import android.content.ComponentCallbacks2;
import android.content.res.Configuration;
import android.os.Bundle;
import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicBoolean;
import javax.annotation.concurrent.GuardedBy;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Application.ActivityLifecycleCallbacks, ComponentCallbacks2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final b f10693e = new b();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicBoolean f10694a = new AtomicBoolean();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AtomicBoolean f10695b = new AtomicBoolean();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @GuardedBy("sInstance")
    public final ArrayList<a> f10696c = new ArrayList<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @GuardedBy("sInstance")
    public boolean f10697d = false;

    public interface a {
        void a(boolean z10);
    }

    public final void a(v vVar) {
        synchronized (f10693e) {
            this.f10696c.add(vVar);
        }
    }

    public final void b(boolean z10) {
        synchronized (f10693e) {
            try {
                ArrayList<a> arrayList = this.f10696c;
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    a aVar = arrayList.get(i10);
                    i10++;
                    aVar.a(z10);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public final void onActivityCreated(Activity activity, Bundle bundle) {
        boolean zCompareAndSet = this.f10694a.compareAndSet(true, false);
        this.f10695b.set(true);
        if (zCompareAndSet) {
            b(false);
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public final void onActivityDestroyed(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public final void onActivityPaused(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public final void onActivityResumed(Activity activity) {
        boolean zCompareAndSet = this.f10694a.compareAndSet(true, false);
        this.f10695b.set(true);
        if (zCompareAndSet) {
            b(false);
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public final void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public final void onActivityStarted(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public final void onActivityStopped(Activity activity) {
    }

    @Override // android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
    }

    @Override // android.content.ComponentCallbacks
    public final void onLowMemory() {
    }

    @Override // android.content.ComponentCallbacks2
    public final void onTrimMemory(int i10) {
        if (i10 == 20 && this.f10694a.compareAndSet(false, true)) {
            this.f10695b.set(true);
            b(true);
        }
    }
}
