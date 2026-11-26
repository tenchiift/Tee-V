package com.applovin.adview;

import androidx.lifecycle.k;
import androidx.lifecycle.q;
import androidx.lifecycle.z;
import com.applovin.impl.p2;
import com.applovin.impl.y1;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class AppLovinFullscreenAdViewObserver implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final k f6011a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private p2 f6012b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final AtomicBoolean f6013c = new AtomicBoolean(true);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private y1 f6014d;

    public AppLovinFullscreenAdViewObserver(k kVar, p2 p2Var) {
        this.f6011a = kVar;
        this.f6012b = p2Var;
        kVar.a(this);
    }

    @z(k.a.ON_DESTROY)
    public void onDestroy() {
        this.f6011a.c(this);
        p2 p2Var = this.f6012b;
        if (p2Var != null) {
            p2Var.a();
            this.f6012b = null;
        }
        y1 y1Var = this.f6014d;
        if (y1Var != null) {
            y1Var.a("lifecycle_on_destroy");
            this.f6014d.r();
            this.f6014d = null;
        }
    }

    @z(k.a.ON_PAUSE)
    public void onPause() {
        y1 y1Var = this.f6014d;
        if (y1Var != null) {
            y1Var.s();
            this.f6014d.v();
        }
    }

    @z(k.a.ON_RESUME)
    public void onResume() {
        y1 y1Var;
        if (this.f6013c.getAndSet(false) || (y1Var = this.f6014d) == null) {
            return;
        }
        y1Var.t();
        this.f6014d.b(0L);
    }

    @z(k.a.ON_STOP)
    public void onStop() {
        y1 y1Var = this.f6014d;
        if (y1Var != null) {
            y1Var.u();
        }
    }

    public void setPresenter(y1 y1Var) {
        this.f6014d = y1Var;
    }
}
