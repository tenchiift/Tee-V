package com.google.android.gms.common.api.internal;

import android.app.Activity;
import android.content.ContextWrapper;
import android.content.Intent;
import android.os.Bundle;
import androidx.annotation.Keep;
import androidx.fragment.app.FragmentActivity;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class LifecycleCallback {
    protected final g mLifecycleFragment;

    public LifecycleCallback(g gVar) {
        this.mLifecycleFragment = gVar;
    }

    @Keep
    private static g getChimeraLifecycleFragmentImpl(f fVar) {
        throw new IllegalStateException("Method not available in SDK.");
    }

    public static g getFragment(Activity activity) {
        return getFragment(new f(activity));
    }

    public static g getFragment(ContextWrapper contextWrapper) {
        throw new UnsupportedOperationException();
    }

    public static g getFragment(f fVar) {
        f1 f1Var;
        g1 g1Var;
        Activity activity = fVar.f10729a;
        if (!(activity instanceof FragmentActivity)) {
            if (activity == null) {
                throw new IllegalArgumentException("Can't get fragment for unexpected activity.");
            }
            WeakHashMap<Activity, WeakReference<f1>> weakHashMap = f1.f10732d;
            WeakReference<f1> weakReference = weakHashMap.get(activity);
            if (weakReference != null && (f1Var = weakReference.get()) != null) {
                return f1Var;
            }
            try {
                f1 f1Var2 = (f1) activity.getFragmentManager().findFragmentByTag("LifecycleFragmentImpl");
                if (f1Var2 == null || f1Var2.isRemoving()) {
                    f1Var2 = new f1();
                    activity.getFragmentManager().beginTransaction().add(f1Var2, "LifecycleFragmentImpl").commitAllowingStateLoss();
                }
                weakHashMap.put(activity, new WeakReference<>(f1Var2));
                return f1Var2;
            } catch (ClassCastException e10) {
                throw new IllegalStateException("Fragment with tag LifecycleFragmentImpl is not a LifecycleFragmentImpl", e10);
            }
        }
        FragmentActivity fragmentActivity = (FragmentActivity) activity;
        WeakHashMap<FragmentActivity, WeakReference<g1>> weakHashMap2 = g1.Y;
        WeakReference<g1> weakReference2 = weakHashMap2.get(fragmentActivity);
        if (weakReference2 != null && (g1Var = weakReference2.get()) != null) {
            return g1Var;
        }
        try {
            g1 g1Var2 = (g1) fragmentActivity.g().E("SupportLifecycleFragmentImpl");
            if (g1Var2 == null || g1Var2.f2814l) {
                g1Var2 = new g1();
                j1.p pVarG = fragmentActivity.g();
                pVarG.getClass();
                androidx.fragment.app.a aVar = new androidx.fragment.app.a(pVarG);
                aVar.c(0, g1Var2, "SupportLifecycleFragmentImpl", 1);
                aVar.f(true);
            }
            weakHashMap2.put(fragmentActivity, new WeakReference<>(g1Var2));
            return g1Var2;
        } catch (ClassCastException e11) {
            throw new IllegalStateException("Fragment with tag SupportLifecycleFragmentImpl is not a SupportLifecycleFragmentImpl", e11);
        }
    }

    public void dump(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
    }

    public Activity getActivity() {
        Activity activityD = this.mLifecycleFragment.d();
        t7.g.f(activityD);
        return activityD;
    }

    public void onActivityResult(int i10, int i11, Intent intent) {
    }

    public void onCreate(Bundle bundle) {
    }

    public void onDestroy() {
    }

    public void onResume() {
    }

    public void onSaveInstanceState(Bundle bundle) {
    }

    public void onStart() {
    }

    public void onStop() {
    }
}
