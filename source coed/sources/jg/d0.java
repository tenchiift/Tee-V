package jg;

import java.lang.ref.WeakReference;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class d0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f25669a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.c f25670b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ List f25671c;

    public d0(WeakReference weakReference, studio.scillarium.ottnavigator.c cVar, List list) {
        this.f25669a = weakReference;
        this.f25670b = cVar;
        this.f25671c = list;
    }

    @Override // java.lang.Runnable
    public final void run() {
        androidx.lifecycle.r rVar;
        androidx.lifecycle.k lifecycle;
        androidx.lifecycle.k.b bVarB;
        try {
            WeakReference weakReference = this.f25669a;
            if (weakReference != null && ((rVar = (androidx.lifecycle.r) weakReference.get()) == null || (lifecycle = rVar.getLifecycle()) == null || (bVarB = lifecycle.b()) == null || !bVarB.a(androidx.lifecycle.k.b.f2960e))) {
                return;
            }
            studio.scillarium.ottnavigator.c.T(this.f25670b, this.f25671c);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
