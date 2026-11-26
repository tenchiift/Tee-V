package c5;

import android.os.Looper;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes.dex */
public final class h1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f5015a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f5016b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d7.b f5017c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f5018d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f5019e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Looper f5020f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f5021g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f5022h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f5023i;

    public interface a {
    }

    public interface b {
        void handleMessage(int i10, Object obj) throws m;
    }

    public h1(a aVar, b bVar, q1 q1Var, int i10, d7.b bVar2, Looper looper) {
        this.f5016b = aVar;
        this.f5015a = bVar;
        this.f5020f = looper;
        this.f5017c = bVar2;
    }

    public final synchronized void a(long j) throws InterruptedException, TimeoutException {
        boolean z10;
        d7.a.d(this.f5021g);
        d7.a.d(this.f5020f.getThread() != Thread.currentThread());
        long jC = this.f5017c.c() + j;
        while (true) {
            z10 = this.f5023i;
            if (z10 || j <= 0) {
                break;
            }
            this.f5017c.getClass();
            wait(j);
            j = jC - this.f5017c.c();
        }
        if (!z10) {
            throw new TimeoutException("Message delivery timed out.");
        }
    }

    public final synchronized void b(boolean z10) {
        this.f5022h = z10 | this.f5022h;
        this.f5023i = true;
        notifyAll();
    }

    public final void c() {
        d7.a.d(!this.f5021g);
        this.f5021g = true;
        m0 m0Var = (m0) this.f5016b;
        synchronized (m0Var) {
            if (!m0Var.f5121y && m0Var.f5106h.isAlive()) {
                m0Var.f5105g.d(14, this).b();
                return;
            }
            d7.p.f("ExoPlayerImplInternal", "Ignoring messages sent after release.");
            b(false);
        }
    }
}
