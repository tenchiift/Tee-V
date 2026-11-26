package ed;

import java.util.concurrent.CancellationException;
import zc.c2;
import zc.i2;
import zc.j1;
import zc.w0;

/* JADX INFO: loaded from: classes3.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final z f22548a = new z("UNDEFINED", 0);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final z f22549b = new z("REUSABLE_CLAIMED", 0);

    public static final void a(gc.d dVar, Object obj) {
        if (!(dVar instanceof h)) {
            dVar.resumeWith(obj);
            return;
        }
        h hVar = (h) dVar;
        zc.y yVar = hVar.f22544d;
        ic.c cVar = hVar.f22545e;
        Throwable thA = cc.k.a(obj);
        Object sVar = thA == null ? obj : new zc.s(thA, false);
        cVar.getContext();
        if (yVar.R()) {
            hVar.f22546f = sVar;
            hVar.f37534c = 1;
            yVar.P(cVar.getContext(), hVar);
            return;
        }
        w0 w0VarA = c2.a();
        if (w0VarA.f37567a >= 4294967296L) {
            hVar.f22546f = sVar;
            hVar.f37534c = 1;
            w0VarA.U(hVar);
            return;
        }
        w0VarA.V(true);
        try {
            j1 j1Var = (j1) cVar.getContext().get(j1.a.f37523a);
            if (j1Var == null || j1Var.isActive()) {
                Object obj2 = hVar.f22547g;
                gc.f context = cVar.getContext();
                Object objB = b0.b(context, obj2);
                i2<?> i2VarC = objB != b0.f22524a ? zc.w.c(cVar, context, objB) : null;
                try {
                    cVar.resumeWith(obj);
                    cc.r rVar = cc.r.f5602a;
                    if (i2VarC == null || i2VarC.m0()) {
                        b0.a(context, objB);
                    }
                } catch (Throwable th2) {
                    if (i2VarC == null || i2VarC.m0()) {
                        b0.a(context, objB);
                    }
                    throw th2;
                }
            } else {
                CancellationException cancellationExceptionQ = j1Var.q();
                hVar.a(sVar, cancellationExceptionQ);
                hVar.resumeWith(new cc.k.a(cancellationExceptionQ));
            }
            while (w0VarA.X()) {
            }
        } catch (Throwable th3) {
            try {
                hVar.f(th3, null);
            } finally {
                w0VarA.T(true);
            }
        }
    }
}
