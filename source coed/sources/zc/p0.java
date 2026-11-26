package zc;

import java.util.concurrent.CancellationException;

/* JADX INFO: loaded from: classes3.dex */
public abstract class p0 extends gd.g {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f37534c;

    public p0(int i10) {
        this.f37534c = i10;
    }

    public void a(Object obj, CancellationException cancellationException) {
    }

    public abstract gc.d<T> c();

    public Throwable d(Object obj) {
        s sVar = obj instanceof s ? (s) obj : null;
        if (sVar != null) {
            return sVar.f37558a;
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <T> T e(Object obj) {
        return obj;
    }

    public final void f(Throwable th2, Throwable th3) {
        if (th2 == null && th3 == null) {
            return;
        }
        if (th2 != null && th3 != null) {
            a1.h.b(th2, th3);
        }
        if (th2 == null) {
            th2 = th3;
        }
        a0.a(c().getContext(), new f0("Fatal exception in coroutines machinery for " + this + ". Please read KDoc to 'handleFatalException' method and report this incident to maintainers", th2));
    }

    public abstract Object g();

    /* JADX WARN: Code duplicated, block: B:22:0x0047  */
    @Override // java.lang.Runnable
    public final void run() {
        Object aVar;
        j1 j1Var;
        Object aVar2;
        com.unity3d.scar.adapter.common.a aVar3 = this.f23500b;
        try {
            ed.h hVar = (ed.h) c();
            ic.c cVar = hVar.f22545e;
            Object obj = hVar.f22547g;
            gc.f context = cVar.getContext();
            Object objB = ed.b0.b(context, obj);
            i2<?> i2VarC = objB != ed.b0.f22524a ? w.c(cVar, context, objB) : null;
            try {
                gc.f context2 = cVar.getContext();
                Object objG = g();
                Throwable thD = d(objG);
                if (thD == null) {
                    int i10 = this.f37534c;
                    boolean z10 = true;
                    if (i10 != 1 && i10 != 2) {
                        z10 = false;
                    }
                    if (z10) {
                        j1Var = (j1) context2.get(j1.a.f37523a);
                    } else {
                        j1Var = null;
                    }
                } else {
                    j1Var = null;
                }
                if (j1Var != null && !j1Var.isActive()) {
                    CancellationException cancellationExceptionQ = j1Var.q();
                    a(objG, cancellationExceptionQ);
                    cVar.resumeWith(new cc.k.a(cancellationExceptionQ));
                } else if (thD != null) {
                    cVar.resumeWith(new cc.k.a(thD));
                } else {
                    cVar.resumeWith(e(objG));
                }
                cc.r rVar = cc.r.f5602a;
                if (i2VarC == null || i2VarC.m0()) {
                    ed.b0.a(context, objB);
                }
                try {
                    aVar3.getClass();
                    aVar2 = cc.r.f5602a;
                } catch (Throwable th2) {
                    aVar2 = new cc.k.a(th2);
                }
                f(null, cc.k.a(aVar2));
            } catch (Throwable th3) {
                if (i2VarC == null || i2VarC.m0()) {
                    ed.b0.a(context, objB);
                }
                throw th3;
            }
        } catch (Throwable th4) {
            try {
                aVar3.getClass();
                aVar = cc.r.f5602a;
            } catch (Throwable th5) {
                aVar = new cc.k.a(th5);
            }
            f(th4, cc.k.a(aVar));
        }
    }
}
