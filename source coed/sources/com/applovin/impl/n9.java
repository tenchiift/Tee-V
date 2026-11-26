package com.applovin.impl;

import android.view.MotionEvent;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class n9 implements u2.a, q.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f7692a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7693b;

    public /* synthetic */ n9(Object obj, Object obj2) {
        this.f7692a = obj;
        this.f7693b = obj2;
    }

    @Override // com.applovin.impl.u2.a
    public void a(l2 l2Var, t2 t2Var) {
        ((g7) this.f7692a).a((com.applovin.impl.sdk.l) this.f7693b, l2Var, t2Var);
    }

    @Override // q.a
    public Object apply(Object obj) {
        return ((com.applovin.impl.sdk.ad.b) this.f7692a).a((MotionEvent) this.f7693b, (j5) obj);
    }
}
