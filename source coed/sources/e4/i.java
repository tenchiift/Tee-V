package e4;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class i implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ IOException f22085a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ h f22086b;

    public i(h hVar, IOException iOException) {
        this.f22086b = hVar;
        this.f22085a = iOException;
    }

    @Override // java.lang.Runnable
    public final void run() {
        h hVar = this.f22086b;
        hVar.j.p(hVar.f22062b, this.f22085a);
    }
}
