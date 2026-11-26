package com.applovin.impl.sdk;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8278a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8279b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8280c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f8281d;

    public /* synthetic */ d0(Object obj, Object obj2, Object obj3, int i10) {
        this.f8278a = i10;
        this.f8279b = obj;
        this.f8280c = obj2;
        this.f8281d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8278a) {
            case 0:
                ((o) this.f8279b).a((Long) this.f8280c, this.f8281d);
                break;
            default:
                com.google.android.exoplayer2.drm.d.a aVar = (com.google.android.exoplayer2.drm.d.a) this.f8279b;
                ((com.google.android.exoplayer2.drm.d) this.f8280c).G(aVar.f9528a, aVar.f9529b, (Exception) this.f8281d);
                break;
        }
    }
}
