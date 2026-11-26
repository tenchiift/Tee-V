package rh;

import ag.g0;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final class u implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ShowDescriptionView f32257a;

    public u(ShowDescriptionView showDescriptionView) {
        this.f32257a = showDescriptionView;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.lang.Runnable
    public final void run() {
        tg.h hVar;
        cc.o<Integer, Integer, Double> oVarG;
        ShowDescriptionView showDescriptionView = this.f32257a;
        try {
            View videoPreview = showDescriptionView.getVideoPreview();
            if (videoPreview != null) {
                videoPreview.setAlpha(1.0f);
            }
            ImageView poster = showDescriptionView.getPoster();
            if (poster != null) {
                poster.setVisibility(showDescriptionView.getPosterAllowedAlways() ? 4 : 8);
            }
            TextView textView = showDescriptionView.A;
            if (textView == null || (hVar = showDescriptionView.f33812f) == null || (oVarG = hVar.g()) == null) {
                return;
            }
            cc.j jVar = new cc.j(oVarG.f5598a, oVarG.f5599b);
            Double d10 = (Double) oVarG.f5600c;
            tg.h hVar2 = showDescriptionView.f33812f;
            textView.setText(new qg.a(jVar, null, d10, null, hVar2 != null ? hVar2.c() : null, null, null, 1002).a(showDescriptionView.getContext()));
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
