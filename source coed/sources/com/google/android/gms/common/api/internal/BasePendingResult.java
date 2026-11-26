package com.google.android.gms.common.api.internal;

import android.os.Looper;
import android.os.Message;
import android.util.Log;
import android.util.Pair;
import com.google.android.gms.common.annotation.KeepName;
import com.google.android.gms.common.api.Status;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.atomic.AtomicReference;
import r7.h;

/* JADX INFO: loaded from: classes.dex */
public abstract class BasePendingResult<R extends r7.h> extends r7.e<R> {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r7.i<? super R> f10671e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public R f10673g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public volatile boolean f10674h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f10675i;
    public boolean j;

    @KeepName
    private d1 mResultGuardian;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f10667a = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CountDownLatch f10669c = new CountDownLatch(1);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList<r7.e.a> f10670d = new ArrayList<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final AtomicReference<t0> f10672f = new AtomicReference<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a<R> f10668b = new a<>(Looper.getMainLooper());

    public static class a<R extends r7.h> extends f8.f {
        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            int i10 = message.what;
            if (i10 == 1) {
                Pair pair = (Pair) message.obj;
                r7.i iVar = (r7.i) pair.first;
                r7.h hVar = (r7.h) pair.second;
                try {
                    iVar.a(hVar);
                    return;
                } catch (RuntimeException e10) {
                    BasePendingResult.j(hVar);
                    throw e10;
                }
            }
            if (i10 == 2) {
                ((BasePendingResult) message.obj).c(Status.f10660g);
                return;
            }
            StringBuilder sb2 = new StringBuilder(45);
            sb2.append("Don't know how to handle message: ");
            sb2.append(i10);
            Log.wtf("BasePendingResult", sb2.toString(), new Exception());
        }
    }

    static {
        new c1();
    }

    @Deprecated
    public BasePendingResult() {
        new WeakReference(null);
    }

    public BasePendingResult(int i10) {
        new WeakReference(null);
    }

    public static void j(r7.h hVar) {
        if (hVar instanceof r7.f) {
            try {
                ((r7.f) hVar).release();
            } catch (RuntimeException e10) {
                Log.w("BasePendingResult", "Unable to release ".concat(String.valueOf(hVar)), e10);
            }
        }
    }

    public final void a() {
        synchronized (this.f10667a) {
            try {
                if (!this.f10675i && !this.f10674h) {
                    j(this.f10673g);
                    this.f10675i = true;
                    i(b(Status.f10661h));
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public abstract R b(Status status);

    @Deprecated
    public final void c(Status status) {
        synchronized (this.f10667a) {
            try {
                if (!e()) {
                    f(b(status));
                    this.j = true;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final boolean d() {
        boolean z10;
        synchronized (this.f10667a) {
            z10 = this.f10675i;
        }
        return z10;
    }

    public final boolean e() {
        return this.f10669c.getCount() == 0;
    }

    public final void f(R r10) {
        synchronized (this.f10667a) {
            try {
                if (this.j || this.f10675i) {
                    j(r10);
                    return;
                }
                e();
                t7.g.h("Results have already been set", !e());
                t7.g.h("Result has already been consumed", !this.f10674h);
                i(r10);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void g(r7.i<? super R> iVar) {
        synchronized (this.f10667a) {
            try {
                if (iVar == null) {
                    this.f10671e = null;
                    return;
                }
                t7.g.h("Result has already been consumed.", !this.f10674h);
                if (d()) {
                    return;
                }
                if (e()) {
                    a<R> aVar = this.f10668b;
                    r7.h hVarH = h();
                    aVar.getClass();
                    aVar.sendMessage(aVar.obtainMessage(1, new Pair(iVar, hVarH)));
                } else {
                    this.f10671e = iVar;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final R h() {
        R r10;
        synchronized (this.f10667a) {
            t7.g.h("Result has already been consumed.", !this.f10674h);
            t7.g.h("Result is not ready.", e());
            r10 = this.f10673g;
            this.f10673g = null;
            this.f10671e = null;
            this.f10674h = true;
        }
        if (this.f10672f.getAndSet(null) != null) {
            throw null;
        }
        t7.g.f(r10);
        return r10;
    }

    public final void i(R r10) {
        this.f10673g = r10;
        r10.getStatus();
        this.f10669c.countDown();
        if (this.f10675i) {
            this.f10671e = null;
        } else {
            r7.i<? super R> iVar = this.f10671e;
            if (iVar != null) {
                a<R> aVar = this.f10668b;
                aVar.removeMessages(2);
                aVar.sendMessage(aVar.obtainMessage(1, new Pair(iVar, h())));
            } else if (this.f10673g instanceof r7.f) {
                this.mResultGuardian = new d1(this);
            }
        }
        ArrayList<r7.e.a> arrayList = this.f10670d;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            arrayList.get(i10).onComplete();
        }
        arrayList.clear();
    }
}
