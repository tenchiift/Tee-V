package l2;

import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.PowerManager;
import androidx.work.ListenableWorker;
import androidx.work.WorkerParameters;
import androidx.work.impl.WorkDatabase;
import androidx.work.impl.foreground.SystemForegroundService;
import j$.util.Objects;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.concurrent.ExecutionException;

/* JADX INFO: loaded from: classes.dex */
public final class c implements l2.a, s2.a {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final String f27069l = k2.k.e("Processor");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f27071b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final androidx.work.a f27072c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final w2.b f27073d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final WorkDatabase f27074e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List<d> f27077h;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final HashMap f27076g = new HashMap();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final HashMap f27075f = new HashMap();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashSet f27078i = new HashSet();
    public final ArrayList j = new ArrayList();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public PowerManager.WakeLock f27070a = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Object f27079k = new Object();

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public c f27080a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f27081b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public v2.c f27082c;

        @Override // java.lang.Runnable
        public final void run() {
            boolean zBooleanValue;
            try {
                zBooleanValue = ((Boolean) this.f27082c.get()).booleanValue();
            } catch (InterruptedException | ExecutionException unused) {
                zBooleanValue = true;
            }
            this.f27080a.d(this.f27081b, zBooleanValue);
        }
    }

    public c(Context context, androidx.work.a aVar, w2.b bVar, WorkDatabase workDatabase, List list) {
        this.f27071b = context;
        this.f27072c = aVar;
        this.f27073d = bVar;
        this.f27074e = workDatabase;
        this.f27077h = list;
    }

    public static boolean b(String str, m mVar) {
        boolean zIsDone;
        if (mVar == null) {
            k2.k.c().a(new Throwable[0]);
            return false;
        }
        mVar.f27129s = true;
        mVar.i();
        t9.a<ListenableWorker.a> aVar = mVar.f27128r;
        if (aVar != null) {
            zIsDone = aVar.isDone();
            mVar.f27128r.cancel(true);
        } else {
            zIsDone = false;
        }
        ListenableWorker listenableWorker = mVar.f27117f;
        if (listenableWorker == null || zIsDone) {
            Objects.toString(mVar.f27116e);
            k2.k kVarC = k2.k.c();
            String str2 = m.f27111t;
            kVarC.a(new Throwable[0]);
        } else {
            listenableWorker.stop();
        }
        k2.k.c().a(new Throwable[0]);
        return true;
    }

    public final void a(l2.a aVar) {
        synchronized (this.f27079k) {
            this.j.add(aVar);
        }
    }

    public final boolean c(String str) {
        boolean zContains;
        synchronized (this.f27079k) {
            zContains = this.f27078i.contains(str);
        }
        return zContains;
    }

    @Override // l2.a
    public final void d(String str, boolean z10) {
        synchronized (this.f27079k) {
            try {
                this.f27076g.remove(str);
                int i10 = 0;
                k2.k.c().a(new Throwable[0]);
                ArrayList arrayList = this.j;
                int size = arrayList.size();
                while (i10 < size) {
                    Object obj = arrayList.get(i10);
                    i10++;
                    ((l2.a) obj).d(str, z10);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final boolean e(String str) {
        boolean z10;
        synchronized (this.f27079k) {
            try {
                z10 = this.f27076g.containsKey(str) || this.f27075f.containsKey(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return z10;
    }

    public final void f(l2.a aVar) {
        synchronized (this.f27079k) {
            this.j.remove(aVar);
        }
    }

    public final void g(String str, k2.g gVar) {
        synchronized (this.f27079k) {
            try {
                k2.k.c().d(f27069l, "Moving WorkSpec (" + str + ") to the foreground", new Throwable[0]);
                m mVar = (m) this.f27076g.remove(str);
                if (mVar != null) {
                    if (this.f27070a == null) {
                        PowerManager.WakeLock wakeLockA = u2.l.a(this.f27071b, "ProcessorForegroundLck");
                        this.f27070a = wakeLockA;
                        wakeLockA.acquire();
                    }
                    this.f27075f.put(str, mVar);
                    Intent intentC = s2.c.c(this.f27071b, str, gVar);
                    Context context = this.f27071b;
                    if (Build.VERSION.SDK_INT >= 26) {
                        j0.a.b.a(context, intentC);
                    } else {
                        context.startService(intentC);
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final boolean h(String str, WorkerParameters.a aVar) {
        synchronized (this.f27079k) {
            try {
                if (e(str)) {
                    k2.k.c().a(new Throwable[0]);
                    return false;
                }
                Context context = this.f27071b;
                androidx.work.a aVar2 = this.f27072c;
                w2.b bVar = this.f27073d;
                WorkDatabase workDatabase = this.f27074e;
                WorkerParameters.a aVar3 = new WorkerParameters.a();
                Context applicationContext = context.getApplicationContext();
                List<d> list = this.f27077h;
                if (aVar == null) {
                    aVar = aVar3;
                }
                m mVar = new m();
                mVar.f27119h = new ListenableWorker.a.C0042a();
                v2.c<Boolean> cVar = new v2.c();
                mVar.f27127q = cVar;
                mVar.f27128r = null;
                mVar.f27112a = applicationContext;
                mVar.f27118g = bVar;
                mVar.j = this;
                mVar.f27113b = str;
                mVar.f27114c = list;
                mVar.f27115d = aVar;
                mVar.f27117f = null;
                mVar.f27120i = aVar2;
                mVar.f27121k = workDatabase;
                mVar.f27122l = workDatabase.n();
                mVar.f27123m = workDatabase.i();
                mVar.f27124n = workDatabase.o();
                a aVar4 = new a();
                aVar4.f27080a = this;
                aVar4.f27081b = str;
                aVar4.f27082c = cVar;
                cVar.a(aVar4, this.f27073d.f36082c);
                this.f27076g.put(str, mVar);
                this.f27073d.f36080a.execute(mVar);
                k2.k.c().a(new Throwable[0]);
                return true;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void i() {
        synchronized (this.f27079k) {
            try {
                if (this.f27075f.isEmpty()) {
                    Context context = this.f27071b;
                    String str = s2.c.j;
                    Intent intent = new Intent(context, (Class<?>) SystemForegroundService.class);
                    intent.setAction("ACTION_STOP_FOREGROUND");
                    try {
                        this.f27071b.startService(intent);
                    } catch (Throwable th2) {
                        k2.k.c().b(f27069l, "Unable to stop foreground service", th2);
                    }
                    PowerManager.WakeLock wakeLock = this.f27070a;
                    if (wakeLock != null) {
                        wakeLock.release();
                        this.f27070a = null;
                    }
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
    }

    public final boolean j(String str) {
        boolean zB;
        synchronized (this.f27079k) {
            k2.k.c().a(new Throwable[0]);
            zB = b(str, (m) this.f27075f.remove(str));
        }
        return zB;
    }

    public final boolean k(String str) {
        boolean zB;
        synchronized (this.f27079k) {
            k2.k.c().a(new Throwable[0]);
            zB = b(str, (m) this.f27076g.remove(str));
        }
        return zB;
    }
}
