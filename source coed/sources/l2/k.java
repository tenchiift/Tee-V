package l2;

import androidx.work.ListenableWorker;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ t9.a f27105a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ v2.c f27106b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ m f27107c;

    public k(m mVar, v2.c cVar, v2.c cVar2) {
        this.f27107c = mVar;
        this.f27105a = cVar;
        this.f27106b = cVar2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        v2.c cVar = this.f27106b;
        m mVar = this.f27107c;
        try {
            this.f27105a.get();
            k2.k kVarC = k2.k.c();
            String str = m.f27111t;
            String str2 = mVar.f27116e.f34068c;
            kVarC.a(new Throwable[0]);
            t9.a<ListenableWorker.a> aVarStartWork = mVar.f27117f.startWork();
            mVar.f27128r = aVarStartWork;
            cVar.k(aVarStartWork);
        } catch (Throwable th2) {
            cVar.j(th2);
        }
    }
}
