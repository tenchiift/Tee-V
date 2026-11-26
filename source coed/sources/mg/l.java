package mg;

import ag.g0;
import android.app.Activity;
import java.lang.ref.WeakReference;
import og.a0;
import oh.h3;
import studio.scillarium.ottnavigator.EditProviderActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class l implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f28415a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a0.a f28416b;

    public l(Activity activity, a0.a aVar) {
        this.f28415a = activity;
        this.f28416b = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            WeakReference<h3> weakReference = EditProviderActivity.f33392m;
            Activity activity = this.f28415a;
            a0.a aVar = this.f28416b;
            og.v vVar = aVar.f29896l;
            if (vVar == null) {
                vVar = null;
            }
            EditProviderActivity.a.a(activity, vVar, aVar, null);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
