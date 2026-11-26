package m7;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class d implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f28260a;

    public d(b bVar) {
        this.f28260a = bVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        k7.d dVarP = this.f28260a.p();
        if (dVarP == null || !dVarP.j()) {
            return;
        }
        dVarP.t();
    }
}
