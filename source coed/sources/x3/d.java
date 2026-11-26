package x3;

import android.app.job.JobInfo;
import android.app.job.JobScheduler;
import android.content.ComponentName;
import android.content.Context;
import android.os.PersistableBundle;
import android.util.Base64;
import com.google.android.datatransport.runtime.scheduling.jobscheduling.JobInfoSchedulerService;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import java.util.Set;
import java.util.zip.Adler32;

/* JADX INFO: loaded from: classes.dex */
public final class d implements m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f36628a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final y3.c f36629b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f f36630c;

    public d(Context context, y3.c cVar, f fVar) {
        this.f36628a = context;
        this.f36629b = cVar;
        this.f36630c = fVar;
    }

    @Override // x3.m
    public final void a(s3.i iVar, int i10) {
        boolean z10;
        Context context = this.f36628a;
        ComponentName componentName = new ComponentName(context, (Class<?>) JobInfoSchedulerService.class);
        JobScheduler jobScheduler = (JobScheduler) context.getSystemService("jobscheduler");
        Adler32 adler32 = new Adler32();
        adler32.update(context.getPackageName().getBytes(Charset.forName("UTF-8")));
        adler32.update(iVar.a().getBytes(Charset.forName("UTF-8")));
        adler32.update(ByteBuffer.allocate(4).putInt(b4.a.a(iVar.c())).array());
        if (iVar.b() != null) {
            adler32.update(iVar.b());
        }
        int value = (int) adler32.getValue();
        for (JobInfo jobInfo : jobScheduler.getAllPendingJobs()) {
            int i11 = jobInfo.getExtras().getInt("attemptNumber");
            if (jobInfo.getId() == value) {
                if (i11 < i10) {
                    break;
                }
                h3.k.b("JobInfoScheduler");
                String.format("Upload for context %s is already scheduled. Returning...", iVar);
                return;
            }
        }
        long jN = this.f36629b.N(iVar);
        JobInfo.Builder builder = new JobInfo.Builder(value, componentName);
        p3.c cVarC = iVar.c();
        f fVar = this.f36630c;
        builder.setMinimumLatency(fVar.b(cVarC, jN, i10));
        Set<f.b> setB = fVar.c().get(cVarC).b();
        if (setB.contains(f.b.f36633a)) {
            builder.setRequiredNetworkType(2);
            z10 = true;
        } else {
            z10 = true;
            builder.setRequiredNetworkType(1);
        }
        if (setB.contains(f.b.f36635c)) {
            builder.setRequiresCharging(z10);
        }
        if (setB.contains(f.b.f36634b)) {
            builder.setRequiresDeviceIdle(z10);
        }
        PersistableBundle persistableBundle = new PersistableBundle();
        persistableBundle.putInt("attemptNumber", i10);
        persistableBundle.putString("backendName", iVar.a());
        persistableBundle.putInt("priority", b4.a.a(iVar.c()));
        if (iVar.b() != null) {
            persistableBundle.putString("extras", Base64.encodeToString(iVar.b(), 0));
        }
        builder.setExtras(persistableBundle);
        Object[] objArr = {iVar, Integer.valueOf(value), Long.valueOf(fVar.b(iVar.c(), jN, i10)), Long.valueOf(jN), Integer.valueOf(i10)};
        h3.k.b("JobInfoScheduler");
        String.format("Scheduling upload for context %s with jobId=%d in %dms(Backend next call timestamp %d). Attempt %d", objArr);
        jobScheduler.schedule(builder.build());
    }
}
