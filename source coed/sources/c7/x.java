package c7;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import d7.j0;
import java.io.IOException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/* JADX INFO: loaded from: classes.dex */
public final class x implements y {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final b f5510d = new b(0, -9223372036854775807L);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final b f5511e = new b(2, -9223372036854775807L);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final b f5512f = new b(3, -9223372036854775807L);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ExecutorService f5513a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public c<? extends d> f5514b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public IOException f5515c;

    public interface a<T extends d> {
        b d(T t10, long j, long j10, IOException iOException, int i10);

        void m(T t10, long j, long j10, boolean z10);

        void p(T t10, long j, long j10);
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f5516a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f5517b;

        public b(int i10, long j) {
            this.f5516a = i10;
            this.f5517b = j;
        }

        public final boolean a() {
            int i10 = this.f5516a;
            return i10 == 0 || i10 == 1;
        }
    }

    public final class c<T extends d> extends Handler implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f5518a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final T f5519b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f5520c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public a<T> f5521d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public IOException f5522e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f5523f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public Thread f5524g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f5525h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public volatile boolean f5526i;

        public c(Looper looper, T t10, a<T> aVar, int i10, long j) {
            super(looper);
            this.f5519b = t10;
            this.f5521d = aVar;
            this.f5518a = i10;
            this.f5520c = j;
        }

        public final void a(boolean z10) {
            this.f5526i = z10;
            this.f5522e = null;
            if (hasMessages(0)) {
                this.f5525h = true;
                removeMessages(0);
                if (!z10) {
                    sendEmptyMessage(1);
                }
            } else {
                synchronized (this) {
                    try {
                        this.f5525h = true;
                        this.f5519b.b();
                        Thread thread = this.f5524g;
                        if (thread != null) {
                            thread.interrupt();
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            }
            if (z10) {
                x.this.f5514b = null;
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                a<T> aVar = this.f5521d;
                aVar.getClass();
                aVar.m(this.f5519b, jElapsedRealtime, jElapsedRealtime - this.f5520c, true);
                this.f5521d = null;
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            if (this.f5526i) {
                return;
            }
            int i10 = message.what;
            if (i10 == 0) {
                this.f5522e = null;
                x xVar = x.this;
                ExecutorService executorService = xVar.f5513a;
                c<? extends d> cVar = xVar.f5514b;
                cVar.getClass();
                executorService.execute(cVar);
                return;
            }
            if (i10 == 3) {
                throw ((Error) message.obj);
            }
            x.this.f5514b = null;
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            long j = jElapsedRealtime - this.f5520c;
            a<T> aVar = this.f5521d;
            aVar.getClass();
            if (this.f5525h) {
                aVar.m(this.f5519b, jElapsedRealtime, j, false);
                return;
            }
            int i11 = message.what;
            if (i11 == 1) {
                try {
                    aVar.p(this.f5519b, jElapsedRealtime, j);
                    return;
                } catch (RuntimeException e10) {
                    d7.p.c("LoadTask", "Unexpected exception handling load completed", e10);
                    x.this.f5515c = new g(e10);
                    return;
                }
            }
            if (i11 != 2) {
                return;
            }
            IOException iOException = (IOException) message.obj;
            this.f5522e = iOException;
            int i12 = this.f5523f + 1;
            this.f5523f = i12;
            b bVarD = aVar.d(this.f5519b, jElapsedRealtime, j, iOException, i12);
            int i13 = bVarD.f5516a;
            if (i13 == 3) {
                x.this.f5515c = this.f5522e;
                return;
            }
            if (i13 != 2) {
                if (i13 == 1) {
                    this.f5523f = 1;
                }
                long jMin = bVarD.f5517b;
                if (jMin == -9223372036854775807L) {
                    jMin = Math.min((this.f5523f - 1) * 1000, 5000);
                }
                x xVar2 = x.this;
                d7.a.d(xVar2.f5514b == null);
                xVar2.f5514b = this;
                if (jMin > 0) {
                    sendEmptyMessageDelayed(0, jMin);
                } else {
                    this.f5522e = null;
                    xVar2.f5513a.execute(this);
                }
            }
        }

        @Override // java.lang.Runnable
        public final void run() {
            boolean z10;
            try {
                synchronized (this) {
                    z10 = this.f5525h;
                    this.f5524g = Thread.currentThread();
                }
                if (!z10) {
                    a4.c.c("load:".concat(this.f5519b.getClass().getSimpleName()));
                    try {
                        this.f5519b.a();
                        a4.c.h();
                    } catch (Throwable th2) {
                        a4.c.h();
                        throw th2;
                    }
                }
                synchronized (this) {
                    this.f5524g = null;
                    Thread.interrupted();
                }
                if (this.f5526i) {
                    return;
                }
                sendEmptyMessage(1);
            } catch (IOException e10) {
                if (this.f5526i) {
                    return;
                }
                obtainMessage(2, e10).sendToTarget();
            } catch (Exception e11) {
                if (this.f5526i) {
                    return;
                }
                d7.p.c("LoadTask", "Unexpected exception loading stream", e11);
                obtainMessage(2, new g(e11)).sendToTarget();
            } catch (OutOfMemoryError e12) {
                if (this.f5526i) {
                    return;
                }
                d7.p.c("LoadTask", "OutOfMemory error loading stream", e12);
                obtainMessage(2, new g(e12)).sendToTarget();
            } catch (Error e13) {
                if (!this.f5526i) {
                    d7.p.c("LoadTask", "Unexpected error loading stream", e13);
                    obtainMessage(3, e13).sendToTarget();
                }
                throw e13;
            }
        }
    }

    public interface d {
        void a() throws IOException;

        void b();
    }

    public interface e {
        void j();
    }

    public static final class f implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final e f5527a;

        public f(e eVar) {
            this.f5527a = eVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            this.f5527a.j();
        }
    }

    public static final class g extends IOException {
        public g(Throwable th2) {
            super("Unexpected " + th2.getClass().getSimpleName() + ": " + th2.getMessage(), th2);
        }
    }

    public x(String str) {
        final String strE = androidx.appcompat.widget.y.e("ExoPlayer:Loader:", str);
        int i10 = j0.f21513a;
        this.f5513a = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: d7.i0
            @Override // java.util.concurrent.ThreadFactory
            public final Thread newThread(Runnable runnable) {
                return new Thread(runnable, strE);
            }
        });
    }

    @Override // c7.y
    public final void a() throws IOException {
        IOException iOException = this.f5515c;
        if (iOException != null) {
            throw iOException;
        }
        c<? extends d> cVar = this.f5514b;
        if (cVar != null) {
            int i10 = cVar.f5518a;
            IOException iOException2 = cVar.f5522e;
            if (iOException2 != null && cVar.f5523f > i10) {
                throw iOException2;
            }
        }
    }

    public final void b() {
        c<? extends d> cVar = this.f5514b;
        d7.a.e(cVar);
        cVar.a(false);
    }

    public final boolean c() {
        return this.f5515c != null;
    }

    public final boolean d() {
        return this.f5514b != null;
    }

    public final void e(e eVar) {
        c<? extends d> cVar = this.f5514b;
        if (cVar != null) {
            cVar.a(true);
        }
        ExecutorService executorService = this.f5513a;
        if (eVar != null) {
            executorService.execute(new f(eVar));
        }
        executorService.shutdown();
    }

    public final <T extends d> long f(T t10, a<T> aVar, int i10) {
        Looper looperMyLooper = Looper.myLooper();
        d7.a.e(looperMyLooper);
        this.f5515c = null;
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        c<? extends d> cVar = new c<>(looperMyLooper, t10, aVar, i10, jElapsedRealtime);
        d7.a.d(this.f5514b == null);
        this.f5514b = cVar;
        cVar.f5522e = null;
        this.f5513a.execute(cVar);
        return jElapsedRealtime;
    }
}
