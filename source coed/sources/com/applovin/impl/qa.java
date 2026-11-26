package com.applovin.impl;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class qa implements u2.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7962a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ com.applovin.impl.sdk.l f7963b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ p3 f7964c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7965d;

    public /* synthetic */ qa(p pVar, com.applovin.impl.sdk.l lVar, n nVar) {
        this.f7964c = pVar;
        this.f7963b = lVar;
        this.f7965d = nVar;
    }

    public /* synthetic */ qa(q qVar, List list, com.applovin.impl.sdk.l lVar) {
        this.f7964c = qVar;
        this.f7965d = list;
        this.f7963b = lVar;
    }

    @Override // com.applovin.impl.u2.a
    public final void a(l2 l2Var, t2 t2Var) {
        switch (this.f7962a) {
            case 0:
                ((p) this.f7964c).a(this.f7963b, (n) this.f7965d, l2Var, t2Var);
                break;
            default:
                ((q) this.f7964c).a((List) this.f7965d, this.f7963b, l2Var, t2Var);
                break;
        }
    }
}
