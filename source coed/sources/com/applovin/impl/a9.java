package com.applovin.impl;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a9 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6096a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6097b;

    public /* synthetic */ a9(Object obj, int i10) {
        this.f6096a = i10;
        this.f6097b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f6096a) {
            case 0:
                ((e1) this.f6097b).notifyDataSetChanged();
                break;
            case 1:
                ((n4) this.f6097b).k();
                break;
            case 2:
                ((com.applovin.impl.sdk.e) this.f6097b).c();
                break;
            case 3:
                ((com.applovin.impl.sdk.network.b) this.f6097b).e();
                break;
            case 4:
                ((com.google.android.exoplayer2.drm.a) this.f6097b).b(null);
                break;
            default:
                ((l6.l) this.f6097b).B();
                break;
        }
    }
}
