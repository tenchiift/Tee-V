package r4;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import c4.a0;
import c4.c0;
import c4.e0;
import c4.h;
import com.google.android.exoplayer.MediaFormat;
import java.io.IOException;
import q4.p;
import s4.d;

/* JADX INFO: loaded from: classes.dex */
public final class a<T> extends e0 implements Handler.Callback {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d f32006h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final InterfaceC0326a<T> f32007i;
    public final Handler j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a0 f32008k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final c0 f32009l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f32010m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f32011n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public T f32012o;

    /* JADX INFO: renamed from: r4.a$a, reason: collision with other inner class name */
    public interface InterfaceC0326a<T> {
        void n(T t10);
    }

    public a(p pVar, d dVar, InterfaceC0326a interfaceC0326a, Looper looper) {
        super(pVar);
        this.f32006h = dVar;
        this.f32007i = interfaceC0326a;
        this.j = looper == null ? null : new Handler(looper, this);
        this.f32008k = new a0();
        this.f32009l = new c0(1);
    }

    @Override // c4.e0, c4.h0
    public final long c() {
        return -3L;
    }

    @Override // c4.h0
    public final boolean h() {
        return this.f32010m;
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        if (message.what != 0) {
            return false;
        }
        this.f32007i.n((T) message.obj);
        return true;
    }

    @Override // c4.h0
    public final boolean i() {
        return true;
    }

    @Override // c4.e0, c4.h0
    public final void k() throws h {
        this.f32012o = null;
        super.k();
    }

    @Override // c4.e0
    public final void q(long j, long j10, boolean z10) throws h {
        long j11;
        if (this.f32010m || this.f32012o != null) {
            j11 = j;
        } else {
            c0 c0Var = this.f32009l;
            c0Var.a();
            j11 = j;
            int iP = this.f4765e.p(this.f4766f, j11, this.f32008k, c0Var);
            if (iP == -3) {
                this.f32011n = c0Var.f4753e;
                try {
                    this.f32012o = (T) this.f32006h.d(c0Var.f4751c, c0Var.f4750b.array());
                } catch (IOException e10) {
                    throw new h(e10);
                }
            } else if (iP == -1) {
                this.f32010m = true;
            }
        }
        T t10 = this.f32012o;
        if (t10 == null || this.f32011n > j11) {
            return;
        }
        Handler handler = this.j;
        if (handler != null) {
            handler.obtainMessage(0, t10).sendToTarget();
        } else {
            this.f32007i.n(t10);
        }
        this.f32012o = null;
    }

    @Override // c4.e0
    public final boolean r(MediaFormat mediaFormat) {
        String str = mediaFormat.f9386b;
        this.f32006h.getClass();
        return str.equals("application/id3");
    }

    @Override // c4.e0
    public final void s(long j) {
        this.f32012o = null;
        this.f32010m = false;
    }
}
