package androidx.mediarouter.media;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class q implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p.b.c f3466a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ n f3467b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ArrayList f3468c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ p.b f3469d;

    public q(p.b bVar, p.b.c cVar, n nVar, ArrayList arrayList) {
        this.f3469d = bVar;
        this.f3466a = cVar;
        this.f3467b = nVar;
        this.f3468c = arrayList;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f3466a.a(this.f3469d, this.f3467b, this.f3468c);
    }
}
