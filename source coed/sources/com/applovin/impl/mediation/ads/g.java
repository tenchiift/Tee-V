package com.applovin.impl.mediation.ads;

import android.app.Activity;
import android.view.ViewGroup;
import g6.u;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7312a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7313b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7314c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7315d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f7316e;

    public /* synthetic */ g(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f7312a = i10;
        this.f7314c = obj;
        this.f7315d = obj2;
        this.f7316e = obj3;
        this.f7313b = obj4;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7312a) {
            case 0:
                ((MaxFullscreenAdImpl) this.f7314c).a((String) this.f7315d, (String) this.f7316e, (Activity) this.f7313b);
                break;
            case 1:
                ((com.applovin.impl.mediation.h) this.f7314c).b((ViewGroup) this.f7315d, (androidx.lifecycle.k) this.f7316e, (Activity) this.f7313b);
                break;
            default:
                u.a aVar = (u.a) this.f7314c;
                ((u) this.f7315d).v(aVar.f23272a, aVar.f23273b, (g6.k) this.f7316e, (g6.n) this.f7313b);
                break;
        }
    }
}
