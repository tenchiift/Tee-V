package m7;

import android.view.View;
import androidx.mediarouter.media.x;
import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;
import j1.p;

/* JADX INFO: loaded from: classes.dex */
public final class i implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f28265a;

    public i(b bVar) {
        this.f28265a = bVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        b bVar = this.f28265a;
        ExpandedControllerActivity expandedControllerActivity = bVar.f28252a;
        k7.d dVarP = bVar.p();
        if (dVarP != null && dVarP.j() && x.e(expandedControllerActivity)) {
            k7.e eVar = new k7.e();
            p pVarG = expandedControllerActivity.g();
            pVarG.getClass();
            androidx.fragment.app.a aVar = new androidx.fragment.app.a(pVarG);
            androidx.fragment.app.c cVarE = expandedControllerActivity.g().E("TRACKS_CHOOSER_DIALOG_TAG");
            if (cVarE != null) {
                aVar.h(cVarE);
            }
            eVar.f25445i0 = false;
            eVar.f25446j0 = true;
            aVar.c(0, eVar, "TRACKS_CHOOSER_DIALOG_TAG", 1);
            eVar.f25444h0 = false;
            eVar.f25440d0 = aVar.f(false);
        }
    }
}
