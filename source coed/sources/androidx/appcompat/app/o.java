package androidx.appcompat.app;

import android.view.ViewGroup;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public final class o implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ AppCompatDelegateImpl f1441a;

    public class a extends ag.w {
        public a() {
        }

        @Override // ag.w, t0.q0
        public final void a() {
            o.this.f1441a.f1322v.setVisibility(0);
        }

        @Override // t0.q0
        public final void b() {
            AppCompatDelegateImpl appCompatDelegateImpl = o.this.f1441a;
            appCompatDelegateImpl.f1322v.setAlpha(1.0f);
            appCompatDelegateImpl.f1325y.d(null);
            appCompatDelegateImpl.f1325y = null;
        }
    }

    public o(AppCompatDelegateImpl appCompatDelegateImpl) {
        this.f1441a = appCompatDelegateImpl;
    }

    @Override // java.lang.Runnable
    public final void run() {
        ViewGroup viewGroup;
        AppCompatDelegateImpl appCompatDelegateImpl = this.f1441a;
        appCompatDelegateImpl.f1323w.showAtLocation(appCompatDelegateImpl.f1322v, 55, 0, 0);
        p0 p0Var = appCompatDelegateImpl.f1325y;
        if (p0Var != null) {
            p0Var.b();
        }
        if (!appCompatDelegateImpl.A || (viewGroup = appCompatDelegateImpl.B) == null || !viewGroup.isLaidOut()) {
            appCompatDelegateImpl.f1322v.setAlpha(1.0f);
            appCompatDelegateImpl.f1322v.setVisibility(0);
            return;
        }
        appCompatDelegateImpl.f1322v.setAlpha(0.0f);
        p0 p0VarA = i0.a(appCompatDelegateImpl.f1322v);
        p0VarA.a(1.0f);
        appCompatDelegateImpl.f1325y = p0VarA;
        p0VarA.d(new a());
    }
}
