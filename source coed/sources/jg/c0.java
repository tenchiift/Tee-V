package jg;

/* JADX INFO: loaded from: classes4.dex */
public final class c0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ dh.g f25664a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.c f25665b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ long f25666c;

    public c0(dh.g gVar, studio.scillarium.ottnavigator.c cVar, long j) {
        this.f25664a = gVar;
        this.f25665b = cVar;
        this.f25666c = j;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f25664a.invoke();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        lh.e eVar = this.f25665b.Z;
        (eVar != null ? eVar : null).postDelayed(this, this.f25666c);
    }
}
