package androidx.work.impl.background.systemjob;

import android.app.Application;
import android.app.job.JobParameters;
import android.app.job.JobService;
import android.os.Build;
import android.os.PersistableBundle;
import android.text.TextUtils;
import androidx.work.WorkerParameters;
import java.util.Arrays;
import java.util.HashMap;
import k2.k;
import l2.a;
import l2.j;

/* JADX INFO: loaded from: classes.dex */
public class SystemJobService extends JobService implements a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f4304c = k.e("SystemJobService");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public j f4305a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f4306b = new HashMap();

    @Override // l2.a
    public final void d(String str, boolean z10) {
        JobParameters jobParameters;
        k.c().a(new Throwable[0]);
        synchronized (this.f4306b) {
            jobParameters = (JobParameters) this.f4306b.remove(str);
        }
        if (jobParameters != null) {
            jobFinished(jobParameters, z10);
        }
    }

    @Override // android.app.Service
    public final void onCreate() {
        super.onCreate();
        try {
            j jVarC = j.c(getApplicationContext());
            this.f4305a = jVarC;
            jVarC.f27101f.a(this);
        } catch (IllegalStateException unused) {
            if (!Application.class.equals(getApplication().getClass())) {
                throw new IllegalStateException("WorkManager needs to be initialized via a ContentProvider#onCreate() or an Application#onCreate().");
            }
            k.c().f(f4304c, "Could not find WorkManager instance; this may be because an auto-backup is in progress. Ignoring JobScheduler commands for now. Please make sure that you are initializing WorkManager if you have manually disabled WorkManagerInitializer.", new Throwable[0]);
        }
    }

    @Override // android.app.Service
    public final void onDestroy() {
        super.onDestroy();
        j jVar = this.f4305a;
        if (jVar != null) {
            jVar.f27101f.f(this);
        }
    }

    @Override // android.app.job.JobService
    public final boolean onStartJob(JobParameters jobParameters) {
        String string;
        if (this.f4305a == null) {
            k.c().a(new Throwable[0]);
            jobFinished(jobParameters, true);
            return false;
        }
        WorkerParameters.a aVar = null;
        try {
            PersistableBundle extras = jobParameters.getExtras();
            string = (extras == null || !extras.containsKey("EXTRA_WORK_SPEC_ID")) ? null : extras.getString("EXTRA_WORK_SPEC_ID");
        } catch (NullPointerException unused) {
        }
        if (TextUtils.isEmpty(string)) {
            k.c().b(f4304c, "WorkSpec id not found!", new Throwable[0]);
            return false;
        }
        synchronized (this.f4306b) {
            try {
                if (this.f4306b.containsKey(string)) {
                    k.c().a(new Throwable[0]);
                    return false;
                }
                k.c().a(new Throwable[0]);
                this.f4306b.put(string, jobParameters);
                int i10 = Build.VERSION.SDK_INT;
                if (i10 >= 24) {
                    aVar = new WorkerParameters.a();
                    if (jobParameters.getTriggeredContentUris() != null) {
                        aVar.f4262b = Arrays.asList(jobParameters.getTriggeredContentUris());
                    }
                    if (jobParameters.getTriggeredContentAuthorities() != null) {
                        aVar.f4261a = Arrays.asList(jobParameters.getTriggeredContentAuthorities());
                    }
                    if (i10 >= 28) {
                        aVar.f4263c = jobParameters.getNetwork();
                    }
                }
                this.f4305a.g(string, aVar);
                return true;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // android.app.job.JobService
    public final boolean onStopJob(JobParameters jobParameters) {
        String string;
        if (this.f4305a == null) {
            k.c().a(new Throwable[0]);
            return true;
        }
        try {
            PersistableBundle extras = jobParameters.getExtras();
            string = (extras == null || !extras.containsKey("EXTRA_WORK_SPEC_ID")) ? null : extras.getString("EXTRA_WORK_SPEC_ID");
        } catch (NullPointerException unused) {
        }
        if (TextUtils.isEmpty(string)) {
            k.c().b(f4304c, "WorkSpec id not found!", new Throwable[0]);
            return false;
        }
        k.c().a(new Throwable[0]);
        synchronized (this.f4306b) {
            this.f4306b.remove(string);
        }
        this.f4305a.h(string);
        return !this.f4305a.f27101f.c(string);
    }
}
