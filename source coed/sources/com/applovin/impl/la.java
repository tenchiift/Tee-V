package com.applovin.impl;

import android.content.Context;
import com.google.android.exoplayer2.Format;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class la implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7112a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7113b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7114c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7115d;

    public /* synthetic */ la(com.applovin.impl.sdk.n nVar, com.applovin.impl.sdk.ad.b bVar, Context context) {
        this.f7112a = 1;
        this.f7114c = nVar;
        this.f7113b = bVar;
        this.f7115d = context;
    }

    public /* synthetic */ la(Object obj, Object obj2, Object obj3, int i10) {
        this.f7112a = i10;
        this.f7114c = obj;
        this.f7115d = obj2;
        this.f7113b = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f7112a;
        Object obj = this.f7113b;
        Object obj2 = this.f7115d;
        Object obj3 = this.f7114c;
        switch (i10) {
            case 0:
                n7.a((com.applovin.impl.sdk.l) obj3, (String) obj2, (com.applovin.impl.sdk.ad.b) obj);
                break;
            case 1:
                ((com.applovin.impl.sdk.n) obj3).b((com.applovin.impl.sdk.ad.b) obj, (Context) obj2);
                break;
            default:
                e5.l lVar = ((e5.l.a) obj3).f22215b;
                int i11 = d7.j0.f21513a;
                lVar.getClass();
                lVar.N((Format) obj2, (f5.h) obj);
                break;
        }
    }
}
