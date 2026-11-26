package com.google.android.datatransport.runtime.scheduling.jobscheduling;

import android.app.job.JobParameters;
import android.app.job.JobService;
import android.util.Base64;
import b4.a;
import com.google.android.datatransport.runtime.scheduling.jobscheduling.JobInfoSchedulerService;
import p3.c;
import s3.k;
import x3.g;
import x3.j;

/* JADX INFO: loaded from: classes.dex */
public class JobInfoSchedulerService extends JobService {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int f9378a = 0;

    @Override // android.app.job.JobService
    public final boolean onStartJob(final JobParameters jobParameters) {
        String string = jobParameters.getExtras().getString("backendName");
        String string2 = jobParameters.getExtras().getString("extras");
        int i10 = jobParameters.getExtras().getInt("priority");
        int i11 = jobParameters.getExtras().getInt("attemptNumber");
        k.b(getApplicationContext());
        if (string == null) {
            throw new NullPointerException("Null backendName");
        }
        c cVarB = a.b(i10);
        byte[] bArrDecode = string2 != null ? Base64.decode(string2, 0) : null;
        j jVar = k.a().f32406d;
        jVar.f36653e.execute(new g(jVar, new s3.c(string, bArrDecode, cVarB), i11, new Runnable(this, jobParameters) { // from class: x3.e

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final JobInfoSchedulerService f36631a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final JobParameters f36632b;

            {
                this.f36631a = this;
                this.f36632b = jobParameters;
            }

            @Override // java.lang.Runnable
            public final void run() {
                int i12 = JobInfoSchedulerService.f9378a;
                this.f36631a.jobFinished(this.f36632b, false);
            }
        }));
        return true;
    }

    @Override // android.app.job.JobService
    public final boolean onStopJob(JobParameters jobParameters) {
        return true;
    }
}
