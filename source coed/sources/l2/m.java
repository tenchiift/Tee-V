package l2;

import android.content.Context;
import android.database.Cursor;
import androidx.appcompat.app.r;
import androidx.appcompat.widget.y;
import androidx.work.ListenableWorker;
import androidx.work.WorkerParameters;
import androidx.work.impl.WorkDatabase;
import androidx.work.impl.WorkDatabase_Impl;
import androidx.work.impl.background.systemalarm.RescheduleReceiver;
import j$.util.Objects;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import k2.s;
import t2.o;
import t2.p;
import t2.q;
import t2.z;
import zc.g0;

/* JADX INFO: loaded from: classes.dex */
public final class m implements Runnable {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final String f27111t = k2.k.e("WorkerWrapper");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Context f27112a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f27113b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public List<d> f27114c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public WorkerParameters.a f27115d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public p f27116e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ListenableWorker f27117f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public w2.b f27118g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ListenableWorker.a f27119h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public androidx.work.a f27120i;
    public c j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public WorkDatabase f27121k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public q f27122l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public o7.k f27123m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public o7.k f27124n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ArrayList f27125o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public String f27126p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public v2.c<Boolean> f27127q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public t9.a<ListenableWorker.a> f27128r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public volatile boolean f27129s;

    public final void a(ListenableWorker.a aVar) {
        boolean z10 = aVar instanceof ListenableWorker.a.c;
        String str = f27111t;
        if (!z10) {
            if (aVar instanceof ListenableWorker.a.b) {
                k2.k.c().d(str, y.e("Worker result RETRY for ", this.f27126p), new Throwable[0]);
                d();
                return;
            }
            k2.k.c().d(str, y.e("Worker result FAILURE for ", this.f27126p), new Throwable[0]);
            if (this.f27116e.c()) {
                e();
                return;
            } else {
                h();
                return;
            }
        }
        k2.k.c().d(str, y.e("Worker result SUCCESS for ", this.f27126p), new Throwable[0]);
        if (this.f27116e.c()) {
            e();
            return;
        }
        o7.k kVar = this.f27123m;
        String str2 = this.f27113b;
        q qVar = this.f27122l;
        WorkDatabase workDatabase = this.f27121k;
        workDatabase.c();
        try {
            ((z) qVar).o(k2.p.f26190c, str2);
            ((z) qVar).m(str2, ((ListenableWorker.a.c) this.f27119h).f4249a);
            long jCurrentTimeMillis = System.currentTimeMillis();
            ArrayList arrayListB = kVar.b(str2);
            int size = arrayListB.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayListB.get(i10);
                i10++;
                String str3 = (String) obj;
                if (((z) qVar).f(str3) == k2.p.f26192e) {
                    WorkDatabase_Impl workDatabase_Impl = (WorkDatabase_Impl) kVar.f29693a;
                    v1.i iVarD = v1.i.d(1, "SELECT COUNT(*)=0 FROM dependency WHERE work_spec_id=? AND prerequisite_id IN (SELECT id FROM workspec WHERE state!=2)");
                    if (str3 == null) {
                        iVarD.i(1);
                    } else {
                        iVarD.k(1, str3);
                    }
                    workDatabase_Impl.b();
                    Cursor cursorG = workDatabase_Impl.g(iVarD);
                    try {
                        boolean z11 = cursorG.moveToFirst() && cursorG.getInt(0) != 0;
                        cursorG.close();
                        iVarD.l();
                        if (z11) {
                            k2.k.c().d(str, "Setting status to enqueued for " + str3, new Throwable[0]);
                            ((z) qVar).o(k2.p.f26188a, str3);
                            ((z) qVar).n(jCurrentTimeMillis, str3);
                        }
                    } catch (Throwable th2) {
                        cursorG.close();
                        iVarD.l();
                        throw th2;
                    }
                }
            }
            workDatabase.h();
            workDatabase.f();
            f(false);
        } catch (Throwable th3) {
            workDatabase.f();
            f(false);
            throw th3;
        }
    }

    public final void b(String str) {
        q qVar = this.f27122l;
        LinkedList linkedList = new LinkedList();
        linkedList.add(str);
        while (!linkedList.isEmpty()) {
            String str2 = (String) linkedList.remove();
            z zVar = (z) qVar;
            if (zVar.f(str2) != k2.p.f26193f) {
                zVar.o(k2.p.f26191d, str2);
            }
            linkedList.addAll(this.f27123m.b(str2));
        }
    }

    public final void c() {
        List<d> list = this.f27114c;
        String str = this.f27113b;
        WorkDatabase workDatabase = this.f27121k;
        if (!i()) {
            workDatabase.c();
            try {
                k2.p pVarF = ((z) this.f27122l).f(str);
                o oVarM = workDatabase.m();
                WorkDatabase_Impl workDatabase_Impl = oVarM.f34062a;
                workDatabase_Impl.b();
                t2.m mVar = oVarM.f34064c;
                a2.e eVarA = mVar.a();
                if (str == null) {
                    eVarA.d(1);
                } else {
                    eVarA.h(1, str);
                }
                workDatabase_Impl.c();
                try {
                    eVarA.i();
                    workDatabase_Impl.h();
                    workDatabase_Impl.f();
                    mVar.c(eVarA);
                    if (pVarF == null) {
                        f(false);
                    } else if (pVarF == k2.p.f26189b) {
                        a(this.f27119h);
                    } else if (!pVarF.k()) {
                        d();
                    }
                    workDatabase.h();
                    workDatabase.f();
                } catch (Throwable th2) {
                    workDatabase_Impl.f();
                    mVar.c(eVarA);
                    throw th2;
                }
            } catch (Throwable th3) {
                workDatabase.f();
                throw th3;
            }
        }
        if (list != null) {
            Iterator<d> it = list.iterator();
            while (it.hasNext()) {
                it.next().a(str);
            }
            e.a(this.f27120i, workDatabase, list);
        }
    }

    public final void d() {
        String str = this.f27113b;
        q qVar = this.f27122l;
        WorkDatabase workDatabase = this.f27121k;
        workDatabase.c();
        try {
            ((z) qVar).o(k2.p.f26188a, str);
            ((z) qVar).n(System.currentTimeMillis(), str);
            ((z) qVar).k(-1L, str);
            workDatabase.h();
        } finally {
            workDatabase.f();
            f(true);
        }
    }

    public final void e() {
        String str = this.f27113b;
        q qVar = this.f27122l;
        WorkDatabase workDatabase = this.f27121k;
        workDatabase.c();
        try {
            ((z) qVar).n(System.currentTimeMillis(), str);
            ((z) qVar).o(k2.p.f26188a, str);
            ((z) qVar).l(str);
            ((z) qVar).k(-1L, str);
            workDatabase.h();
        } finally {
            workDatabase.f();
            f(false);
        }
    }

    public final void f(boolean z10) {
        ListenableWorker listenableWorker;
        this.f27121k.c();
        try {
            z zVar = (z) this.f27121k.n();
            zVar.getClass();
            v1.i iVarD = v1.i.d(0, "SELECT COUNT(*) > 0 FROM workspec WHERE state NOT IN (2, 3, 5) LIMIT 1");
            WorkDatabase_Impl workDatabase_Impl = zVar.f34085a;
            workDatabase_Impl.b();
            Cursor cursorG = workDatabase_Impl.g(iVarD);
            try {
                boolean z11 = cursorG.moveToFirst() && cursorG.getInt(0) != 0;
                cursorG.close();
                iVarD.l();
                if (!z11) {
                    u2.f.a(this.f27112a, RescheduleReceiver.class, false);
                }
                if (z10) {
                    ((z) this.f27122l).o(k2.p.f26188a, this.f27113b);
                    ((z) this.f27122l).k(-1L, this.f27113b);
                }
                if (this.f27116e != null && (listenableWorker = this.f27117f) != null && listenableWorker.isRunInForeground()) {
                    c cVar = this.j;
                    String str = this.f27113b;
                    synchronized (cVar.f27079k) {
                        cVar.f27075f.remove(str);
                        cVar.i();
                    }
                }
                this.f27121k.h();
                this.f27121k.f();
                this.f27127q.i(Boolean.valueOf(z10));
            } catch (Throwable th2) {
                cursorG.close();
                iVarD.l();
                throw th2;
            }
        } catch (Throwable th3) {
            this.f27121k.f();
            throw th3;
        }
    }

    public final void g() {
        k2.p pVarF = ((z) this.f27122l).f(this.f27113b);
        if (pVarF == k2.p.f26189b) {
            k2.k.c().a(new Throwable[0]);
            f(true);
        } else {
            k2.k kVarC = k2.k.c();
            Objects.toString(pVarF);
            kVarC.a(new Throwable[0]);
            f(false);
        }
    }

    public final void h() {
        String str = this.f27113b;
        WorkDatabase workDatabase = this.f27121k;
        workDatabase.c();
        try {
            b(str);
            ((z) this.f27122l).m(str, ((ListenableWorker.a.C0042a) this.f27119h).f4248a);
            workDatabase.h();
        } finally {
            workDatabase.f();
            f(false);
        }
    }

    public final boolean i() {
        if (!this.f27129s) {
            return false;
        }
        k2.k.c().a(new Throwable[0]);
        k2.p pVarF = ((z) this.f27122l).f(this.f27113b);
        if (pVarF == null) {
            f(false);
            return true;
        }
        f(!pVarF.k());
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:36:0x00b4 A[Catch: all -> 0x007f, TryCatch #3 {all -> 0x007f, blocks: (B:13:0x0053, B:16:0x0060, B:21:0x0082, B:24:0x0088, B:27:0x009f, B:29:0x00a5, B:31:0x00ab, B:44:0x00e2, B:36:0x00b4, B:39:0x00c3, B:41:0x00cb), top: B:105:0x0053 }] */
    @Override // java.lang.Runnable
    public final void run() {
        p pVar;
        k2.h hVar;
        androidx.work.b bVarA;
        boolean z10;
        o7.k kVar = this.f27124n;
        String str = this.f27113b;
        ArrayList arrayListC = kVar.c(str);
        this.f27125o = arrayListC;
        StringBuilder sbB = r.b("Work [ id=", str, ", tags={ ");
        int size = arrayListC.size();
        boolean z11 = true;
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayListC.get(i10);
            i10++;
            String str2 = (String) obj;
            if (z11) {
                z11 = false;
            } else {
                sbB.append(", ");
            }
            sbB.append(str2);
        }
        sbB.append(" } ]");
        this.f27126p = sbB.toString();
        androidx.work.a aVar = this.f27120i;
        q qVar = this.f27122l;
        w2.b bVar = this.f27118g;
        WorkDatabase workDatabase = this.f27121k;
        if (i()) {
            return;
        }
        workDatabase.c();
        try {
            p pVarH = ((z) qVar).h(str);
            this.f27116e = pVarH;
            String str3 = f27111t;
            if (pVarH == null) {
                k2.k.c().b(str3, "Didn't find WorkSpec for id " + str, new Throwable[0]);
                f(false);
                workDatabase.h();
                workDatabase.f();
                return;
            }
            k2.p pVar2 = pVarH.f34067b;
            k2.p pVar3 = k2.p.f26188a;
            if (pVar2 != pVar3) {
                g();
                workDatabase.h();
                k2.k kVarC = k2.k.c();
                String str4 = this.f27116e.f34068c;
                kVarC.a(new Throwable[0]);
                workDatabase.f();
                return;
            }
            if (pVarH.c()) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                pVar = this.f27116e;
                if (pVar.f34078n != 0) {
                    k2.k kVarC2 = k2.k.c();
                    String str5 = this.f27116e.f34068c;
                    kVarC2.a(new Throwable[0]);
                    f(true);
                    workDatabase.h();
                    workDatabase.f();
                    return;
                }
            } else {
                p pVar4 = this.f27116e;
                if (pVar4.f34067b == pVar3 && pVar4.f34075k > 0) {
                    long jCurrentTimeMillis2 = System.currentTimeMillis();
                    pVar = this.f27116e;
                    if (pVar.f34078n != 0 && jCurrentTimeMillis2 < pVar.a()) {
                        k2.k kVarC3 = k2.k.c();
                        String str6 = this.f27116e.f34068c;
                        kVarC3.a(new Throwable[0]);
                        f(true);
                        workDatabase.h();
                        workDatabase.f();
                        return;
                    }
                }
            }
            workDatabase.h();
            workDatabase.f();
            if (this.f27116e.c()) {
                bVarA = this.f27116e.f34070e;
            } else {
                g0 g0Var = aVar.f4267d;
                String str7 = this.f27116e.f34069d;
                g0Var.getClass();
                String str8 = k2.h.f26170a;
                try {
                    hVar = (k2.h) Class.forName(str7).newInstance();
                } catch (Exception e10) {
                    k2.k.c().b(k2.h.f26170a, y.e("Trouble instantiating + ", str7), e10);
                    hVar = null;
                }
                if (hVar == null) {
                    k2.k.c().b(str3, y.e("Could not create Input Merger ", this.f27116e.f34069d), new Throwable[0]);
                    h();
                    return;
                }
                ArrayList arrayList = new ArrayList();
                arrayList.add(this.f27116e.f34070e);
                WorkDatabase_Impl workDatabase_Impl = ((z) qVar).f34085a;
                v1.i iVarD = v1.i.d(1, "SELECT output FROM workspec WHERE id IN (SELECT prerequisite_id FROM dependency WHERE work_spec_id=?)");
                if (str == null) {
                    iVarD.i(1);
                } else {
                    iVarD.k(1, str);
                }
                workDatabase_Impl.b();
                Cursor cursorG = workDatabase_Impl.g(iVarD);
                try {
                    ArrayList arrayList2 = new ArrayList(cursorG.getCount());
                    while (cursorG.moveToNext()) {
                        arrayList2.add(androidx.work.b.a(cursorG.getBlob(0)));
                    }
                    cursorG.close();
                    iVarD.l();
                    arrayList.addAll(arrayList2);
                    bVarA = hVar.a(arrayList);
                } catch (Throwable th2) {
                    cursorG.close();
                    iVarD.l();
                    throw th2;
                }
            }
            UUID uuidFromString = UUID.fromString(str);
            ArrayList arrayList3 = this.f27125o;
            WorkerParameters.a aVar2 = this.f27115d;
            int i11 = this.f27116e.f34075k;
            ExecutorService executorService = aVar.f4264a;
            s sVar = aVar.f4266c;
            u2.q qVar2 = new u2.q(workDatabase, bVar);
            u2.o oVar = new u2.o(workDatabase, this.j, bVar);
            WorkerParameters workerParameters = new WorkerParameters();
            workerParameters.f4252a = uuidFromString;
            workerParameters.f4253b = bVarA;
            workerParameters.f4254c = new HashSet(arrayList3);
            workerParameters.f4255d = aVar2;
            workerParameters.f4256e = i11;
            workerParameters.f4257f = executorService;
            workerParameters.f4258g = bVar;
            workerParameters.f4259h = sVar;
            workerParameters.f4260i = qVar2;
            workerParameters.j = oVar;
            if (this.f27117f == null) {
                this.f27117f = sVar.a(this.f27112a, this.f27116e.f34068c, workerParameters);
            }
            ListenableWorker listenableWorker = this.f27117f;
            if (listenableWorker == null) {
                k2.k.c().b(str3, y.e("Could not create Worker ", this.f27116e.f34068c), new Throwable[0]);
                h();
                return;
            }
            if (listenableWorker.isUsed()) {
                k2.k.c().b(str3, a0.a.b("Received an already-used Worker ", this.f27116e.f34068c, "; WorkerFactory should return new instances"), new Throwable[0]);
                h();
                return;
            }
            this.f27117f.setUsed();
            workDatabase.c();
            try {
                if (((z) qVar).f(str) == pVar3) {
                    ((z) qVar).o(k2.p.f26189b, str);
                    ((z) qVar).j(str);
                    z10 = true;
                } else {
                    z10 = false;
                }
                workDatabase.h();
                workDatabase.f();
                if (!z10) {
                    g();
                    return;
                }
                if (i()) {
                    return;
                }
                v2.c cVar = new v2.c();
                u2.m mVar = new u2.m(this.f27112a, this.f27116e, this.f27117f, oVar, this.f27118g);
                bVar.f36082c.execute(mVar);
                v2.c<Void> cVar2 = mVar.f34585a;
                cVar2.a(new k(this, cVar2, cVar), bVar.f36082c);
                cVar.a(new l(this, cVar, this.f27126p), bVar.f36080a);
            } catch (Throwable th3) {
                workDatabase.f();
                throw th3;
            }
        } catch (Throwable th4) {
            workDatabase.f();
            throw th4;
        }
    }
}
