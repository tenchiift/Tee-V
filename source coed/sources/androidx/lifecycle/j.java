package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
public final class j implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ k f2947a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ y1.c f2948b;

    public j(k kVar, y1.c cVar) {
        this.f2947a = kVar;
        this.f2948b = cVar;
    }

    @Override // androidx.lifecycle.p
    public final void onStateChanged(r rVar, k.a aVar) {
        if (aVar == k.a.ON_START) {
            this.f2947a.c(this);
            this.f2948b.d();
        }
    }
}
