package c4;

import android.view.Surface;

/* JADX INFO: loaded from: classes.dex */
public final class z implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Surface f4910a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ y f4911b;

    public z(y yVar, Surface surface) {
        this.f4911b = yVar;
        this.f4910a = surface;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f4911b.U.i();
    }
}
