package jg;

import ah.m3;
import ah.w4;
import android.view.SurfaceView;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import java.io.IOException;
import oh.d4;
import org.json.JSONException;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f1 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25677a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25678b;

    public /* synthetic */ f1(Object obj, int i10) {
        this.f25677a = i10;
        this.f25678b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View.OnClickListener
    public final void onClick(View view) throws JSONException, IOException {
        String str;
        switch (this.f25677a) {
            case 0:
                j1 j1Var = (j1) this.f25678b;
                cc.j<? extends ng.c, ng.e> jVar = j1Var.f25703b0;
                if (jVar != null) {
                    ng.c cVar = (ng.c) jVar.f5588a;
                    ng.e eVar = (ng.e) jVar.f5589b;
                    tg.h hVar = j1Var.f25702a0;
                    if (hVar != null) {
                        hVar.j();
                    }
                    SurfaceView surfaceView = j1Var.Z;
                    if (surfaceView != null) {
                        surfaceView.setAlpha(0.0f);
                    }
                    FragmentActivity fragmentActivityD = j1Var.d();
                    if (cVar != null) {
                        str = cVar.f29019c;
                    } else {
                        ng.c cVar2 = eVar.f29048f;
                        str = cVar2 != null ? cVar2.f29019c : null;
                    }
                    nh.u.a.a(fragmentActivityD, 0, eVar, null, new Bread(str, eVar.f29043a), 0L, null, false, false, 0, 992);
                    break;
                }
                break;
            case 1:
                ((m3) this.f25678b).invoke(view);
                break;
            case 2:
                d4 d4Var = (d4) this.f25678b;
                ag.g0.d(new w4(3, d4Var, new sh.x(d4Var.K())));
                break;
            default:
                sh.b0 b0Var = (sh.b0) this.f25678b;
                b0Var.f32703b += b0Var.f32704c;
                b0Var.d();
                break;
        }
    }
}
