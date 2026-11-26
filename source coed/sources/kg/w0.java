package kg;

import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class w0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ k f26965a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ z0 f26966b;

    public w0(k kVar, z0 z0Var) {
        this.f26965a = kVar;
        this.f26966b = z0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            k kVar = this.f26965a;
            z0 z0Var = this.f26966b;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_search), false, null, 14).q(kVar.f26826a, null, new ag.j(1, z0Var, kVar));
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
