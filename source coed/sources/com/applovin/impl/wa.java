package com.applovin.impl;

import android.app.Activity;
import com.applovin.mediation.MaxDebuggerAdUnitWaterfallsListActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class wa implements d.b, d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f8854a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8855b;

    public /* synthetic */ wa(Object obj, Object obj2) {
        this.f8854a = obj;
        this.f8855b = obj2;
    }

    @Override // com.applovin.impl.d.b
    public void a(Activity activity) {
        q.a((n) this.f8854a, (com.applovin.impl.sdk.l) this.f8855b, (MaxDebuggerAdUnitWaterfallsListActivity) activity);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        c5.g1.e eVar = (c5.g1.e) this.f8854a;
        c5.g1.e eVar2 = (c5.g1.e) this.f8855b;
        c5.g1.b bVar = (c5.g1.b) obj;
        bVar.E(4);
        bVar.P(4, eVar, eVar2);
    }
}
