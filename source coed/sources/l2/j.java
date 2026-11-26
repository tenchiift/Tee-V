package l2;

import android.app.ActivityManager;
import android.app.job.JobInfo;
import android.app.job.JobScheduler;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.os.Build;
import androidx.work.WorkerParameters;
import androidx.work.impl.WorkDatabase;
import androidx.work.impl.WorkDatabase_Impl;
import androidx.work.impl.background.systemalarm.SystemAlarmService;
import androidx.work.impl.background.systemjob.SystemJobService;
import androidx.work.impl.utils.ForceStopRunnable;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.Executor;
import k2.q;
import studio.scillarium.ottnavigator.R;
import t2.y;
import t2.z;

/* JADX INFO: loaded from: classes.dex */
public final class j extends q {
    public static j j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static j f27094k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final Object f27095l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f27096a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final androidx.work.a f27097b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final WorkDatabase f27098c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final w2.b f27099d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List<d> f27100e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final c f27101f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final u2.g f27102g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f27103h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public BroadcastReceiver.PendingResult f27104i;

    static {
        k2.k.e("WorkManagerImpl");
        j = null;
        f27094k = null;
        f27095l = new Object();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v11 */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v6, types: [boolean] */
    /* JADX WARN: Type inference failed for: r7v8 */
    /* JADX WARN: Type inference failed for: r7v9 */
    public j(Context context, androidx.work.a aVar, w2.b bVar) {
        v1.g.a aVar2;
        Executor executor;
        String str;
        ?? r10;
        int i10;
        d fVar;
        boolean z10 = context.getResources().getBoolean(R.bool.workmanager_test_configuration);
        Context applicationContext = context.getApplicationContext();
        u2.i iVar = bVar.f36080a;
        int i11 = WorkDatabase.f4276k;
        if (z10) {
            aVar2 = new v1.g.a(applicationContext, null);
            aVar2.f34937g = true;
        } else {
            String str2 = i.f27092a;
            v1.g.a aVar3 = new v1.g.a(applicationContext, "androidx.work.workdb");
            aVar3.f34936f = new g(applicationContext);
            aVar2 = aVar3;
        }
        aVar2.f34934d = iVar;
        h hVar = new h();
        if (aVar2.f34933c == null) {
            aVar2.f34933c = new ArrayList<>();
        }
        aVar2.f34933c.add(hVar);
        aVar2.a(androidx.work.impl.a.f4286a);
        aVar2.a(new androidx.work.impl.a.h(applicationContext, 2, 3));
        aVar2.a(androidx.work.impl.a.f4287b);
        aVar2.a(androidx.work.impl.a.f4288c);
        aVar2.a(new androidx.work.impl.a.h(applicationContext, 5, 6));
        aVar2.a(androidx.work.impl.a.f4289d);
        aVar2.a(androidx.work.impl.a.f4290e);
        aVar2.a(androidx.work.impl.a.f4291f);
        aVar2.a(new androidx.work.impl.a.i(applicationContext));
        aVar2.a(new androidx.work.impl.a.h(applicationContext, 10, 11));
        aVar2.a(androidx.work.impl.a.f4292g);
        aVar2.f34938h = false;
        aVar2.f34939i = true;
        v1.g.c cVar = v1.g.c.f34942b;
        Context context2 = aVar2.f34932b;
        if (context2 == null) {
            throw new IllegalArgumentException("Cannot provide null context for the database.");
        }
        Executor executor2 = aVar2.f34934d;
        if (executor2 == null && aVar2.f34935e == null) {
            o.a aVar4 = o.b.f29249c;
            aVar2.f34935e = aVar4;
            aVar2.f34934d = aVar4;
        } else if (executor2 != null && aVar2.f34935e == null) {
            aVar2.f34935e = executor2;
        } else if (executor2 == null && (executor = aVar2.f34935e) != null) {
            aVar2.f34934d = executor;
        }
        if (aVar2.f34936f == null) {
            aVar2.f34936f = new a2.c();
        }
        String str3 = aVar2.f34931a;
        z1.b.c cVar2 = aVar2.f34936f;
        v1.g.d dVar = aVar2.j;
        ArrayList<v1.g.b> arrayList = aVar2.f34933c;
        boolean z11 = aVar2.f34937g;
        ActivityManager activityManager = (ActivityManager) context2.getSystemService("activity");
        v1.g.c cVar3 = (activityManager == null || activityManager.isLowRamDevice()) ? v1.g.c.f34941a : cVar;
        Executor executor3 = aVar2.f34934d;
        v1.a aVar5 = new v1.a(context2, str3, cVar2, dVar, arrayList, z11, cVar3, executor3, aVar2.f34935e, aVar2.f34938h, aVar2.f34939i);
        v1.g.c cVar4 = cVar3;
        String name = WorkDatabase.class.getPackage().getName();
        String canonicalName = WorkDatabase.class.getCanonicalName();
        String str4 = (name.isEmpty() ? canonicalName : canonicalName.substring(name.length() + 1)).replace('.', '_') + "_Impl";
        try {
            if (name.isEmpty()) {
                str = str4;
            } else {
                str = name + "." + str4;
            }
            v1.g gVar = (v1.g) Class.forName(str).newInstance();
            z1.b bVarE = gVar.e(aVar5);
            gVar.f34924c = bVarE;
            boolean z12 = cVar4 == cVar;
            bVarE.setWriteAheadLoggingEnabled(z12);
            gVar.f34928g = arrayList;
            gVar.f34923b = executor3;
            new ArrayDeque();
            gVar.f34926e = z11;
            gVar.f34927f = z12;
            WorkDatabase workDatabase = (WorkDatabase) gVar;
            Context applicationContext2 = context.getApplicationContext();
            k2.k.a aVar6 = new k2.k.a(aVar.f4269f);
            synchronized (k2.k.class) {
                k2.k.f26173a = aVar6;
            }
            int i12 = e.f27083a;
            if (Build.VERSION.SDK_INT >= 23) {
                fVar = new o2.b(applicationContext2, this);
                r10 = 1;
                u2.f.a(applicationContext2, SystemJobService.class, true);
                k2.k.c().a(new Throwable[0]);
                i10 = 0;
            } else {
                try {
                    fVar = (d) Class.forName("androidx.work.impl.background.gcm.GcmScheduler").getConstructor(Context.class).newInstance(applicationContext2);
                    k2.k.c().a(new Throwable[0]);
                    r10 = 1;
                    i10 = 0;
                } catch (Throwable th2) {
                    r10 = 1;
                    i10 = 0;
                    k2.k.c().a(th2);
                    fVar = null;
                }
                if (fVar == null) {
                    fVar = new n2.f(applicationContext2);
                    u2.f.a(applicationContext2, SystemAlarmService.class, r10);
                    k2.k.c().a(new Throwable[i10]);
                }
            }
            m2.b bVar2 = new m2.b(applicationContext2, aVar, bVar, this);
            d[] dVarArr = new d[2];
            dVarArr[i10] = fVar;
            dVarArr[r10] = bVar2;
            List<d> listAsList = Arrays.asList(dVarArr);
            c cVar5 = new c(context, aVar, bVar, workDatabase, listAsList);
            Context applicationContext3 = context.getApplicationContext();
            this.f27096a = applicationContext3;
            this.f27097b = aVar;
            this.f27099d = bVar;
            this.f27098c = workDatabase;
            this.f27100e = listAsList;
            this.f27101f = cVar5;
            this.f27102g = new u2.g(workDatabase);
            this.f27103h = false;
            if (Build.VERSION.SDK_INT >= 24 && applicationContext3.isDeviceProtectedStorage()) {
                throw new IllegalStateException("Cannot initialize WorkManager in direct boot mode");
            }
            this.f27099d.a(new ForceStopRunnable(applicationContext3, this));
        } catch (ClassNotFoundException unused) {
            throw new RuntimeException("cannot find implementation for " + WorkDatabase.class.getCanonicalName() + ". " + str4 + " does not exist");
        } catch (IllegalAccessException unused2) {
            throw new RuntimeException("Cannot access the constructor" + WorkDatabase.class.getCanonicalName());
        } catch (InstantiationException unused3) {
            throw new RuntimeException("Failed to create an instance of " + WorkDatabase.class.getCanonicalName());
        }
    }

    @Deprecated
    public static j b() {
        synchronized (f27095l) {
            try {
                j jVar = j;
                if (jVar != null) {
                    return jVar;
                }
                return f27094k;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static j c(Context context) {
        j jVarB;
        synchronized (f27095l) {
            try {
                jVarB = b();
                if (jVarB == null) {
                    Context applicationContext = context.getApplicationContext();
                    if (!(applicationContext instanceof androidx.work.a.b)) {
                        throw new IllegalStateException("WorkManager is not initialized properly.  You have explicitly disabled WorkManagerInitializer in your manifest, have not manually called WorkManager#initialize at this point, and your Application does not implement Configuration.Provider.");
                    }
                    d(applicationContext, ((androidx.work.a.b) applicationContext).a());
                    jVarB = c(applicationContext);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jVarB;
    }

    public static void d(Context context, androidx.work.a aVar) {
        synchronized (f27095l) {
            try {
                j jVar = j;
                if (jVar != null && f27094k != null) {
                    throw new IllegalStateException("WorkManager is already initialized.  Did you try to initialize it manually without disabling WorkManagerInitializer? See WorkManager#initialize(Context, Configuration) or the class level Javadoc for more information.");
                }
                if (jVar == null) {
                    Context applicationContext = context.getApplicationContext();
                    if (f27094k == null) {
                        f27094k = new j(applicationContext, aVar, new w2.b(aVar.f4265b));
                    }
                    j = f27094k;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void e() {
        synchronized (f27095l) {
            try {
                this.f27103h = true;
                BroadcastReceiver.PendingResult pendingResult = this.f27104i;
                if (pendingResult != null) {
                    pendingResult.finish();
                    this.f27104i = null;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void f() {
        ArrayList arrayListE;
        if (Build.VERSION.SDK_INT >= 23) {
            String str = o2.b.f29258e;
            Context context = this.f27096a;
            JobScheduler jobScheduler = (JobScheduler) context.getSystemService("jobscheduler");
            if (jobScheduler != null && (arrayListE = o2.b.e(context, jobScheduler)) != null && !arrayListE.isEmpty()) {
                int size = arrayListE.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj = arrayListE.get(i10);
                    i10++;
                    o2.b.b(jobScheduler, ((JobInfo) obj).getId());
                }
            }
        }
        WorkDatabase workDatabase = this.f27098c;
        z zVar = (z) workDatabase.n();
        WorkDatabase_Impl workDatabase_Impl = zVar.f34085a;
        workDatabase_Impl.b();
        y yVar = zVar.f34093i;
        a2.e eVarA = yVar.a();
        workDatabase_Impl.c();
        try {
            eVarA.f277b.executeUpdateDelete();
            workDatabase_Impl.h();
            workDatabase_Impl.f();
            yVar.c(eVarA);
            e.a(this.f27097b, workDatabase, this.f27100e);
        } catch (Throwable th2) {
            workDatabase_Impl.f();
            yVar.c(eVarA);
            throw th2;
        }
    }

    public final void g(String str, WorkerParameters.a aVar) {
        u2.j jVar = new u2.j();
        jVar.f34576a = this;
        jVar.f34577b = str;
        jVar.f34578c = aVar;
        this.f27099d.a(jVar);
    }

    public final void h(String str) {
        this.f27099d.a(new u2.k(this, str, false));
    }
}
