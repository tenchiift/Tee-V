package sh;

import android.view.View;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class v3 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f33324a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p3.j f33325b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ng.e f33326c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ p3.d f33327d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.a0 f33328e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ ng.c f33329f;

    public v3(WeakReference weakReference, p3.j jVar, ng.e eVar, p3.d dVar, kotlin.jvm.internal.a0 a0Var, ng.c cVar) {
        this.f33324a = weakReference;
        this.f33325b = jVar;
        this.f33326c = eVar;
        this.f33327d = dVar;
        this.f33328e = a0Var;
        this.f33329f = cVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.lang.Runnable
    public final void run() {
        View view;
        ng.e eVar = this.f33326c;
        p3.j jVar = this.f33325b;
        try {
            WeakReference weakReference = this.f33324a;
            if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                if (kotlin.jvm.internal.l.a(jVar.f33126k, eVar.f29045c + eVar.f29054m)) {
                    this.f33327d.g(jVar, eVar, (ng.h) this.f33328e.f27018a, this.f33329f);
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
