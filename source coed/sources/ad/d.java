package ad;

import cc.r;
import zc.i;

/* JADX INFO: loaded from: classes3.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ i f534a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ f f535b;

    public d(i iVar, f fVar) {
        this.f534a = iVar;
        this.f535b = fVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f534a.B(this.f535b, r.f5602a);
    }
}
