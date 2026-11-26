package androidx.appcompat.view.menu;

/* JADX INFO: loaded from: classes.dex */
public final class e implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d.C0014d f1579a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ j f1580b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h f1581c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ d.c f1582d;

    public e(d.c cVar, d.C0014d c0014d, j jVar, h hVar) {
        this.f1582d = cVar;
        this.f1579a = c0014d;
        this.f1580b = jVar;
        this.f1581c = hVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        d dVar = d.this;
        d.C0014d c0014d = this.f1579a;
        if (c0014d != null) {
            dVar.f1572z = true;
            c0014d.f1577b.c(false);
            dVar.f1572z = false;
        }
        j jVar = this.f1580b;
        if (jVar.isEnabled() && jVar.hasSubMenu()) {
            this.f1581c.q(jVar, null, 4);
        }
    }
}
