package com.applovin.impl;

import android.app.Activity;
import com.applovin.mediation.MaxDebuggerAdUnitDetailActivity;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h9 implements u2.a, d.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f6836a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6837b;

    public /* synthetic */ h9(Object obj, Object obj2) {
        this.f6836a = obj;
        this.f6837b = obj2;
    }

    @Override // com.applovin.impl.d.b
    public void a(Activity activity) {
        q.a((n) this.f6836a, (com.applovin.impl.sdk.l) this.f6837b, (MaxDebuggerAdUnitDetailActivity) activity);
    }

    @Override // com.applovin.impl.u2.a
    public void a(l2 l2Var, t2 t2Var) {
        ((g0) this.f6836a).a((List) this.f6837b, l2Var, t2Var);
    }
}
