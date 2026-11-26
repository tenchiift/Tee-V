package androidx.lifecycle;

import android.app.Activity;
import android.os.Build;
import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends f {
    final /* synthetic */ a0 this$0;

    public static final class a extends f {
        final /* synthetic */ a0 this$0;

        public a(a0 a0Var) {
            this.this$0 = a0Var;
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPostResumed(Activity activity) {
            this.this$0.a();
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPostStarted(Activity activity) {
            a0 a0Var = this.this$0;
            int i10 = a0Var.f2909a + 1;
            a0Var.f2909a = i10;
            if (i10 == 1 && a0Var.f2912d) {
                a0Var.f2914f.f(k.a.ON_START);
                a0Var.f2912d = false;
            }
        }
    }

    public b0(a0 a0Var) {
        this.this$0 = a0Var;
    }

    @Override // androidx.lifecycle.f, android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
        if (Build.VERSION.SDK_INT < 29) {
            int i10 = d0.f2928b;
            ((d0) activity.getFragmentManager().findFragmentByTag("androidx.lifecycle.LifecycleDispatcher.report_fragment_tag")).f2929a = this.this$0.f2916h;
        }
    }

    @Override // androidx.lifecycle.f, android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPaused(Activity activity) {
        a0 a0Var = this.this$0;
        int i10 = a0Var.f2910b - 1;
        a0Var.f2910b = i10;
        if (i10 == 0) {
            a0Var.f2913e.postDelayed(a0Var.f2915g, 700L);
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPreCreated(Activity activity, Bundle bundle) {
        a0.a.a(activity, new a(this.this$0));
    }

    @Override // androidx.lifecycle.f, android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStopped(Activity activity) {
        a0 a0Var = this.this$0;
        int i10 = a0Var.f2909a - 1;
        a0Var.f2909a = i10;
        if (i10 == 0 && a0Var.f2911c) {
            a0Var.f2914f.f(k.a.ON_STOP);
            a0Var.f2912d = true;
        }
    }
}
