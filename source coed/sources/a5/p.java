package a5;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import java.io.IOException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ExecutorService f393a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public b f394b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f395c;

    public interface a {
        void i(c cVar);

        void l(c cVar, IOException iOException);

        void r(c cVar);
    }

    public final class b extends Handler implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final c f396a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final a f397b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public volatile Thread f398c;

        public b(Looper looper, c cVar, a aVar) {
            super(looper);
            this.f396a = cVar;
            this.f397b = aVar;
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            if (message.what == 2) {
                throw ((Error) message.obj);
            }
            p pVar = p.this;
            pVar.f395c = false;
            pVar.f394b = null;
            c cVar = this.f396a;
            boolean zC = cVar.c();
            a aVar = this.f397b;
            if (zC) {
                aVar.i(cVar);
                return;
            }
            int i10 = message.what;
            if (i10 == 0) {
                aVar.r(cVar);
            } else {
                if (i10 != 1) {
                    return;
                }
                aVar.l(cVar, (IOException) message.obj);
            }
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f398c = Thread.currentThread();
                if (!this.f396a.c()) {
                    this.f396a.getClass();
                    this.f396a.a();
                }
                sendEmptyMessage(0);
            } catch (IOException e10) {
                obtainMessage(1, e10).sendToTarget();
            } catch (Error e11) {
                Log.e("LoadTask", "Unexpected error loading stream", e11);
                obtainMessage(2, e11).sendToTarget();
                throw e11;
            } catch (InterruptedException unused) {
                a1.h.f(this.f396a.c());
                sendEmptyMessage(0);
            } catch (Exception e12) {
                Log.e("LoadTask", "Unexpected exception loading stream", e12);
                obtainMessage(1, new d("Unexpected " + e12.getClass().getSimpleName() + ": " + e12.getMessage(), e12)).sendToTarget();
            }
        }
    }

    public interface c {
        void a() throws InterruptedException, IOException;

        void b();

        boolean c();
    }

    public static final class d extends IOException {
    }

    public p(String str) {
        int i10 = b5.r.f4539a;
        this.f393a = Executors.newSingleThreadExecutor(new b5.q(str));
    }

    public final void a() {
        a1.h.f(this.f395c);
        b bVar = this.f394b;
        bVar.f396a.b();
        if (bVar.f398c != null) {
            bVar.f398c.interrupt();
        }
    }

    public final void b(i4.g.a aVar) {
        if (this.f395c) {
            a();
        }
        ExecutorService executorService = this.f393a;
        if (aVar != null) {
            executorService.submit(aVar);
        }
        executorService.shutdown();
    }

    public final void c(c cVar, a aVar) {
        Looper looperMyLooper = Looper.myLooper();
        a1.h.f(looperMyLooper != null);
        a1.h.f(!this.f395c);
        this.f395c = true;
        b bVar = new b(looperMyLooper, cVar, aVar);
        this.f394b = bVar;
        this.f393a.submit(bVar);
    }
}
