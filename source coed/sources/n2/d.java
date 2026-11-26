package n2;

import android.content.Context;
import android.content.Intent;
import android.os.PowerManager;
import androidx.work.impl.background.systemalarm.SystemAlarmService;
import j$.util.Objects;
import java.util.Collections;
import java.util.List;
import k2.k;
import t2.p;
import t2.z;
import u2.l;
import u2.r;

/* JADX INFO: loaded from: classes.dex */
public final class d implements p2.c, l2.a, r.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f28582a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f28583b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f28584c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final e f28585d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final p2.d f28586e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public PowerManager.WakeLock f28589h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f28590i = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f28588g = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Object f28587f = new Object();

    static {
        k.e("DelayMetCommandHandler");
    }

    public d(Context context, int i10, String str, e eVar) {
        this.f28582a = context;
        this.f28583b = i10;
        this.f28585d = eVar;
        this.f28584c = str;
        this.f28586e = new p2.d(context, eVar.f28593b, this);
    }

    @Override // u2.r.b
    public final void a(String str) {
        k.c().a(new Throwable[0]);
        g();
    }

    @Override // p2.c
    public final void b(List<String> list) {
        g();
    }

    public final void c() {
        synchronized (this.f28587f) {
            try {
                this.f28586e.d();
                this.f28585d.f28594c.b(this.f28584c);
                PowerManager.WakeLock wakeLock = this.f28589h;
                if (wakeLock != null && wakeLock.isHeld()) {
                    k kVarC = k.c();
                    Objects.toString(this.f28589h);
                    kVarC.a(new Throwable[0]);
                    this.f28589h.release();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // l2.a
    public final void d(String str, boolean z10) {
        k.c().a(new Throwable[0]);
        c();
        int i10 = this.f28583b;
        e eVar = this.f28585d;
        Context context = this.f28582a;
        if (z10) {
            eVar.f(new e.b(i10, b.b(context, this.f28584c), eVar));
        }
        if (this.f28590i) {
            Intent intent = new Intent(context, (Class<?>) SystemAlarmService.class);
            intent.setAction("ACTION_CONSTRAINTS_CHANGED");
            eVar.f(new e.b(i10, intent, eVar));
        }
    }

    @Override // p2.c
    public final void e(List<String> list) {
        if (list.contains(this.f28584c)) {
            synchronized (this.f28587f) {
                try {
                    if (this.f28588g == 0) {
                        this.f28588g = 1;
                        k.c().a(new Throwable[0]);
                        if (this.f28585d.f28595d.h(this.f28584c, null)) {
                            this.f28585d.f28594c.a(this.f28584c, this);
                        } else {
                            c();
                        }
                    } else {
                        k.c().a(new Throwable[0]);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public final void f() {
        StringBuilder sb2 = new StringBuilder();
        String str = this.f28584c;
        sb2.append(str);
        sb2.append(" (");
        sb2.append(this.f28583b);
        sb2.append(")");
        this.f28589h = l.a(this.f28582a, sb2.toString());
        k kVarC = k.c();
        Objects.toString(this.f28589h);
        kVarC.a(new Throwable[0]);
        this.f28589h.acquire();
        p pVarH = ((z) this.f28585d.f28596e.f27098c.n()).h(str);
        if (pVarH == null) {
            g();
            return;
        }
        boolean zB = pVarH.b();
        this.f28590i = zB;
        if (zB) {
            this.f28586e.c(Collections.singletonList(pVarH));
        } else {
            k.c().a(new Throwable[0]);
            e(Collections.singletonList(str));
        }
    }

    public final void g() {
        synchronized (this.f28587f) {
            try {
                if (this.f28588g < 2) {
                    this.f28588g = 2;
                    k.c().a(new Throwable[0]);
                    Context context = this.f28582a;
                    String str = this.f28584c;
                    Intent intent = new Intent(context, (Class<?>) SystemAlarmService.class);
                    intent.setAction("ACTION_STOP_WORK");
                    intent.putExtra("KEY_WORKSPEC_ID", str);
                    e eVar = this.f28585d;
                    eVar.f(new e.b(this.f28583b, intent, eVar));
                    if (this.f28585d.f28595d.e(this.f28584c)) {
                        k.c().a(new Throwable[0]);
                        Intent intentB = b.b(this.f28582a, this.f28584c);
                        e eVar2 = this.f28585d;
                        eVar2.f(new e.b(this.f28583b, intentB, eVar2));
                    } else {
                        k.c().a(new Throwable[0]);
                    }
                } else {
                    k.c().a(new Throwable[0]);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
