package a5;

import android.os.Handler;
import android.os.SystemClock;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f361a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f362b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a4.b f363c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b5.p f364d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f365e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f366f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f367g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f368h;

    public j(Handler handler, c cVar) {
        a4.b bVar = new a4.b();
        this.f361a = handler;
        this.f362b = cVar;
        this.f363c = bVar;
        this.f364d = new b5.p();
        this.f367g = -1L;
    }

    public final synchronized long a() {
        return this.f367g;
    }

    public final synchronized void b(int i10) {
        this.f365e += (long) i10;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0056  */
    public final synchronized void c() throws Throwable {
        j jVar;
        try {
            try {
                a1.h.f(this.f368h > 0);
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                int i10 = (int) (jElapsedRealtime - this.f366f);
                if (i10 > 0) {
                    long j = this.f365e;
                    this.f364d.a((int) Math.sqrt(j), (8000 * j) / ((long) i10));
                    float fB = this.f364d.b();
                    long j10 = Float.isNaN(fB) ? -1L : (long) fB;
                    this.f367g = j10;
                    long j11 = this.f365e;
                    Handler handler = this.f361a;
                    if (handler == null || this.f362b == null) {
                        jVar = this;
                    } else {
                        jVar = this;
                        handler.post(new i(jVar, i10, j11, j10));
                    }
                } else {
                    jVar = this;
                }
                int i11 = jVar.f368h - 1;
                jVar.f368h = i11;
                if (i11 > 0) {
                    jVar.f366f = jElapsedRealtime;
                }
                jVar.f365e = 0L;
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            throw th;
        }
    }

    public final synchronized void d() {
        try {
            if (this.f368h == 0) {
                this.f363c.getClass();
                this.f366f = SystemClock.elapsedRealtime();
            }
            this.f368h++;
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
