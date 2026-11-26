package c4;

import android.os.Handler;
import android.os.Message;
import android.os.SystemClock;
import android.util.Log;
import android.util.Pair;
import com.google.android.exoplayer.MediaFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public final class m implements Handler.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f4818a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b5.o f4819b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final k f4820c;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f4823f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final MediaFormat[][] f4824g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int[] f4825h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long f4826i;
    public final long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public h0[] f4827k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public h0 f4828l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public n f4829m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f4830n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f4831o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f4832p;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f4836t;
    public long u;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public volatile long f4838w;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f4834r = 0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f4835s = 0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f4833q = 1;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public volatile long f4837v = -1;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public volatile long f4839x = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final f0 f4821d = new f0();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AtomicInteger f4822e = new AtomicInteger();

    public m(k kVar, boolean z10, int[] iArr, int i10, int i11) {
        this.f4820c = kVar;
        this.f4831o = z10;
        this.f4826i = ((long) i10) * 1000;
        this.j = ((long) i11) * 1000;
        this.f4825h = Arrays.copyOf(iArr, iArr.length);
        this.f4823f = new ArrayList(iArr.length);
        this.f4824g = new MediaFormat[iArr.length][];
        b5.o oVar = new b5.o();
        this.f4819b = oVar;
        oVar.start();
        this.f4818a = new Handler(oVar.getLooper(), this);
    }

    public static void d(h0 h0Var) throws h {
        int i10 = h0Var.f4793a;
        if (i10 == 3) {
            a1.h.f(i10 == 3);
            h0Var.f4793a = 2;
            h0Var.o();
        }
    }

    public final void a() throws h {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        long jMin = this.f4837v != -1 ? this.f4837v : Long.MAX_VALUE;
        q();
        int i10 = 0;
        boolean z10 = true;
        boolean z11 = true;
        while (i10 < this.f4823f.size()) {
            h0 h0Var = (h0) this.f4823f.get(i10);
            long j = jElapsedRealtime;
            h0Var.b(this.f4838w, this.u);
            z10 = z10 && h0Var.h();
            boolean zG = g(h0Var);
            if (!zG) {
                h0Var.j();
            }
            z11 = z11 && zG;
            if (jMin != -1) {
                long jD = h0Var.d();
                long jC = h0Var.c();
                if (jC == -1) {
                    jMin = -1;
                } else if (jC != -3 && (jD == -1 || jD == -2 || jC < jD)) {
                    jMin = Math.min(jMin, jC);
                }
            }
            i10++;
            jElapsedRealtime = j;
        }
        long j10 = jElapsedRealtime;
        this.f4839x = jMin;
        if (!z10 || (this.f4837v != -1 && this.f4837v > this.f4838w)) {
            int i11 = this.f4833q;
            if (i11 == 3 && z11) {
                n(4);
                if (this.f4831o) {
                    o();
                }
            } else if (i11 == 4 && !z11) {
                this.f4832p = this.f4831o;
                n(3);
                p();
            }
        } else {
            n(5);
            p();
        }
        this.f4818a.removeMessages(7);
        if ((this.f4831o && this.f4833q == 4) || this.f4833q == 3) {
            i(7, j10, 10L);
        } else {
            if (this.f4823f.isEmpty()) {
                return;
            }
            i(7, j10, 1000L);
        }
    }

    public final void b(h0 h0Var, int i10, boolean z10) throws h {
        long j = this.f4838w;
        a1.h.f(h0Var.f4793a == 1);
        h0Var.f4793a = 2;
        h0Var.l(i10, j, z10);
        this.f4823f.add(h0Var);
        n nVarF = h0Var.f();
        if (nVarF != null) {
            a1.h.f(this.f4829m == null);
            this.f4829m = nVarF;
            this.f4828l = h0Var;
        }
    }

    public final void c(h0 h0Var) throws h {
        d(h0Var);
        int i10 = h0Var.f4793a;
        if (i10 == 2) {
            a1.h.f(i10 == 2);
            h0Var.f4793a = 1;
            h0Var.k();
            if (h0Var == this.f4828l) {
                this.f4829m = null;
                this.f4828l = null;
            }
        }
    }

    public final void e() throws h {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        int i10 = 0;
        boolean z10 = true;
        while (true) {
            h0[] h0VarArr = this.f4827k;
            if (i10 >= h0VarArr.length) {
                break;
            }
            h0 h0Var = h0VarArr[i10];
            if (h0Var.f4793a == 0) {
                long j = this.f4838w;
                a1.h.f(h0Var.f4793a == 0);
                boolean zA = h0Var.a(j);
                h0Var.f4793a = zA ? 1 : 0;
                if (!zA) {
                    h0Var.j();
                    z10 = false;
                }
            }
            i10++;
        }
        if (!z10) {
            i(2, jElapsedRealtime, 10L);
            return;
        }
        long jMax = 0;
        int i11 = 0;
        boolean z11 = true;
        boolean z12 = true;
        while (true) {
            h0[] h0VarArr2 = this.f4827k;
            if (i11 >= h0VarArr2.length) {
                break;
            }
            h0 h0Var2 = h0VarArr2[i11];
            int iG = h0Var2.g();
            MediaFormat[] mediaFormatArr = new MediaFormat[iG];
            for (int i12 = 0; i12 < iG; i12++) {
                mediaFormatArr[i12] = h0Var2.e(i12);
            }
            this.f4824g[i11] = mediaFormatArr;
            if (iG > 0) {
                if (jMax != -1) {
                    long jD = h0Var2.d();
                    if (jD == -1) {
                        jMax = -1;
                    } else if (jD != -2) {
                        jMax = Math.max(jMax, jD);
                    }
                }
                int i13 = this.f4825h[i11];
                if (i13 >= 0 && i13 < iG) {
                    b(h0Var2, i13, false);
                    z11 = z11 && h0Var2.h();
                    z12 = z12 && g(h0Var2);
                }
            }
            i11++;
        }
        this.f4837v = jMax;
        if (!z11 || (jMax != -1 && jMax > this.f4838w)) {
            this.f4833q = z12 ? 4 : 3;
        } else {
            this.f4833q = 5;
        }
        this.f4820c.obtainMessage(1, this.f4833q, 0, this.f4824g).sendToTarget();
        if (this.f4831o && this.f4833q == 4) {
            o();
        }
        this.f4818a.sendEmptyMessage(7);
    }

    public final void f() {
        h();
        n(1);
        synchronized (this) {
            this.f4830n = true;
            notifyAll();
        }
    }

    public final boolean g(h0 h0Var) {
        if (h0Var.h()) {
            return true;
        }
        if (!h0Var.i()) {
            return false;
        }
        if (this.f4833q == 4) {
            return true;
        }
        long jD = h0Var.d();
        long jC = h0Var.c();
        long j = this.f4832p ? this.j : this.f4826i;
        if (j <= 0 || jC == -1 || jC == -3 || jC >= this.f4838w + j) {
            return true;
        }
        return (jD == -1 || jD == -2 || jC < jD) ? false : true;
    }

    public final void h() {
        Handler handler = this.f4818a;
        handler.removeMessages(7);
        handler.removeMessages(2);
        this.f4832p = false;
        f0 f0Var = this.f4821d;
        if (f0Var.f4783a) {
            f0Var.f4784b = (SystemClock.elapsedRealtime() * 1000) - f0Var.f4785c;
            f0Var.f4783a = false;
        }
        if (this.f4827k == null) {
            return;
        }
        int i10 = 0;
        while (true) {
            h0[] h0VarArr = this.f4827k;
            if (i10 >= h0VarArr.length) {
                this.f4827k = null;
                this.f4829m = null;
                this.f4828l = null;
                this.f4823f.clear();
                return;
            }
            h0 h0Var = h0VarArr[i10];
            try {
                c(h0Var);
            } catch (h e10) {
                Log.e("ExoPlayerImplInternal", "Stop failed.", e10);
            } catch (RuntimeException e11) {
                Log.e("ExoPlayerImplInternal", "Stop failed.", e11);
            }
            try {
                int i11 = h0Var.f4793a;
                a1.h.f((i11 == 2 || i11 == 3 || i11 == -1) ? false : true);
                h0Var.f4793a = -1;
                h0Var.m();
            } catch (h e12) {
                Log.e("ExoPlayerImplInternal", "Release failed.", e12);
            } catch (RuntimeException e13) {
                Log.e("ExoPlayerImplInternal", "Release failed.", e13);
            }
            i10++;
        }
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        k kVar = this.f4820c;
        try {
            switch (message.what) {
                case 1:
                    h0[] h0VarArr = (h0[]) message.obj;
                    h();
                    this.f4827k = h0VarArr;
                    Arrays.fill(this.f4824g, (Object) null);
                    n(2);
                    e();
                    return true;
                case 2:
                    e();
                    return true;
                case 3:
                    l(message.arg1 != 0);
                    return true;
                case 4:
                    h();
                    n(1);
                    return true;
                case 5:
                    f();
                    return true;
                case 6:
                    int i10 = message.arg1;
                    int i11 = message.arg2;
                    int i12 = b5.r.f4539a;
                    j((((long) i10) << 32) | (((long) i11) & 4294967295L));
                    return true;
                case 7:
                    a();
                    return true;
                case 8:
                    m(message.arg1, message.arg2);
                    return true;
                case 9:
                    k(message.arg1, message.obj);
                    return true;
                default:
                    return false;
            }
        } catch (h e10) {
            Log.e("ExoPlayerImplInternal", "Internal track renderer error.", e10);
            kVar.obtainMessage(4, e10).sendToTarget();
            h();
            n(1);
            return true;
        } catch (RuntimeException e11) {
            Log.e("ExoPlayerImplInternal", "Internal runtime error.", e11);
            kVar.obtainMessage(4, new h(e11)).sendToTarget();
            h();
            n(1);
            return true;
        }
    }

    public final void i(int i10, long j, long j10) {
        long jElapsedRealtime = (j + j10) - SystemClock.elapsedRealtime();
        Handler handler = this.f4818a;
        if (jElapsedRealtime <= 0) {
            handler.sendEmptyMessage(i10);
        } else {
            handler.sendEmptyMessageDelayed(i10, jElapsedRealtime);
        }
    }

    public final void j(long j) throws h {
        try {
            if (j != this.f4838w / 1000) {
                this.f4832p = false;
                this.f4838w = j * 1000;
                f0 f0Var = this.f4821d;
                if (f0Var.f4783a) {
                    long j10 = f0Var.f4785c;
                    long jElapsedRealtime = SystemClock.elapsedRealtime();
                    Long.signum(jElapsedRealtime);
                    f0Var.f4784b = (jElapsedRealtime * 1000) - j10;
                    f0Var.f4783a = false;
                }
                f0 f0Var2 = this.f4821d;
                long j11 = this.f4838w;
                f0Var2.f4784b = j11;
                f0Var2.f4785c = (SystemClock.elapsedRealtime() * 1000) - j11;
                int i10 = this.f4833q;
                if (i10 != 1 && i10 != 2) {
                    for (int i11 = 0; i11 < this.f4823f.size(); i11++) {
                        h0 h0Var = (h0) this.f4823f.get(i11);
                        d(h0Var);
                        h0Var.p(this.f4838w);
                    }
                    n(3);
                    this.f4818a.sendEmptyMessage(7);
                }
            }
        } finally {
            this.f4822e.decrementAndGet();
        }
    }

    public final <T> void k(int i10, Object obj) throws h {
        try {
            Pair pair = (Pair) obj;
            ((i) pair.first).handleMessage(i10, pair.second);
            int i11 = this.f4833q;
            if (i11 != 1 && i11 != 2) {
                this.f4818a.sendEmptyMessage(7);
            }
            synchronized (this) {
                this.f4835s++;
                notifyAll();
            }
        } catch (Throwable th2) {
            synchronized (this) {
                this.f4835s++;
                notifyAll();
                throw th2;
            }
        }
    }

    public final void l(boolean z10) throws h {
        k kVar = this.f4820c;
        try {
            this.f4832p = false;
            this.f4831o = z10;
            if (z10) {
                int i10 = this.f4833q;
                Handler handler = this.f4818a;
                if (i10 == 4) {
                    o();
                    handler.sendEmptyMessage(7);
                } else if (i10 == 3) {
                    handler.sendEmptyMessage(7);
                }
            } else {
                p();
                q();
            }
        } finally {
            kVar.obtainMessage(3).sendToTarget();
        }
    }

    public final void m(int i10, int i11) throws h {
        h0 h0Var;
        int i12;
        int[] iArr = this.f4825h;
        if (iArr[i10] == i11) {
            return;
        }
        iArr[i10] = i11;
        int i13 = this.f4833q;
        if (i13 == 1 || i13 == 2 || (i12 = (h0Var = this.f4827k[i10]).f4793a) == 0 || i12 == -1 || h0Var.g() == 0) {
            return;
        }
        boolean z10 = i12 == 2 || i12 == 3;
        boolean z11 = i11 >= 0 && i11 < this.f4824g[i10].length;
        if (z10) {
            if (!z11 && h0Var == this.f4828l) {
                long positionUs = this.f4829m.getPositionUs();
                f0 f0Var = this.f4821d;
                f0Var.f4784b = positionUs;
                f0Var.f4785c = (SystemClock.elapsedRealtime() * 1000) - positionUs;
            }
            c(h0Var);
            this.f4823f.remove(h0Var);
        }
        if (z11) {
            boolean z12 = this.f4831o && this.f4833q == 4;
            b(h0Var, i11, !z10 && z12);
            if (z12) {
                a1.h.f(h0Var.f4793a == 2);
                h0Var.f4793a = 3;
                h0Var.n();
            }
            this.f4818a.sendEmptyMessage(7);
        }
    }

    public final void n(int i10) {
        if (this.f4833q != i10) {
            this.f4833q = i10;
            this.f4820c.obtainMessage(2, i10, 0).sendToTarget();
        }
    }

    public final void o() throws h {
        this.f4832p = false;
        f0 f0Var = this.f4821d;
        if (!f0Var.f4783a) {
            f0Var.f4783a = true;
            f0Var.f4785c = (SystemClock.elapsedRealtime() * 1000) - f0Var.f4784b;
        }
        int i10 = 0;
        while (true) {
            ArrayList arrayList = this.f4823f;
            if (i10 >= arrayList.size()) {
                return;
            }
            h0 h0Var = (h0) arrayList.get(i10);
            a1.h.f(h0Var.f4793a == 2);
            h0Var.f4793a = 3;
            h0Var.n();
            i10++;
        }
    }

    public final void p() throws h {
        f0 f0Var = this.f4821d;
        int i10 = 0;
        if (f0Var.f4783a) {
            f0Var.f4784b = (SystemClock.elapsedRealtime() * 1000) - f0Var.f4785c;
            f0Var.f4783a = false;
        }
        while (true) {
            ArrayList arrayList = this.f4823f;
            if (i10 >= arrayList.size()) {
                return;
            }
            d((h0) arrayList.get(i10));
            i10++;
        }
    }

    public final void q() {
        if (this.f4829m == null || !this.f4823f.contains(this.f4828l) || this.f4828l.h()) {
            this.f4838w = this.f4821d.getPositionUs();
        } else {
            this.f4838w = this.f4829m.getPositionUs();
            f0 f0Var = this.f4821d;
            long j = this.f4838w;
            f0Var.f4784b = j;
            f0Var.f4785c = (SystemClock.elapsedRealtime() * 1000) - j;
        }
        this.u = SystemClock.elapsedRealtime() * 1000;
    }
}
