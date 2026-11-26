package oh;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final class j3 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ og.a0.a f30388a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f30389b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h3 f30390c;

    public j3(og.a0.a aVar, Activity activity, h3 h3Var) {
        this.f30388a = aVar;
        this.f30389b = activity;
        this.f30390c = h3Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            new sh.a(this.f30388a, null, new ah.j3(this.f30390c, 2), 6).m(this.f30389b);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
