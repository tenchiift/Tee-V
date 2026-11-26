package n2;

import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.text.TextUtils;
import androidx.work.impl.background.systemalarm.SystemAlarmService;
import j$.util.Objects;
import java.util.ArrayList;
import java.util.concurrent.ScheduledExecutorService;
import k2.k;
import l2.j;
import u2.i;
import u2.l;
import u2.r;

/* JADX INFO: loaded from: classes.dex */
public final class e implements l2.a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final String f28591k = k.e("SystemAlarmDispatcher");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f28592a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w2.a f28593b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final r f28594c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final l2.c f28595d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f28596e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final n2.b f28597f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Handler f28598g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f28599h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Intent f28600i;
    public SystemAlarmService j;

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            e eVar;
            c cVar;
            synchronized (e.this.f28599h) {
                e eVar2 = e.this;
                eVar2.f28600i = (Intent) eVar2.f28599h.get(0);
            }
            Intent intent = e.this.f28600i;
            if (intent != null) {
                String action = intent.getAction();
                int intExtra = e.this.f28600i.getIntExtra("KEY_START_ID", 0);
                k kVarC = k.c();
                String str = e.f28591k;
                String.format("Processing command %s, %s", e.this.f28600i, Integer.valueOf(intExtra));
                kVarC.a(new Throwable[0]);
                PowerManager.WakeLock wakeLockA = l.a(e.this.f28592a, action + " (" + intExtra + ")");
                try {
                    k kVarC2 = k.c();
                    Objects.toString(wakeLockA);
                    kVarC2.a(new Throwable[0]);
                    wakeLockA.acquire();
                    e eVar3 = e.this;
                    eVar3.f28597f.e(intExtra, eVar3.f28600i, eVar3);
                    k kVarC3 = k.c();
                    wakeLockA.toString();
                    kVarC3.a(new Throwable[0]);
                    wakeLockA.release();
                    eVar = e.this;
                    cVar = new c(eVar);
                } catch (Throwable th2) {
                    try {
                        k.c().b(e.f28591k, "Unexpected error in onHandleIntent", th2);
                        k kVarC4 = k.c();
                        Objects.toString(wakeLockA);
                        kVarC4.a(new Throwable[0]);
                        wakeLockA.release();
                        eVar = e.this;
                        cVar = new c(eVar);
                    } catch (Throwable th3) {
                        k kVarC5 = k.c();
                        String str2 = e.f28591k;
                        Objects.toString(wakeLockA);
                        kVarC5.a(new Throwable[0]);
                        wakeLockA.release();
                        e eVar4 = e.this;
                        eVar4.f(new c(eVar4));
                        throw th3;
                    }
                }
                eVar.f(cVar);
            }
        }
    }

    public static class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final e f28602a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Intent f28603b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f28604c;

        public b(int i10, Intent intent, e eVar) {
            this.f28602a = eVar;
            this.f28603b = intent;
            this.f28604c = i10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            Intent intent = this.f28603b;
            this.f28602a.a(this.f28604c, intent);
        }
    }

    public static class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final e f28605a;

        public c(e eVar) {
            this.f28605a = eVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            e eVar = this.f28605a;
            k kVarC = k.c();
            String str = e.f28591k;
            kVarC.a(new Throwable[0]);
            eVar.b();
            synchronized (eVar.f28599h) {
                try {
                    if (eVar.f28600i != null) {
                        k kVarC2 = k.c();
                        String.format("Removing command %s", eVar.f28600i);
                        kVarC2.a(new Throwable[0]);
                        if (!((Intent) eVar.f28599h.remove(0)).equals(eVar.f28600i)) {
                            throw new IllegalStateException("Dequeue-d command is not the first.");
                        }
                        eVar.f28600i = null;
                    }
                    i iVar = ((w2.b) eVar.f28593b).f36080a;
                    if (!eVar.f28597f.c() && eVar.f28599h.isEmpty() && !iVar.a()) {
                        k.c().a(new Throwable[0]);
                        SystemAlarmService systemAlarmService = eVar.j;
                        if (systemAlarmService != null) {
                            systemAlarmService.a();
                        }
                    } else if (!eVar.f28599h.isEmpty()) {
                        eVar.g();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public e(SystemAlarmService systemAlarmService) {
        Context applicationContext = systemAlarmService.getApplicationContext();
        this.f28592a = applicationContext;
        this.f28597f = new n2.b(applicationContext);
        this.f28594c = new r();
        j jVarC = j.c(systemAlarmService);
        this.f28596e = jVarC;
        l2.c cVar = jVarC.f27101f;
        this.f28595d = cVar;
        this.f28593b = jVarC.f27099d;
        cVar.a(this);
        this.f28599h = new ArrayList();
        this.f28600i = null;
        this.f28598g = new Handler(Looper.getMainLooper());
    }

    public final void a(int i10, Intent intent) {
        k kVarC = k.c();
        String str = f28591k;
        String.format("Adding command %s (%s)", intent, Integer.valueOf(i10));
        kVarC.a(new Throwable[0]);
        b();
        String action = intent.getAction();
        if (TextUtils.isEmpty(action)) {
            k.c().f(str, "Unknown command. Ignoring", new Throwable[0]);
            return;
        }
        if ("ACTION_CONSTRAINTS_CHANGED".equals(action) && c()) {
            return;
        }
        intent.putExtra("KEY_START_ID", i10);
        synchronized (this.f28599h) {
            try {
                boolean zIsEmpty = this.f28599h.isEmpty();
                this.f28599h.add(intent);
                if (zIsEmpty) {
                    g();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void b() {
        if (this.f28598g.getLooper().getThread() != Thread.currentThread()) {
            throw new IllegalStateException("Needs to be invoked on the main thread.");
        }
    }

    public final boolean c() {
        b();
        synchronized (this.f28599h) {
            try {
                ArrayList arrayList = this.f28599h;
                int size = arrayList.size();
                int i10 = 0;
                while (true) {
                    if (i10 >= size) {
                        return false;
                    }
                    Object obj = arrayList.get(i10);
                    i10++;
                    if ("ACTION_CONSTRAINTS_CHANGED".equals(((Intent) obj).getAction())) {
                        return true;
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // l2.a
    public final void d(String str, boolean z10) {
        String str2 = n2.b.f28575d;
        Intent intent = new Intent(this.f28592a, (Class<?>) SystemAlarmService.class);
        intent.setAction("ACTION_EXECUTION_COMPLETED");
        intent.putExtra("KEY_WORKSPEC_ID", str);
        intent.putExtra("KEY_NEEDS_RESCHEDULE", z10);
        f(new b(0, intent, this));
    }

    public final void e() {
        k.c().a(new Throwable[0]);
        this.f28595d.f(this);
        ScheduledExecutorService scheduledExecutorService = this.f28594c.f34610a;
        if (!scheduledExecutorService.isShutdown()) {
            scheduledExecutorService.shutdownNow();
        }
        this.j = null;
    }

    public final void f(Runnable runnable) {
        this.f28598g.post(runnable);
    }

    public final void g() {
        b();
        PowerManager.WakeLock wakeLockA = l.a(this.f28592a, "ProcessCommand");
        try {
            wakeLockA.acquire();
            this.f28596e.f27099d.a(new a());
        } finally {
            wakeLockA.release();
        }
    }
}
