package androidx.core.app;

import android.app.Service;
import android.app.job.JobParameters;
import android.app.job.JobServiceEngine;
import android.app.job.JobWorkItem;
import android.content.ComponentName;
import android.content.Intent;
import android.os.AsyncTask;
import android.os.Build;
import android.os.IBinder;
import android.os.PowerManager;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public abstract class JobIntentService extends Service {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final HashMap<ComponentName, f> f2538f = new HashMap<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public e f2539a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public f f2540b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public a f2541c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2542d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList<c> f2543e;

    public final class a extends AsyncTask<Void, Void, Void> {
        public a() {
        }

        @Override // android.os.AsyncTask
        public final Void doInBackground(Void[] voidArr) {
            c cVarRemove;
            while (true) {
                JobIntentService jobIntentService = JobIntentService.this;
                e eVar = jobIntentService.f2539a;
                if (eVar != null) {
                    cVarRemove = eVar.b();
                } else {
                    synchronized (jobIntentService.f2543e) {
                        try {
                            cVarRemove = jobIntentService.f2543e.size() > 0 ? jobIntentService.f2543e.remove(0) : null;
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                }
                if (cVarRemove == null) {
                    return null;
                }
                JobIntentService jobIntentService2 = JobIntentService.this;
                cVarRemove.getIntent();
                jobIntentService2.b();
                cVarRemove.a();
            }
        }

        @Override // android.os.AsyncTask
        public final void onCancelled(Void r10) {
            JobIntentService.this.c();
        }

        @Override // android.os.AsyncTask
        public final void onPostExecute(Void r10) {
            JobIntentService.this.c();
        }
    }

    public static final class b extends f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final PowerManager.WakeLock f2545a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final PowerManager.WakeLock f2546b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f2547c;

        public b(JobIntentService jobIntentService, ComponentName componentName) {
            jobIntentService.getApplicationContext();
            PowerManager powerManager = (PowerManager) jobIntentService.getSystemService("power");
            PowerManager.WakeLock wakeLockNewWakeLock = powerManager.newWakeLock(1, componentName.getClassName() + ":launch");
            this.f2545a = wakeLockNewWakeLock;
            wakeLockNewWakeLock.setReferenceCounted(false);
            PowerManager.WakeLock wakeLockNewWakeLock2 = powerManager.newWakeLock(1, componentName.getClassName() + ":run");
            this.f2546b = wakeLockNewWakeLock2;
            wakeLockNewWakeLock2.setReferenceCounted(false);
        }

        @Override // androidx.core.app.JobIntentService.f
        public final void a() {
            synchronized (this) {
                try {
                    if (this.f2547c) {
                        this.f2547c = false;
                        this.f2546b.release();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // androidx.core.app.JobIntentService.f
        public final void b() {
            synchronized (this) {
                try {
                    if (!this.f2547c) {
                        this.f2547c = true;
                        this.f2546b.acquire(ct.f14581l);
                        this.f2545a.release();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // androidx.core.app.JobIntentService.f
        public final void c() {
            synchronized (this) {
            }
        }
    }

    public final class c implements d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Intent f2548a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f2549b;

        public c(Intent intent, int i10) {
            this.f2548a = intent;
            this.f2549b = i10;
        }

        @Override // androidx.core.app.JobIntentService.d
        public final void a() {
            JobIntentService.this.stopSelf(this.f2549b);
        }

        @Override // androidx.core.app.JobIntentService.d
        public final Intent getIntent() {
            return this.f2548a;
        }
    }

    public interface d {
        void a();

        Intent getIntent();
    }

    public static final class e extends JobServiceEngine {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final JobIntentService f2551a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Object f2552b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public JobParameters f2553c;

        public final class a implements d {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final JobWorkItem f2554a;

            public a(JobWorkItem jobWorkItem) {
                this.f2554a = jobWorkItem;
            }

            @Override // androidx.core.app.JobIntentService.d
            public final void a() {
                synchronized (e.this.f2552b) {
                    try {
                        JobParameters jobParameters = e.this.f2553c;
                        if (jobParameters != null) {
                            jobParameters.completeWork(this.f2554a);
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            }

            @Override // androidx.core.app.JobIntentService.d
            public final Intent getIntent() {
                return this.f2554a.getIntent();
            }
        }

        public e(JobIntentService jobIntentService) {
            super(jobIntentService);
            this.f2552b = new Object();
            this.f2551a = jobIntentService;
        }

        public final IBinder a() {
            return getBinder();
        }

        public final a b() {
            synchronized (this.f2552b) {
                try {
                    JobParameters jobParameters = this.f2553c;
                    if (jobParameters == null) {
                        return null;
                    }
                    JobWorkItem jobWorkItemDequeueWork = jobParameters.dequeueWork();
                    if (jobWorkItemDequeueWork == null) {
                        return null;
                    }
                    jobWorkItemDequeueWork.getIntent().setExtrasClassLoader(this.f2551a.getClassLoader());
                    return new a(jobWorkItemDequeueWork);
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // android.app.job.JobServiceEngine
        public final boolean onStartJob(JobParameters jobParameters) {
            this.f2553c = jobParameters;
            this.f2551a.a(false);
            return true;
        }

        @Override // android.app.job.JobServiceEngine
        public final boolean onStopJob(JobParameters jobParameters) {
            a aVar = this.f2551a.f2541c;
            if (aVar != null) {
                aVar.cancel(false);
            }
            synchronized (this.f2552b) {
                this.f2553c = null;
            }
            return true;
        }
    }

    public static abstract class f {
        public void a() {
        }

        public void b() {
        }

        public void c() {
        }
    }

    public JobIntentService() {
        if (Build.VERSION.SDK_INT >= 26) {
            this.f2543e = null;
        } else {
            this.f2543e = new ArrayList<>();
        }
    }

    public final void a(boolean z10) {
        if (this.f2541c == null) {
            this.f2541c = new a();
            f fVar = this.f2540b;
            if (fVar != null && z10) {
                fVar.b();
            }
            this.f2541c.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, new Void[0]);
        }
    }

    public abstract void b();

    public final void c() {
        ArrayList<c> arrayList = this.f2543e;
        if (arrayList != null) {
            synchronized (arrayList) {
                try {
                    this.f2541c = null;
                    ArrayList<c> arrayList2 = this.f2543e;
                    if (arrayList2 != null && arrayList2.size() > 0) {
                        a(false);
                    } else if (!this.f2542d) {
                        this.f2540b.a();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        e eVar = this.f2539a;
        if (eVar != null) {
            return eVar.a();
        }
        return null;
    }

    @Override // android.app.Service
    public final void onCreate() {
        super.onCreate();
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 26) {
            this.f2539a = new e(this);
            this.f2540b = null;
            return;
        }
        this.f2539a = null;
        ComponentName componentName = new ComponentName(this, getClass());
        HashMap<ComponentName, f> map = f2538f;
        f bVar = map.get(componentName);
        if (bVar == null) {
            if (i10 >= 26) {
                throw new IllegalArgumentException("Can't be here without a job id");
            }
            bVar = new b(this, componentName);
            map.put(componentName, bVar);
        }
        this.f2540b = bVar;
    }

    @Override // android.app.Service
    public final void onDestroy() {
        super.onDestroy();
        ArrayList<c> arrayList = this.f2543e;
        if (arrayList != null) {
            synchronized (arrayList) {
                this.f2542d = true;
                this.f2540b.a();
            }
        }
    }

    @Override // android.app.Service
    public final int onStartCommand(Intent intent, int i10, int i11) {
        if (this.f2543e == null) {
            return 2;
        }
        this.f2540b.c();
        synchronized (this.f2543e) {
            ArrayList<c> arrayList = this.f2543e;
            if (intent == null) {
                intent = new Intent();
            }
            arrayList.add(new c(intent, i11));
            a(true);
        }
        return 3;
    }
}
