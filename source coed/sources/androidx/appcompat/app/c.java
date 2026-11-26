package androidx.appcompat.app;

import android.os.Bundle;
import android.view.View;
import com.google.android.gms.common.api.internal.LifecycleCallback;
import com.google.android.gms.common.api.internal.g1;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1375a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1376b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1377c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f1378d;

    public /* synthetic */ c(Object obj, Object obj2, Object obj3, int i10) {
        this.f1375a = i10;
        this.f1378d = obj;
        this.f1376b = obj2;
        this.f1377c = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f1375a) {
            case 0:
                AlertController.b(((AlertController) this.f1378d).f1273r, (View) this.f1376b, (View) this.f1377c);
                break;
            default:
                LifecycleCallback lifecycleCallback = (LifecycleCallback) this.f1376b;
                g1 g1Var = (g1) this.f1378d;
                if (g1Var.W > 0) {
                    Bundle bundle = g1Var.X;
                    lifecycleCallback.onCreate(bundle != null ? bundle.getBundle((String) this.f1377c) : null);
                }
                if (g1Var.W >= 2) {
                    lifecycleCallback.onStart();
                }
                if (g1Var.W >= 3) {
                    lifecycleCallback.onResume();
                }
                if (g1Var.W >= 4) {
                    lifecycleCallback.onStop();
                }
                if (g1Var.W >= 5) {
                    lifecycleCallback.onDestroy();
                }
                break;
        }
    }
}
