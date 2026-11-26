package m7;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class g implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f28263a;

    public g(b bVar) {
        this.f28263a = bVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        b bVar = this.f28263a;
        k7.d dVarP = bVar.p();
        if (dVarP == null || !dVarP.j()) {
            return;
        }
        if (!dVarP.y()) {
            dVarP.r(dVarP.d() + 30000);
            return;
        }
        long jD = dVarP.d();
        bg.g gVar = bVar.f28256e;
        dVarP.r(Math.min(jD + 30000, gVar.g() + ((long) gVar.d())));
    }
}
