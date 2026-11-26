package com.applovin.impl;

import com.applovin.sdk.AppLovinAd;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class ta implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8672a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8673b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8674c;

    public /* synthetic */ ta(int i10, Object obj, Object obj2) {
        this.f8672a = i10;
        this.f8673b = obj;
        this.f8674c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8672a) {
            case 0:
                ((p2) this.f8673b).a((AppLovinAd) this.f8674c);
                break;
            case 1:
                ((com.applovin.impl.sdk.o) this.f8673b).a((Long) this.f8674c);
                break;
            default:
                y1.b((com.applovin.impl.adview.g) this.f8673b, (Runnable) this.f8674c);
                break;
        }
    }
}
