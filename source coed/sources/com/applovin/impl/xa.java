package com.applovin.impl;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class xa implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8891a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8892b;

    public /* synthetic */ xa(Object obj, int i10) {
        this.f8891a = i10;
        this.f8892b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8891a) {
            case 0:
                ((q2.a) this.f8892b).a();
                break;
            default:
                ((n4) this.f8892b).p();
                break;
        }
    }
}
