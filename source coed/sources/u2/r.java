package u2;

import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.util.HashMap;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ScheduledExecutorService f34610a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f34611b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f34612c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f34613d;

    public class a implements ThreadFactory {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f34614a;

        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            Thread threadNewThread = Executors.defaultThreadFactory().newThread(runnable);
            threadNewThread.setName("WorkManager-WorkTimer-thread-" + this.f34614a);
            this.f34614a = this.f34614a + 1;
            return threadNewThread;
        }
    }

    public interface b {
        void a(String str);
    }

    public static class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final r f34615a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f34616b;

        public c(r rVar, String str) {
            this.f34615a = rVar;
            this.f34616b = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            synchronized (this.f34615a.f34613d) {
                try {
                    if (((c) this.f34615a.f34611b.remove(this.f34616b)) != null) {
                        b bVar = (b) this.f34615a.f34612c.remove(this.f34616b);
                        if (bVar != null) {
                            bVar.a(this.f34616b);
                        }
                    } else {
                        k2.k.c().a(new Throwable[0]);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    static {
        k2.k.e("WorkTimer");
    }

    public r() {
        a aVar = new a();
        aVar.f34614a = 0;
        this.f34611b = new HashMap();
        this.f34612c = new HashMap();
        this.f34613d = new Object();
        this.f34610a = Executors.newSingleThreadScheduledExecutor(aVar);
    }

    public final void a(String str, n2.d dVar) {
        synchronized (this.f34613d) {
            k2.k.c().a(new Throwable[0]);
            b(str);
            c cVar = new c(this, str);
            this.f34611b.put(str, cVar);
            this.f34612c.put(str, dVar);
            this.f34610a.schedule(cVar, ct.f14581l, TimeUnit.MILLISECONDS);
        }
    }

    public final void b(String str) {
        synchronized (this.f34613d) {
            try {
                if (((c) this.f34611b.remove(str)) != null) {
                    k2.k.c().a(new Throwable[0]);
                    this.f34612c.remove(str);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
