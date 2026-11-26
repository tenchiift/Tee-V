package uh;

import ag.g0;
import ag.h0;
import android.app.Dialog;
import android.view.View;
import android.widget.TextView;
import cc.n;
import java.io.IOException;
import kg.g3;
import net.steamcrafted.materialiconlib.MaterialIconView;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.CurrentShowView;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public final class c extends b {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CurrentShowView f34798h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f34799i;
    public final TextView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final MaterialIconView f34800k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final View f34801l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ch.g f34802m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ng.h f34803n;

    public c(Dialog dialog) {
        super(dialog, R.id.current);
        this.f34798h = (CurrentShowView) this.f34791a.findViewById(R.id.current_show);
        this.f34799i = (TextView) this.f34791a.findViewById(R.id.current_show_title);
        this.j = (TextView) this.f34791a.findViewById(R.id.current_show_time_details);
        this.f34800k = (MaterialIconView) this.f34791a.findViewById(R.id.current_show_type);
        View viewFindViewById = this.f34791a.findViewById(R.id.current_line_unfold);
        this.f34801l = viewFindViewById;
        if (g3.f26691i4.l(true)) {
            return;
        }
        viewFindViewById.setVisibility(8);
    }

    @Override // uh.b
    public final void b(d dVar, ng.h hVar) throws IOException {
        String strM;
        this.f34803n = hVar;
        ch.g gVar = this.f34802m;
        if (gVar != null) {
            gVar.invoke(hVar);
        }
        TextView textView = this.j;
        CurrentShowView currentShowView = this.f34798h;
        TextView textView2 = this.f34799i;
        MaterialIconView materialIconView = this.f34800k;
        if (hVar == null || hVar.x()) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            textView2.setText(studio.scillarium.ottnavigator.b.a.a().getString(R.string.no_teleguide));
            currentShowView.setVisibility(8);
            textView.setText("");
            materialIconView.setVisibility(4);
            return;
        }
        textView2.setText(hVar.r());
        long jU = hVar.u();
        long jV = hVar.v();
        n nVar = g0.f588c;
        long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
        currentShowView.b(hVar, jU <= jCurrentTimeMillis && jCurrentTimeMillis <= jV);
        long jU2 = hVar.u();
        long jV2 = hVar.v();
        long jCurrentTimeMillis2 = System.currentTimeMillis() + g0.f586a;
        if (jU2 <= jCurrentTimeMillis2 && jCurrentTimeMillis2 <= jV2) {
            materialIconView.setVisibility(4);
            long jV3 = (hVar.v() - (System.currentTimeMillis() + g0.f586a)) / h0.t(1);
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            strM = jV3 + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.minutes);
        } else if (System.currentTimeMillis() + g0.f586a < hVar.u()) {
            materialIconView.setIcon(1676);
            materialIconView.setVisibility(0);
            strM = j1.g((hVar.u() - (System.currentTimeMillis() + g0.f586a)) / h0.t(1), dVar.f34804a.getResources());
        } else {
            materialIconView.setIcon(729);
            materialIconView.setVisibility(0);
            strM = j1.m(hVar.u());
        }
        textView.setText(strM);
    }
}
