package db;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f21662a;

    public a(b bVar) {
        this.f21662a = bVar;
    }

    public final void a(d dVar) {
        boolean zB = dVar.b();
        b bVar = this.f21662a;
        if (!zB) {
            dVar.f21681h = bVar.f21668f ? bVar.f21665c.l() : 0;
            dVar.f21682i = 0;
        } else {
            int iL = bVar.f21668f ? bVar.f21665c.l() : 0;
            dVar.f21681h = 0;
            dVar.f21682i = iL;
        }
    }
}
