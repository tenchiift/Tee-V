package com.google.android.material.datepicker;

import ag.h0;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.Arrays;
import java.util.Iterator;
import oh.p3;
import sh.g4;
import sh.h2;
import sh.r2;
import sh.w4;
import studio.scillarium.ottnavigator.R;
import vh.j1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f11714a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f11715b;

    public /* synthetic */ p(Object obj, int i10) {
        this.f11714a = i10;
        this.f11715b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f11714a) {
            case 0:
                s sVar = (s) this.f11715b;
                Iterator<View.OnClickListener> it = sVar.f11724m0.iterator();
                while (it.hasNext()) {
                    it.next().onClick(view);
                }
                sVar.P(false, false);
                break;
            case 1:
                p3 p3Var = (p3) this.f11715b;
                sh.h hVar = new sh.h((String) null, (pc.a) null, 6);
                int i10 = 1;
                Iterator it2 = Arrays.asList(2, 4, 8, -2, -4, -8).iterator();
                while (it2.hasNext()) {
                    int iIntValue = ((Number) it2.next()).intValue();
                    String str = iIntValue > 0 ? "+" : aw.ky;
                    int iAbs = Math.abs(iIntValue);
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours);
                    String strN = j1.n(h0.s(Integer.valueOf(iIntValue)) + p3Var.f30534g);
                    String strF = j1.f(h0.s(Integer.valueOf(iIntValue)) + p3Var.f30534g, j1.f35898a);
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append(str);
                    sb2.append(iAbs);
                    sb2.append(" ");
                    sb2.append(string);
                    sb2.append(" [");
                    sh.h.d(hVar, androidx.transition.j.g(sb2, strN, ", ", strF, "]"), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new nh.n(iIntValue, i10, p3Var), 65534);
                }
                hVar.g(p3Var.f30528a);
                break;
            case 2:
                ((androidx.appcompat.app.w) this.f11715b).dismiss();
                break;
            case 3:
                ((h2) this.f11715b).d();
                break;
            case 4:
                ((r2) this.f11715b).c("future", false);
                break;
            default:
                w4 w4Var = ((g4) this.f11715b).f32751b;
                (w4Var != null ? w4Var : null).dismiss();
                break;
        }
    }
}
