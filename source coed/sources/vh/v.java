package vh;

import ah.e2;
import android.app.Activity;
import java.lang.ref.WeakReference;
import kg.g3;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class v implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f36012a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.y f36013b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ kg.k f36014c;

    public v(WeakReference weakReference, kotlin.jvm.internal.y yVar, kg.k kVar) {
        this.f36012a = weakReference;
        this.f36013b = yVar;
        this.f36014c = kVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String string;
        Activity activity;
        kg.k kVar = this.f36014c;
        kotlin.jvm.internal.y yVar = this.f36013b;
        try {
            WeakReference weakReference = this.f36012a;
            if (weakReference != null && ((activity = (Activity) weakReference.get()) == null || activity.isFinishing())) {
                return;
            }
            if (yVar.f27029a == 0) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
            } else {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.files_were_imported) + " (" + yVar.f27029a + ")";
            }
            boolean z10 = m1.f35931a;
            m1.B(kVar.f26826a, string, null);
            if (yVar.f27029a > 0) {
                g3.a.c(g3.f26686i, g3.f26667e1, "app-scoped");
                e2 e2Var = e2.f761a;
                ah.s sVar = new ah.s(0);
                e2Var.getClass();
                e2.e(500, sVar);
            }
            pc.a<cc.r> aVar = kVar.j;
            if (aVar != null) {
                aVar.invoke();
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
