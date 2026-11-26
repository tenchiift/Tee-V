package androidx.work;

import android.annotation.SuppressLint;
import android.content.Context;
import android.net.Network;
import android.net.Uri;
import androidx.annotation.Keep;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.Executor;
import k2.g;
import k2.t;
import u2.n;
import u2.o;
import u2.p;
import u2.q;
import v2.c;

/* JADX INFO: loaded from: classes.dex */
public abstract class ListenableWorker {
    private Context mAppContext;
    private boolean mRunInForeground;
    private volatile boolean mStopped;
    private boolean mUsed;
    private WorkerParameters mWorkerParams;

    public static abstract class a {

        /* JADX INFO: renamed from: androidx.work.ListenableWorker$a$a, reason: collision with other inner class name */
        public static final class C0042a extends a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final androidx.work.b f4248a = androidx.work.b.f4273c;

            public final boolean equals(Object obj) {
                if (this == obj) {
                    return true;
                }
                if (obj == null || C0042a.class != obj.getClass()) {
                    return false;
                }
                return this.f4248a.equals(((C0042a) obj).f4248a);
            }

            public final int hashCode() {
                return this.f4248a.hashCode() + (C0042a.class.getName().hashCode() * 31);
            }

            public final String toString() {
                return "Failure {mOutputData=" + this.f4248a + '}';
            }
        }

        public static final class b extends a {
            public final boolean equals(Object obj) {
                if (this == obj) {
                    return true;
                }
                return obj != null && b.class == obj.getClass();
            }

            public final int hashCode() {
                return b.class.getName().hashCode();
            }

            public final String toString() {
                return "Retry";
            }
        }

        public static final class c extends a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final androidx.work.b f4249a;

            public c() {
                this(androidx.work.b.f4273c);
            }

            public c(androidx.work.b bVar) {
                this.f4249a = bVar;
            }

            public final boolean equals(Object obj) {
                if (this == obj) {
                    return true;
                }
                if (obj == null || c.class != obj.getClass()) {
                    return false;
                }
                return this.f4249a.equals(((c) obj).f4249a);
            }

            public final int hashCode() {
                return this.f4249a.hashCode() + (c.class.getName().hashCode() * 31);
            }

            public final String toString() {
                return "Success {mOutputData=" + this.f4249a + '}';
            }
        }
    }

    @Keep
    @SuppressLint({"BanKeepAnnotation"})
    public ListenableWorker(Context context, WorkerParameters workerParameters) {
        if (context == null) {
            throw new IllegalArgumentException("Application Context is null");
        }
        if (workerParameters == null) {
            throw new IllegalArgumentException("WorkerParameters is null");
        }
        this.mAppContext = context;
        this.mWorkerParams = workerParameters;
    }

    public final Context getApplicationContext() {
        return this.mAppContext;
    }

    public Executor getBackgroundExecutor() {
        return this.mWorkerParams.f4257f;
    }

    public t9.a<g> getForegroundInfoAsync() {
        c cVar = new c();
        cVar.j(new IllegalStateException("Expedited WorkRequests require a ListenableWorker to provide an implementation for `getForegroundInfoAsync()`"));
        return cVar;
    }

    public final UUID getId() {
        return this.mWorkerParams.f4252a;
    }

    public final b getInputData() {
        return this.mWorkerParams.f4253b;
    }

    public final Network getNetwork() {
        return this.mWorkerParams.f4255d.f4263c;
    }

    public final int getRunAttemptCount() {
        return this.mWorkerParams.f4256e;
    }

    public final Set<String> getTags() {
        return this.mWorkerParams.f4254c;
    }

    public w2.a getTaskExecutor() {
        return this.mWorkerParams.f4258g;
    }

    public final List<String> getTriggeredContentAuthorities() {
        return this.mWorkerParams.f4255d.f4261a;
    }

    public final List<Uri> getTriggeredContentUris() {
        return this.mWorkerParams.f4255d.f4262b;
    }

    public t getWorkerFactory() {
        return this.mWorkerParams.f4259h;
    }

    public boolean isRunInForeground() {
        return this.mRunInForeground;
    }

    public final boolean isStopped() {
        return this.mStopped;
    }

    public final boolean isUsed() {
        return this.mUsed;
    }

    public void onStopped() {
    }

    public final t9.a<Void> setForegroundAsync(g gVar) {
        this.mRunInForeground = true;
        o oVar = this.mWorkerParams.j;
        Context applicationContext = getApplicationContext();
        UUID id2 = getId();
        oVar.getClass();
        c cVar = new c();
        ((w2.b) oVar.f34600a).a(new n(oVar, cVar, id2, gVar, applicationContext));
        return cVar;
    }

    public t9.a<Void> setProgressAsync(b bVar) {
        q qVar = this.mWorkerParams.f4260i;
        getApplicationContext();
        UUID id2 = getId();
        qVar.getClass();
        c cVar = new c();
        ((w2.b) qVar.f34609b).a(new p(qVar, id2, bVar, cVar));
        return cVar;
    }

    public void setRunInForeground(boolean z10) {
        this.mRunInForeground = z10;
    }

    public final void setUsed() {
        this.mUsed = true;
    }

    public abstract t9.a<a> startWork();

    public final void stop() {
        this.mStopped = true;
        onStopped();
    }
}
