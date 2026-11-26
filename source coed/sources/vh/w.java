package vh;

import android.app.Activity;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class w implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f36016a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ArrayList f36017b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ kg.k f36018c;

    public w(WeakReference weakReference, ArrayList arrayList, kg.k kVar) {
        this.f36016a = weakReference;
        this.f36017b = arrayList;
        this.f36018c = kVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Activity activity;
        ArrayList arrayList = this.f36017b;
        try {
            WeakReference weakReference = this.f36016a;
            if (weakReference != null && ((activity = (Activity) weakReference.get()) == null || activity.isFinishing())) {
                return;
            }
            boolean zIsEmpty = arrayList.isEmpty();
            kg.k kVar = this.f36018c;
            if (!zIsEmpty) {
                x.b(kVar, arrayList);
                return;
            }
            boolean z10 = m1.f35931a;
            Activity activity2 = kVar.f26826a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            m1.B(activity2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found), null);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
