package com.google.android.material.datepicker;

import ah.e2;
import ah.i0;
import android.view.View;
import android.widget.TextView;
import kg.e3;
import oh.p3;
import sh.h2;
import sh.r2;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class q implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f11716a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f11717b;

    public /* synthetic */ q(Object obj, int i10) {
        this.f11716a = i10;
        this.f11717b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f11716a) {
            case 0:
                s sVar = (s) this.f11717b;
                sVar.L0.setEnabled(sVar.R().A());
                sVar.J0.toggle();
                sVar.f11735y0 = sVar.f11735y0 == 1 ? 0 : 1;
                sVar.V(sVar.J0);
                sVar.U();
                break;
            case 1:
                p3 p3Var = (p3) this.f11717b;
                ng.c cVar = null;
                sh.h hVar = new sh.h(p3Var.f30529b.getText().toString(), (pc.a) null, 6);
                e2.f761a.getClass();
                for (ng.c cVar2 : i0.j(e2.f765e, 7)) {
                    String str = cVar2.f29018b;
                    String str2 = cVar2.f29019c;
                    ng.c cVar3 = p3Var.j;
                    if (cVar3 == null) {
                        cVar3 = cVar;
                    }
                    sh.h.d(hVar, str, null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(str2, cVar3.f29019c)), false, null, null, false, new lh.r(4, p3Var, cVar2), 64510);
                    cVar = cVar;
                }
                hVar.g(p3Var.f30528a);
                break;
            case 2:
                PlayerActivity playerActivity = ((PlayerHud) this.f11717b).f33768s;
                if (playerActivity == null) {
                    playerActivity = null;
                }
                nh.l lVar = playerActivity.H;
                if (lVar == null) {
                    lVar = null;
                }
                lVar.e(e3.M, null);
                break;
            case 3:
                sh.v vVar = (sh.v) this.f11717b;
                TextView textView = vVar.f33312f;
                if (textView == null) {
                    textView = null;
                }
                CharSequence text = textView.getText();
                if (text.length() > 0) {
                    TextView textView2 = vVar.f33312f;
                    (textView2 != null ? textView2 : null).setText(xc.o.q0(text, text.length() - 1));
                    vVar.a(false);
                }
                break;
            case 4:
                ((h2) this.f11717b).o();
                break;
            case 5:
                ((r2) this.f11717b).c("vod", true);
                break;
            default:
                ((uh.g) this.f11717b).e();
                break;
        }
    }
}
