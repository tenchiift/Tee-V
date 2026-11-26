package h3;

import android.graphics.Bitmap;
import android.os.Looper;
import android.view.View;
import zc.b1;
import zc.c0;
import zc.k0;
import zc.r0;
import zc.z1;

/* JADX INFO: loaded from: classes.dex */
public final class t implements View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f23821a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public r f23822b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public z1 f23823c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public s f23824d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f23825e;

    @ic.e(c = "coil.request.ViewTargetRequestManager$dispose$1", f = "ViewTargetRequestManager.kt", l = {}, m = "invokeSuspend")
    public static final class a extends ic.i implements pc.p<c0, gc.d<? super cc.r>, Object> {
        public a(gc.d<? super a> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
            return t.this.new a(dVar);
        }

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            return ((a) create((c0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            cc.l.a(obj);
            t tVar = t.this;
            s sVar = tVar.f23824d;
            if (sVar != null) {
                androidx.lifecycle.k kVar = sVar.f23819d;
                sVar.f23820e.a(null);
                j3.c<?> cVar = sVar.f23818c;
                if (cVar instanceof androidx.lifecycle.q) {
                    kVar.c((androidx.lifecycle.q) cVar);
                }
                kVar.c(sVar);
            }
            tVar.f23824d = null;
            return cc.r.f5602a;
        }
    }

    public t(View view) {
        this.f23821a = view;
    }

    public final synchronized void a() {
        try {
            z1 z1Var = this.f23823c;
            if (z1Var != null) {
                z1Var.a(null);
            }
            b1 b1Var = b1.f37469a;
            gd.c cVar = r0.f37554a;
            this.f23823c = zc.f.b(b1Var, ed.r.f22573a.T(), new a(null), 2);
            this.f23822b = null;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final synchronized r b(k0 k0Var) {
        r rVar = this.f23822b;
        if (rVar != null) {
            Bitmap.Config[] configArr = m3.j.f28036a;
            if (kotlin.jvm.internal.l.a(Looper.myLooper(), Looper.getMainLooper()) && this.f23825e) {
                this.f23825e = false;
                return rVar;
            }
        }
        z1 z1Var = this.f23823c;
        if (z1Var != null) {
            z1Var.a(null);
        }
        this.f23823c = null;
        r rVar2 = new r(this.f23821a, k0Var);
        this.f23822b = rVar2;
        return rVar2;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        s sVar = this.f23824d;
        if (sVar == null) {
            return;
        }
        this.f23825e = true;
        sVar.f23816a.a(sVar.f23817b);
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        s sVar = this.f23824d;
        if (sVar != null) {
            androidx.lifecycle.k kVar = sVar.f23819d;
            sVar.f23820e.a(null);
            j3.c<?> cVar = sVar.f23818c;
            if (cVar instanceof androidx.lifecycle.q) {
                kVar.c((androidx.lifecycle.q) cVar);
            }
            kVar.c(sVar);
        }
    }
}
