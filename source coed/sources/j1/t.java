package j1;

import android.app.Application;
import android.content.Context;
import android.content.ContextWrapper;
import android.os.Bundle;
import androidx.lifecycle.i0;
import androidx.lifecycle.q0;
import androidx.lifecycle.w0;
import androidx.lifecycle.x0;

/* JADX INFO: loaded from: classes.dex */
public final class t implements androidx.lifecycle.h, y1.e, x0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final androidx.fragment.app.c f25484a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w0 f25485b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final com.applovin.impl.adview.r f25486c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public androidx.lifecycle.t f25487d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public y1.d f25488e = null;

    public t(androidx.fragment.app.c cVar, w0 w0Var, com.applovin.impl.adview.r rVar) {
        this.f25484a = cVar;
        this.f25485b = w0Var;
        this.f25486c = rVar;
    }

    public final void a(androidx.lifecycle.k.a aVar) {
        this.f25487d.f(aVar);
    }

    public final void b() {
        if (this.f25487d == null) {
            this.f25487d = new androidx.lifecycle.t(this);
            y1.d dVar = new y1.d(this);
            this.f25488e = dVar;
            dVar.a();
            this.f25486c.run();
        }
    }

    @Override // androidx.lifecycle.h
    public final m1.a getDefaultViewModelCreationExtras() {
        Application application;
        androidx.fragment.app.c cVar = this.f25484a;
        Context applicationContext = cVar.L().getApplicationContext();
        while (true) {
            if (!(applicationContext instanceof ContextWrapper)) {
                application = null;
                break;
            }
            if (applicationContext instanceof Application) {
                application = (Application) applicationContext;
                break;
            }
            applicationContext = ((ContextWrapper) applicationContext).getBaseContext();
        }
        m1.b bVar = new m1.b(0);
        if (application != null) {
            bVar.a(q0.f2985a, application);
        }
        bVar.a(i0.f2944a, cVar);
        bVar.a(i0.f2945b, this);
        Bundle bundle = cVar.f2809f;
        if (bundle != null) {
            bVar.a(i0.f2946c, bundle);
        }
        return bVar;
    }

    @Override // androidx.lifecycle.r
    public final androidx.lifecycle.k getLifecycle() {
        b();
        return this.f25487d;
    }

    @Override // y1.e
    public final y1.c getSavedStateRegistry() {
        b();
        return this.f25488e.f36991b;
    }

    @Override // androidx.lifecycle.x0
    public final w0 getViewModelStore() {
        b();
        return this.f25485b;
    }
}
