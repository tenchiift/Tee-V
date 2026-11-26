package qd;

import ag.l;
import com.huawei.hms.framework.common.NetworkUtil;
import i7.u;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import kd.s;
import x3.m;

/* JADX INFO: loaded from: classes3.dex */
public final class d implements u3.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f31637a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f31638b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f31639c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f31640d;

    public d(bc.a aVar, bc.a aVar2, u uVar, bc.a aVar3) {
        this.f31637a = aVar;
        this.f31638b = aVar2;
        this.f31639c = uVar;
        this.f31640d = aVar3;
    }

    public d(s sVar) {
        this.f31637a = sVar != null ? new l(sVar) : new l(new a(Executors.newSingleThreadExecutor(new c("callback-", 5)), false));
        int iMax = Math.max(2, Runtime.getRuntime().availableProcessors()) * 2;
        c cVar = new c("io-", 1);
        f fVar = new f(0);
        this.f31638b = new l(new a(new ThreadPoolExecutor(0, iMax, 15L, TimeUnit.SECONDS, fVar, cVar, fVar), true));
        TimeUnit timeUnit = TimeUnit.NANOSECONDS;
        this.f31639c = new l(new a(new ThreadPoolExecutor(0, NetworkUtil.UNAVAILABLE, 0L, timeUnit, new SynchronousQueue(), new c("mg-", 1)), false));
        this.f31640d = new l(new a(new ThreadPoolExecutor(0, NetworkUtil.UNAVAILABLE, 0L, timeUnit, new SynchronousQueue(), new c("sv-", 2)), true));
    }

    @Override // bc.a
    public Object get() {
        return new x3.l((Executor) ((bc.a) this.f31637a).get(), (y3.c) ((bc.a) this.f31638b).get(), (m) ((u) this.f31639c).get(), (z3.b) ((bc.a) this.f31640d).get());
    }
}
