package com.applovin.impl;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class bb implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6312a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6313b;

    public /* synthetic */ bb(Object obj, int i10) {
        this.f6312a = i10;
        this.f6313b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f6312a) {
            case 0:
                ((r5.c) this.f6313b).a();
                break;
            case 1:
                ((j0) this.f6313b).d();
                break;
            default:
                ((y1) this.f6313b).k();
                break;
        }
    }
}
