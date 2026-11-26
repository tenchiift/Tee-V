package vh;

import ah.e2;
import java.util.concurrent.Semaphore;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ nh.u f35832a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ long f35833b;

    public /* synthetic */ e0(nh.u uVar, long j) {
        this.f35832a = uVar;
        this.f35833b = j;
    }

    @Override // pc.a
    public final Object invoke() {
        Semaphore semaphore = h0.f35876a;
        nh.u uVar = this.f35832a;
        if (!uVar.i(this.f35833b) || !semaphore.tryAcquire()) {
            return cc.r.f5602a;
        }
        try {
            e2.f761a.getClass();
            ah.i0 i0Var = e2.f765e;
            uVar.f29192d = ah.i0.u(i0Var, uVar.f29190b, false, 0L, 6);
            uVar.f29198k = ah.i0.u(i0Var, uVar.f29190b, true, 0L, 4);
            return cc.r.f5602a;
        } finally {
            semaphore.release();
        }
    }
}
