package m7;

import android.view.View;
import k7.l;

/* JADX INFO: loaded from: classes.dex */
public final class f implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f28262a;

    public f(b bVar) {
        this.f28262a = bVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        k7.d dVarP = this.f28262a.p();
        if (dVarP == null || !dVarP.j()) {
            return;
        }
        t7.g.b("Must be called from the main thread.");
        if (dVarP.A()) {
            k7.d.B(new l(dVarP));
        } else {
            k7.d.u();
        }
    }
}
