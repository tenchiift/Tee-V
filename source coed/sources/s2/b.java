package s2;

import androidx.work.impl.WorkDatabase;
import t2.p;
import t2.z;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WorkDatabase f32347a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f32348b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ c f32349c;

    public b(c cVar, WorkDatabase workDatabase, String str) {
        this.f32349c = cVar;
        this.f32347a = workDatabase;
        this.f32348b = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        p pVarH = ((z) this.f32347a.n()).h(this.f32348b);
        if (pVarH == null || !pVarH.b()) {
            return;
        }
        synchronized (this.f32349c.f32352c) {
            this.f32349c.f32355f.put(this.f32348b, pVarH);
            this.f32349c.f32356g.add(pVarH);
            c cVar = this.f32349c;
            cVar.f32357h.c(cVar.f32356g);
        }
    }
}
