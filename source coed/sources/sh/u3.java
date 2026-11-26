package sh;

import android.view.View;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class u3 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f33302a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p3.j f33303b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ng.e f33304c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ p3.d f33305d;

    public u3(WeakReference weakReference, p3.j jVar, ng.e eVar, p3.d dVar) {
        this.f33302a = weakReference;
        this.f33303b = jVar;
        this.f33304c = eVar;
        this.f33305d = dVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view;
        ng.e eVar = this.f33304c;
        p3.j jVar = this.f33303b;
        try {
            WeakReference weakReference = this.f33302a;
            if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                if (kotlin.jvm.internal.l.a(jVar.f33126k, eVar.f29045c + eVar.f29054m)) {
                    this.f33305d.e(jVar, eVar);
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
