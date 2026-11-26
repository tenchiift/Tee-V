package u2;

import androidx.work.impl.WorkDatabase;
import androidx.work.impl.WorkDatabase_Impl;
import j$.util.Objects;
import java.util.UUID;
import t2.z;

/* JADX INFO: loaded from: classes.dex */
public final class p implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ UUID f34603a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ androidx.work.b f34604b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ v2.c f34605c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ q f34606d;

    public p(q qVar, UUID uuid, androidx.work.b bVar, v2.c cVar) {
        this.f34606d = qVar;
        this.f34603a = uuid;
        this.f34604b = bVar;
        this.f34605c = cVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        v2.c cVar = this.f34605c;
        UUID uuid = this.f34603a;
        String string = uuid.toString();
        k2.k kVarC = k2.k.c();
        String str = q.f34607c;
        uuid.toString();
        androidx.work.b bVar = this.f34604b;
        Objects.toString(bVar);
        kVarC.a(new Throwable[0]);
        q qVar = this.f34606d;
        WorkDatabase workDatabase = qVar.f34608a;
        WorkDatabase workDatabase2 = qVar.f34608a;
        workDatabase.c();
        try {
            t2.p pVarH = ((z) workDatabase2.n()).h(string);
            if (pVarH == null) {
                throw new IllegalStateException("Calls to setProgressAsync() must complete before a ListenableWorker signals completion of work by returning an instance of Result.");
            }
            if (pVarH.f34067b == k2.p.f26189b) {
                t2.k kVar = new t2.k(string, bVar);
                t2.o oVarM = workDatabase2.m();
                WorkDatabase_Impl workDatabase_Impl = oVarM.f34062a;
                workDatabase_Impl.b();
                workDatabase_Impl.c();
                try {
                    oVarM.f34063b.e(kVar);
                    workDatabase_Impl.h();
                    workDatabase_Impl.f();
                } catch (Throwable th2) {
                    workDatabase_Impl.f();
                    throw th2;
                }
            } else {
                k2.k.c().f(str, "Ignoring setProgressAsync(...). WorkSpec (" + string + ") is not in a RUNNING state.", new Throwable[0]);
            }
            cVar.i(null);
            workDatabase2.h();
            workDatabase2.f();
        } catch (Throwable th3) {
            try {
                k2.k.c().b(q.f34607c, "Error updating Worker progress", th3);
                cVar.j(th3);
            } finally {
                workDatabase2.f();
            }
        }
    }
}
