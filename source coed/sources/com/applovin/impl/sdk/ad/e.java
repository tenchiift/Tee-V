package com.applovin.impl.sdk.ad;

import c5.g1;
import com.applovin.impl.j5;
import d7.i;
import d7.o;
import e7.q;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements q.a, o.a, o.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f8244a;

    public /* synthetic */ e(Object obj) {
        this.f8244a = obj;
    }

    @Override // d7.o.b
    public void a(Object obj, i iVar) {
        ((g1.b) obj).i((i5.h) this.f8244a, new g1.c(iVar));
    }

    @Override // q.a
    public Object apply(Object obj) {
        return ((b) this.f8244a).e((j5) obj);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        q qVar = (q) this.f8244a;
        d5.b bVar = (d5.b) obj;
        bVar.r0();
        int i10 = qVar.f22433a;
        bVar.l0();
    }
}
