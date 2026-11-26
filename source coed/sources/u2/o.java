package u2;

import androidx.work.impl.WorkDatabase;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final w2.a f34600a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final s2.a f34601b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final t2.q f34602c;

    static {
        k2.k.e("WMFgUpdater");
    }

    public o(WorkDatabase workDatabase, l2.c cVar, w2.b bVar) {
        this.f34601b = cVar;
        this.f34600a = bVar;
        this.f34602c = workDatabase.n();
    }
}
