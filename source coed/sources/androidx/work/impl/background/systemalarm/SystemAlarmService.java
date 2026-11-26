package androidx.work.impl.background.systemalarm;

import android.content.Intent;
import android.os.PowerManager;
import androidx.lifecycle.LifecycleService;
import java.util.HashMap;
import java.util.WeakHashMap;
import k2.k;
import n2.e;
import u2.l;

/* JADX INFO: loaded from: classes.dex */
public class SystemAlarmService extends LifecycleService {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f4301d = k.e("SystemAlarmService");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public e f4302b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f4303c;

    public final void a() {
        this.f4303c = true;
        k.c().a(new Throwable[0]);
        String str = l.f34582a;
        HashMap map = new HashMap();
        WeakHashMap<PowerManager.WakeLock, String> weakHashMap = l.f34583b;
        synchronized (weakHashMap) {
            map.putAll(weakHashMap);
        }
        for (PowerManager.WakeLock wakeLock : map.keySet()) {
            if (wakeLock != null && wakeLock.isHeld()) {
                k.c().f(l.f34582a, String.format("WakeLock held for %s", map.get(wakeLock)), new Throwable[0]);
            }
        }
        stopSelf();
    }

    @Override // androidx.lifecycle.LifecycleService, android.app.Service
    public final void onCreate() {
        super.onCreate();
        e eVar = new e(this);
        this.f4302b = eVar;
        if (eVar.j != null) {
            k.c().b(e.f28591k, "A completion listener for SystemAlarmDispatcher already exists.", new Throwable[0]);
        } else {
            eVar.j = this;
        }
        this.f4303c = false;
    }

    @Override // androidx.lifecycle.LifecycleService, android.app.Service
    public final void onDestroy() {
        super.onDestroy();
        this.f4303c = true;
        this.f4302b.e();
    }

    @Override // android.app.Service
    public final int onStartCommand(Intent intent, int i10, int i11) {
        super.onStartCommand(intent, i10, i11);
        if (this.f4303c) {
            k.c().d(f4301d, "Re-initializing SystemAlarmDispatcher after a request to shut-down.", new Throwable[0]);
            this.f4302b.e();
            e eVar = new e(this);
            this.f4302b = eVar;
            if (eVar.j != null) {
                k.c().b(e.f28591k, "A completion listener for SystemAlarmDispatcher already exists.", new Throwable[0]);
            } else {
                eVar.j = this;
            }
            this.f4303c = false;
        }
        if (intent == null) {
            return 3;
        }
        this.f4302b.a(i11, intent);
        return 3;
    }
}
