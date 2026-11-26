package t0;

import java.util.HashMap;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Runnable f33930a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CopyOnWriteArrayList<n> f33931b = new CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f33932c = new HashMap();

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final androidx.lifecycle.k f33933a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public androidx.lifecycle.p f33934b;

        public a(androidx.lifecycle.k kVar, androidx.lifecycle.p pVar) {
            this.f33933a = kVar;
            this.f33934b = pVar;
            kVar.a(pVar);
        }
    }

    public l(Runnable runnable) {
        this.f33930a = runnable;
    }

    public final void a(n nVar) {
        this.f33931b.remove(nVar);
        a aVar = (a) this.f33932c.remove(nVar);
        if (aVar != null) {
            aVar.f33933a.c(aVar.f33934b);
            aVar.f33934b = null;
        }
        this.f33930a.run();
    }
}
