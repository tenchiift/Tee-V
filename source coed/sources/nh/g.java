package nh;

import ag.g0;

/* JADX INFO: loaded from: classes4.dex */
public final class g implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h f29131a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ u f29132b;

    public g(h hVar, u uVar) {
        this.f29131a = hVar;
        this.f29132b = uVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            h hVar = this.f29131a;
            h.a.a(hVar, hVar.f29133a, this.f29132b);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
