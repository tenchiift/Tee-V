package androidx.appcompat.app;

import android.view.View;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public final class p extends ag.w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ AppCompatDelegateImpl f1443a;

    public p(AppCompatDelegateImpl appCompatDelegateImpl) {
        this.f1443a = appCompatDelegateImpl;
    }

    @Override // ag.w, t0.q0
    public final void a() {
        AppCompatDelegateImpl appCompatDelegateImpl = this.f1443a;
        appCompatDelegateImpl.f1322v.setVisibility(0);
        if (appCompatDelegateImpl.f1322v.getParent() instanceof View) {
            View view = (View) appCompatDelegateImpl.f1322v.getParent();
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            i0.c.c(view);
        }
    }

    @Override // t0.q0
    public final void b() {
        AppCompatDelegateImpl appCompatDelegateImpl = this.f1443a;
        appCompatDelegateImpl.f1322v.setAlpha(1.0f);
        appCompatDelegateImpl.f1325y.d(null);
        appCompatDelegateImpl.f1325y = null;
    }
}
