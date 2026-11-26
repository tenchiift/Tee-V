package com.google.android.gms.common.api.internal;

import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public final class e1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ LifecycleCallback f10726a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f10727b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ f1 f10728c;

    public e1(f1 f1Var, LifecycleCallback lifecycleCallback, String str) {
        this.f10728c = f1Var;
        this.f10726a = lifecycleCallback;
        this.f10727b = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        f1 f1Var = this.f10728c;
        int i10 = f1Var.f10734b;
        LifecycleCallback lifecycleCallback = this.f10726a;
        if (i10 > 0) {
            Bundle bundle = f1Var.f10735c;
            lifecycleCallback.onCreate(bundle != null ? bundle.getBundle(this.f10727b) : null);
        }
        if (f1Var.f10734b >= 2) {
            lifecycleCallback.onStart();
        }
        if (f1Var.f10734b >= 3) {
            lifecycleCallback.onResume();
        }
        if (f1Var.f10734b >= 4) {
            lifecycleCallback.onStop();
        }
        if (f1Var.f10734b >= 5) {
            lifecycleCallback.onDestroy();
        }
    }
}
