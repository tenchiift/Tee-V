package com.google.android.exoplayer2.scheduler;

import a9.b;
import android.app.job.JobParameters;
import android.app.job.JobService;
import android.content.Intent;
import android.os.PersistableBundle;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class PlatformScheduler$PlatformSchedulerService extends JobService {
    @Override // android.app.job.JobService
    public final boolean onStartJob(JobParameters jobParameters) {
        PersistableBundle extras = jobParameters.getExtras();
        int iA = new Requirements(extras.getInt("requirements")).a(this);
        if (iA != 0) {
            b.e(iA, "Requirements not met: ", "PlatformScheduler");
            jobFinished(jobParameters, true);
            return false;
        }
        String string = extras.getString("service_action");
        string.getClass();
        String string2 = extras.getString("service_package");
        string2.getClass();
        j0.N(this, new Intent(string).setPackage(string2));
        return false;
    }

    @Override // android.app.job.JobService
    public final boolean onStopJob(JobParameters jobParameters) {
        return false;
    }
}
