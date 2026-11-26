package com.applovin.impl;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class na implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7694a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7695b;

    public /* synthetic */ na(Object obj, int i10) {
        this.f7694a = i10;
        this.f7695b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7694a) {
            case 0:
                ((n8.a) this.f7695b).b();
                break;
            case 1:
                ((a) this.f7695b).b();
                break;
            case 2:
                ((f1) this.f7695b).i();
                break;
            case 3:
                ((h4) this.f7695b).c();
                break;
            default:
                ((z1) this.f7695b).F();
                break;
        }
    }
}
