package m7;

import android.view.View;
import k7.m;

/* JADX INFO: loaded from: classes.dex */
public final class e implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f28261a;

    public e(b bVar) {
        this.f28261a = bVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        k7.d dVarP = this.f28261a.p();
        if (dVarP == null || !dVarP.j()) {
            return;
        }
        t7.g.b("Must be called from the main thread.");
        if (dVarP.A()) {
            k7.d.B(new m(dVarP));
        } else {
            k7.d.u();
        }
    }
}
