package jg;

import android.view.SurfaceView;
import android.view.ViewGroup;
import androidx.fragment.app.FragmentActivity;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final class i1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ j1 f25694a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ FragmentActivity f25695b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ng.e f25696c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ ng.c f25697d;

    public i1(j1 j1Var, FragmentActivity fragmentActivity, ng.e eVar, ng.c cVar) {
        this.f25694a = j1Var;
        this.f25695b = fragmentActivity;
        this.f25696c = eVar;
        this.f25697d = cVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        tg.h bVar;
        j1 j1Var = this.f25694a;
        try {
            ViewGroup viewGroup = j1Var.Y;
            if (viewGroup != null) {
                viewGroup.setVisibility(0);
            }
            if (j1Var.f25702a0 == null) {
                SurfaceView surfaceView = j1Var.Z;
                int iP = g3.f26749s4.p();
                FragmentActivity fragmentActivity = this.f25695b;
                if (iP == 1) {
                    bVar = new tg.b(fragmentActivity, g3.f26775x3.l(true));
                } else if (iP != 3) {
                    bVar = iP != 6 ? tg.h.a.a(fragmentActivity) : new tg.a(fragmentActivity);
                } else {
                    bVar = new tg.f(fragmentActivity);
                }
                bVar.f34462b = new h1(j1Var, 0);
                bVar.f34463c = surfaceView;
                bVar.a();
                bVar.f34465e = false;
                j1Var.f25702a0 = bVar;
            }
            j1Var.T(this.f25697d, this.f25696c);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
