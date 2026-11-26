package s2;

import android.app.Notification;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.text.TextUtils;
import androidx.work.impl.foreground.SystemForegroundService;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import k2.g;
import k2.k;
import l2.j;
import t2.p;

/* JADX INFO: loaded from: classes.dex */
public final class c implements p2.c, l2.a {
    public static final String j = k.e("SystemFgDispatcher");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f32350a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w2.a f32351b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f32352c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f32353d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedHashMap f32354e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final HashMap f32355f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final HashSet f32356g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final p2.d f32357h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public SystemForegroundService f32358i;

    public c(Context context) {
        j jVarC = j.c(context);
        this.f32350a = jVarC;
        w2.b bVar = jVarC.f27099d;
        this.f32351b = bVar;
        this.f32353d = null;
        this.f32354e = new LinkedHashMap();
        this.f32356g = new HashSet();
        this.f32355f = new HashMap();
        this.f32357h = new p2.d(context, bVar, this);
        jVarC.f27101f.a(this);
    }

    public static Intent a(Context context, String str, g gVar) {
        Intent intent = new Intent(context, (Class<?>) SystemForegroundService.class);
        intent.setAction("ACTION_NOTIFY");
        intent.putExtra("KEY_NOTIFICATION_ID", gVar.f26167a);
        intent.putExtra("KEY_FOREGROUND_SERVICE_TYPE", gVar.f26168b);
        intent.putExtra("KEY_NOTIFICATION", gVar.f26169c);
        intent.putExtra("KEY_WORKSPEC_ID", str);
        return intent;
    }

    public static Intent c(Context context, String str, g gVar) {
        Intent intent = new Intent(context, (Class<?>) SystemForegroundService.class);
        intent.setAction("ACTION_START_FOREGROUND");
        intent.putExtra("KEY_WORKSPEC_ID", str);
        intent.putExtra("KEY_NOTIFICATION_ID", gVar.f26167a);
        intent.putExtra("KEY_FOREGROUND_SERVICE_TYPE", gVar.f26168b);
        intent.putExtra("KEY_NOTIFICATION", gVar.f26169c);
        intent.putExtra("KEY_WORKSPEC_ID", str);
        return intent;
    }

    @Override // p2.c
    public final void b(List<String> list) {
        if (list.isEmpty()) {
            return;
        }
        for (String str : list) {
            k.c().a(new Throwable[0]);
            j jVar = this.f32350a;
            jVar.f27099d.a(new u2.k(jVar, str, true));
        }
    }

    @Override // l2.a
    public final void d(String str, boolean z10) {
        Map.Entry entry;
        synchronized (this.f32352c) {
            try {
                p pVar = (p) this.f32355f.remove(str);
                if (pVar != null ? this.f32356g.remove(pVar) : false) {
                    this.f32357h.c(this.f32356g);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        g gVar = (g) this.f32354e.remove(str);
        if (str.equals(this.f32353d) && this.f32354e.size() > 0) {
            Iterator it = this.f32354e.entrySet().iterator();
            Object next = it.next();
            while (true) {
                entry = (Map.Entry) next;
                if (!it.hasNext()) {
                    break;
                } else {
                    next = it.next();
                }
            }
            this.f32353d = (String) entry.getKey();
            if (this.f32358i != null) {
                g gVar2 = (g) entry.getValue();
                SystemForegroundService systemForegroundService = this.f32358i;
                systemForegroundService.f4309b.post(new d(systemForegroundService, gVar2.f26167a, gVar2.f26169c, gVar2.f26168b));
                SystemForegroundService systemForegroundService2 = this.f32358i;
                systemForegroundService2.f4309b.post(new f(systemForegroundService2, gVar2.f26167a));
            }
        }
        SystemForegroundService systemForegroundService3 = this.f32358i;
        if (gVar == null || systemForegroundService3 == null) {
            return;
        }
        k.c().a(new Throwable[0]);
        systemForegroundService3.f4309b.post(new f(systemForegroundService3, gVar.f26167a));
    }

    @Override // p2.c
    public final void e(List<String> list) {
    }

    public final void f(Intent intent) {
        int i10 = 0;
        int intExtra = intent.getIntExtra("KEY_NOTIFICATION_ID", 0);
        int intExtra2 = intent.getIntExtra("KEY_FOREGROUND_SERVICE_TYPE", 0);
        String stringExtra = intent.getStringExtra("KEY_WORKSPEC_ID");
        Notification notification = (Notification) intent.getParcelableExtra("KEY_NOTIFICATION");
        k.c().a(new Throwable[0]);
        if (notification == null || this.f32358i == null) {
            return;
        }
        g gVar = new g(intExtra, notification, intExtra2);
        LinkedHashMap linkedHashMap = this.f32354e;
        linkedHashMap.put(stringExtra, gVar);
        if (TextUtils.isEmpty(this.f32353d)) {
            this.f32353d = stringExtra;
            SystemForegroundService systemForegroundService = this.f32358i;
            systemForegroundService.f4309b.post(new d(systemForegroundService, intExtra, notification, intExtra2));
            return;
        }
        SystemForegroundService systemForegroundService2 = this.f32358i;
        systemForegroundService2.f4309b.post(new e(systemForegroundService2, intExtra, notification));
        if (intExtra2 == 0 || Build.VERSION.SDK_INT < 29) {
            return;
        }
        Iterator it = linkedHashMap.entrySet().iterator();
        while (it.hasNext()) {
            i10 |= ((g) ((Map.Entry) it.next()).getValue()).f26168b;
        }
        g gVar2 = (g) linkedHashMap.get(this.f32353d);
        if (gVar2 != null) {
            SystemForegroundService systemForegroundService3 = this.f32358i;
            systemForegroundService3.f4309b.post(new d(systemForegroundService3, gVar2.f26167a, gVar2.f26169c, i10));
        }
    }

    public final void g() {
        this.f32358i = null;
        synchronized (this.f32352c) {
            this.f32357h.d();
        }
        this.f32350a.f27101f.f(this);
    }
}
