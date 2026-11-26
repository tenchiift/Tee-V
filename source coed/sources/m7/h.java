package m7;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class h implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f28264a;

    public h(b bVar) {
        this.f28264a = bVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        b bVar = this.f28264a;
        k7.d dVarP = bVar.p();
        if (dVarP == null || !dVarP.j()) {
            return;
        }
        if (!dVarP.y()) {
            dVarP.r(dVarP.d() - 30000);
            return;
        }
        long jD = dVarP.d();
        bg.g gVar = bVar.f28256e;
        dVarP.r(Math.max(jD - 30000, gVar.g() + ((long) gVar.e())));
    }
}
