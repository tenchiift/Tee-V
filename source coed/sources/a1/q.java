package a1;

import com.huawei.hms.framework.common.NetworkUtil;
import java.util.concurrent.atomic.AtomicInteger;
import zc.j1;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ed.e f210a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final u f211b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final bd.b f212c = bd.j.a(NetworkUtil.UNAVAILABLE, 6, null);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final AtomicInteger f213d = new AtomicInteger(0);

    public q(ed.e eVar, s sVar, pc.p pVar, u uVar) {
        this.f210a = eVar;
        this.f211b = uVar;
        j1 j1Var = (j1) eVar.f22536a.get(j1.a.f37523a);
        if (j1Var == null) {
            return;
        }
        j1Var.w(new o(sVar, this, pVar));
    }

    public final void a(r.a aVar) throws Throwable {
        Object objE = this.f212c.e(aVar);
        if (objE instanceof bd.k.a) {
            Throwable th2 = ((bd.k.a) objE).f4647a;
            if (th2 != null) {
                throw th2;
            }
            throw new bd.o("Channel was closed normally");
        }
        if (objE instanceof bd.k.b) {
            throw new IllegalStateException("Check failed.");
        }
        if (this.f213d.getAndIncrement() == 0) {
            zc.f.b(this.f210a, null, new p(this, null), 3);
        }
    }
}
