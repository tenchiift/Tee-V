package com.applovin.impl;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class ec implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6541a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6542b;

    public /* synthetic */ ec(Object obj, int i10) {
        this.f6541a = i10;
        this.f6542b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f6541a) {
            case 0:
                ((y1.h) this.f6542b).a();
                break;
            case 1:
                ((c2) this.f6542b).K();
                break;
            case 2:
                ((f1) this.f6542b).j();
                break;
            default:
                ((n8) this.f6542b).a();
                break;
        }
    }
}
