package u4;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import b5.r;
import c4.b0;
import c4.c0;
import com.google.android.exoplayer.MediaFormat;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Handler.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f f34662a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Handler f34663b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public c0 f34664c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f34665d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public d f34666e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public b0 f34667f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public RuntimeException f34668g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f34669h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f34670i;

    public g(Looper looper, f fVar) {
        this.f34663b = new Handler(looper, this);
        this.f34662a = fVar;
        a();
    }

    public final synchronized void a() {
        this.f34664c = new c0(1);
        this.f34665d = false;
        this.f34666e = null;
        this.f34667f = null;
        this.f34668g = null;
    }

    public final synchronized d b() throws IOException {
        d dVar;
        try {
            b0 b0Var = this.f34667f;
            if (b0Var != null) {
                throw b0Var;
            }
            RuntimeException runtimeException = this.f34668g;
            if (runtimeException != null) {
                throw runtimeException;
            }
            dVar = this.f34666e;
            this.f34666e = null;
            this.f34667f = null;
            this.f34668g = null;
        } catch (Throwable th2) {
            this.f34666e = null;
            this.f34667f = null;
            this.f34668g = null;
            throw th2;
        }
        return dVar;
    }

    public final synchronized c0 c() {
        return this.f34664c;
    }

    public final synchronized void d() {
        a1.h.f(!this.f34665d);
        this.f34665d = true;
        this.f34666e = null;
        this.f34667f = null;
        this.f34668g = null;
        Handler handler = this.f34663b;
        c0 c0Var = this.f34664c;
        long j = c0Var.f4753e;
        int i10 = r.f4539a;
        handler.obtainMessage(1, (int) (j >>> 32), (int) j, c0Var).sendToTarget();
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) throws b0 {
        e eVarB;
        int i10 = message.what;
        if (i10 == 0) {
            long j = ((MediaFormat) message.obj).f9405w;
            boolean z10 = j == Long.MAX_VALUE;
            this.f34669h = z10;
            if (z10) {
                j = 0;
            }
            this.f34670i = j;
            return true;
        }
        if (i10 == 1) {
            int i11 = message.arg1;
            int i12 = message.arg2;
            int i13 = r.f4539a;
            long j10 = (((long) i11) << 32) | (((long) i12) & 4294967295L);
            c0 c0Var = (c0) message.obj;
            b0 b0Var = null;
            try {
                eVarB = this.f34662a.b(c0Var.f4751c, c0Var.f4750b.array());
                e = null;
            } catch (b0 e10) {
                eVarB = null;
                b0Var = e10;
                e = null;
            } catch (RuntimeException e11) {
                e = e11;
                eVarB = null;
            }
            synchronized (this) {
                if (this.f34664c == c0Var) {
                    this.f34666e = new d(eVarB, this.f34669h, j10, this.f34670i);
                    this.f34667f = b0Var;
                    this.f34668g = e;
                    this.f34665d = false;
                }
            }
        }
        return true;
    }
}
