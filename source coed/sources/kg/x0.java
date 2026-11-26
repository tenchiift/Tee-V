package kg;

import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class x0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ k f26970a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ z0 f26971b;

    public x0(k kVar, z0 z0Var) {
        this.f26970a = kVar;
        this.f26971b = z0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            k kVar = this.f26970a;
            z0 z0Var = this.f26971b;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_search), false, null, 14).q(kVar.f26826a, null, new ag.j(1, z0Var, kVar));
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
