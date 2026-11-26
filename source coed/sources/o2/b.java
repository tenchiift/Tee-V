package o2;

import android.app.job.JobInfo;
import android.app.job.JobScheduler;
import android.content.ComponentName;
import android.content.Context;
import android.os.Build;
import android.os.PersistableBundle;
import androidx.work.impl.WorkDatabase;
import androidx.work.impl.background.systemjob.SystemJobService;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import k2.k;
import k2.o;
import l2.d;
import l2.j;
import t2.p;
import t2.z;
import u2.e;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f29258e = k.e("SystemJobScheduler");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f29259a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final JobScheduler f29260b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final j f29261c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final a f29262d;

    public b(Context context, j jVar) {
        JobScheduler jobScheduler = (JobScheduler) context.getSystemService("jobscheduler");
        a aVar = new a(context);
        this.f29259a = context;
        this.f29261c = jVar;
        this.f29260b = jobScheduler;
        this.f29262d = aVar;
    }

    public static void b(JobScheduler jobScheduler, int i10) {
        try {
            jobScheduler.cancel(i10);
        } catch (Throwable th2) {
            k.c().b(f29258e, String.format(Locale.getDefault(), "Exception while trying to cancel job (%d)", Integer.valueOf(i10)), th2);
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0031  */
    public static ArrayList d(Context context, JobScheduler jobScheduler, String str) {
        String string;
        ArrayList arrayListE = e(context, jobScheduler);
        if (arrayListE == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList(2);
        int size = arrayListE.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayListE.get(i10);
            i10++;
            JobInfo jobInfo = (JobInfo) obj;
            PersistableBundle extras = jobInfo.getExtras();
            if (extras != null) {
                try {
                    if (extras.containsKey("EXTRA_WORK_SPEC_ID")) {
                        string = extras.getString("EXTRA_WORK_SPEC_ID");
                    } else {
                        string = null;
                    }
                } catch (NullPointerException unused) {
                }
            } else {
                string = null;
            }
            if (str.equals(string)) {
                arrayList.add(Integer.valueOf(jobInfo.getId()));
            }
        }
        return arrayList;
    }

    public static ArrayList e(Context context, JobScheduler jobScheduler) {
        List<JobInfo> allPendingJobs;
        try {
            allPendingJobs = jobScheduler.getAllPendingJobs();
        } catch (Throwable th2) {
            k.c().b(f29258e, "getAllPendingJobs() is not reliable on this device.", th2);
            allPendingJobs = null;
        }
        if (allPendingJobs == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList(allPendingJobs.size());
        ComponentName componentName = new ComponentName(context, (Class<?>) SystemJobService.class);
        for (JobInfo jobInfo : allPendingJobs) {
            if (componentName.equals(jobInfo.getService())) {
                arrayList.add(jobInfo);
            }
        }
        return arrayList;
    }

    @Override // l2.d
    public final void a(String str) {
        Context context = this.f29259a;
        JobScheduler jobScheduler = this.f29260b;
        ArrayList arrayListD = d(context, jobScheduler, str);
        if (arrayListD == null || arrayListD.isEmpty()) {
            return;
        }
        int size = arrayListD.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayListD.get(i10);
            i10++;
            b(jobScheduler, ((Integer) obj).intValue());
        }
        this.f29261c.f27098c.k().c(str);
    }

    @Override // l2.d
    public final boolean c() {
        return true;
    }

    @Override // l2.d
    public final void f(p... pVarArr) {
        int iB;
        ArrayList arrayListD;
        int iB2;
        j jVar = this.f29261c;
        WorkDatabase workDatabase = jVar.f27098c;
        e eVar = new e(workDatabase);
        for (p pVar : pVarArr) {
            workDatabase.c();
            try {
                p pVarH = ((z) workDatabase.n()).h(pVar.f34066a);
                String str = f29258e;
                if (pVarH == null) {
                    k.c().f(str, "Skipping scheduling " + pVar.f34066a + " because it's no longer in the DB", new Throwable[0]);
                    workDatabase.h();
                } else if (pVarH.f34067b != k2.p.f26188a) {
                    k.c().f(str, "Skipping scheduling " + pVar.f34066a + " because it is no longer enqueued", new Throwable[0]);
                    workDatabase.h();
                } else {
                    t2.e eVarA = workDatabase.k().a(pVar.f34066a);
                    if (eVarA != null) {
                        iB = eVarA.f34055b;
                    } else {
                        jVar.f27097b.getClass();
                        iB = eVar.b(jVar.f27097b.f4270g);
                    }
                    if (eVarA == null) {
                        jVar.f27098c.k().b(new t2.e(pVar.f34066a, iB));
                    }
                    g(pVar, iB);
                    if (Build.VERSION.SDK_INT == 23 && (arrayListD = d(this.f29259a, this.f29260b, pVar.f34066a)) != null) {
                        int iIndexOf = arrayListD.indexOf(Integer.valueOf(iB));
                        if (iIndexOf >= 0) {
                            arrayListD.remove(iIndexOf);
                        }
                        if (arrayListD.isEmpty()) {
                            jVar.f27097b.getClass();
                            iB2 = eVar.b(jVar.f27097b.f4270g);
                        } else {
                            iB2 = ((Integer) arrayListD.get(0)).intValue();
                        }
                        g(pVar, iB2);
                    }
                    workDatabase.h();
                }
                workDatabase.f();
            } catch (Throwable th2) {
                workDatabase.f();
                throw th2;
            }
        }
    }

    public final void g(p pVar, int i10) {
        JobScheduler jobScheduler = this.f29260b;
        JobInfo jobInfoA = this.f29262d.a(pVar, i10);
        k kVarC = k.c();
        String str = f29258e;
        kVarC.a(new Throwable[0]);
        try {
            if (jobScheduler.schedule(jobInfoA) == 0) {
                k.c().f(str, "Unable to schedule work ID " + pVar.f34066a, new Throwable[0]);
                if (pVar.f34081q && pVar.f34082r == o.f26185a) {
                    pVar.f34081q = false;
                    k.c().a(new Throwable[0]);
                    g(pVar, i10);
                }
            }
        } catch (IllegalStateException e10) {
            ArrayList arrayListE = e(this.f29259a, jobScheduler);
            int size = arrayListE != null ? arrayListE.size() : 0;
            Locale locale = Locale.getDefault();
            Integer numValueOf = Integer.valueOf(size);
            j jVar = this.f29261c;
            Integer numValueOf2 = Integer.valueOf(((z) jVar.f27098c.n()).e().size());
            int i11 = jVar.f27097b.f4271h;
            if (Build.VERSION.SDK_INT == 23) {
                i11 /= 2;
            }
            String str2 = String.format(locale, "JobScheduler 100 job limit exceeded.  We count %d WorkManager jobs in JobScheduler; we have %d tracked jobs in our DB; our Configuration limit is %d.", numValueOf, numValueOf2, Integer.valueOf(i11));
            k.c().b(str, str2, new Throwable[0]);
            throw new IllegalStateException(str2, e10);
        } catch (Throwable th2) {
            k.c().b(str, "Unable to schedule " + pVar, th2);
        }
    }
}
