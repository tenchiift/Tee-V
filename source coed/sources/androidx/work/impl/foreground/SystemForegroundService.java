package androidx.work.impl.foreground;

import android.app.NotificationManager;
import android.content.Intent;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import androidx.lifecycle.LifecycleService;
import java.util.UUID;
import k2.k;
import l2.j;
import s2.c;
import u2.a;
import w2.b;

/* JADX INFO: loaded from: classes.dex */
public class SystemForegroundService extends LifecycleService {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f4308f = k.e("SystemFgService");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Handler f4309b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f4310c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public c f4311d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public NotificationManager f4312e;

    public final void a() {
        this.f4309b = new Handler(Looper.getMainLooper());
        this.f4312e = (NotificationManager) getApplicationContext().getSystemService("notification");
        c cVar = new c(getApplicationContext());
        this.f4311d = cVar;
        if (cVar.f32358i != null) {
            k.c().b(c.j, "A callback already exists.", new Throwable[0]);
        } else {
            cVar.f32358i = this;
        }
    }

    @Override // androidx.lifecycle.LifecycleService, android.app.Service
    public final void onCreate() {
        super.onCreate();
        a();
    }

    @Override // androidx.lifecycle.LifecycleService, android.app.Service
    public final void onDestroy() {
        super.onDestroy();
        this.f4311d.g();
    }

    @Override // android.app.Service
    public final int onStartCommand(Intent intent, int i10, int i11) {
        super.onStartCommand(intent, i10, i11);
        if (this.f4310c) {
            k.c().d(f4308f, "Re-initializing SystemForegroundService after a request to shut-down.", new Throwable[0]);
            this.f4311d.g();
            a();
            this.f4310c = false;
        }
        if (intent == null) {
            return 3;
        }
        c cVar = this.f4311d;
        j jVar = cVar.f32350a;
        String str = c.j;
        String action = intent.getAction();
        if ("ACTION_START_FOREGROUND".equals(action)) {
            k.c().d(str, String.format("Started foreground service %s", intent), new Throwable[0]);
            String stringExtra = intent.getStringExtra("KEY_WORKSPEC_ID");
            ((b) cVar.f32351b).a(new s2.b(cVar, jVar.f27098c, stringExtra));
            cVar.f(intent);
            return 3;
        }
        if ("ACTION_NOTIFY".equals(action)) {
            cVar.f(intent);
            return 3;
        }
        if ("ACTION_CANCEL_WORK".equals(action)) {
            k.c().d(str, String.format("Stopping foreground work for %s", intent), new Throwable[0]);
            String stringExtra2 = intent.getStringExtra("KEY_WORKSPEC_ID");
            if (stringExtra2 == null || TextUtils.isEmpty(stringExtra2)) {
                return 3;
            }
            UUID uuidFromString = UUID.fromString(stringExtra2);
            jVar.getClass();
            jVar.f27099d.a(new a(jVar, uuidFromString));
            return 3;
        }
        if (!"ACTION_STOP_FOREGROUND".equals(action)) {
            return 3;
        }
        k.c().d(str, "Stopping foreground service", new Throwable[0]);
        SystemForegroundService systemForegroundService = cVar.f32358i;
        if (systemForegroundService == null) {
            return 3;
        }
        systemForegroundService.f4310c = true;
        k.c().a(new Throwable[0]);
        if (Build.VERSION.SDK_INT >= 26) {
            systemForegroundService.stopForeground(true);
        }
        systemForegroundService.stopSelf();
        return 3;
    }
}
