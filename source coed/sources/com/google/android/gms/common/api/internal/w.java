package com.google.android.gms.common.api.internal;

/* JADX INFO: loaded from: classes.dex */
public final class w implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f10793a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f10794b;

    public /* synthetic */ w(Object obj, int i10) {
        this.f10793a = i10;
        this.f10794b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f10793a) {
            case 0:
                ((a0) this.f10794b).f();
                break;
            default:
                ((l7.i) this.f10794b).j(false);
                break;
        }
    }
}
