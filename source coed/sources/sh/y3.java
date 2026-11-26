package sh;

import android.app.Activity;
import android.util.LruCache;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y3 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33371a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f33372b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f33373c;

    public /* synthetic */ y3(int i10, Object obj, Object obj2) {
        this.f33371a = i10;
        this.f33372b = obj;
        this.f33373c = obj2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f33371a;
        Object obj = this.f33373c;
        Object obj2 = this.f33372b;
        switch (i10) {
            case 0:
                p3 p3Var = (p3) obj2;
                Activity activity = p3Var.f33086a;
                ng.h hVar = (ng.h) obj;
                LruCache<String, cc.j<Long, ng.h>> lruCache = p3.f33085v;
                p3.a.a();
                cc.j<? extends ng.c, ng.e> jVar = p3Var.f33098n;
                pc.r<ng.c, ng.e, ng.h, Long, cc.r> rVar = p3Var.f33090e;
                ShowDescriptionView showDescriptionView = p3Var.f33092g;
                ng.e eVar = (ng.e) jVar.f5589b;
                if (eVar != null) {
                    long jV = hVar.v();
                    cc.n nVar = ag.g0.f588c;
                    if (jV < System.currentTimeMillis() + ag.g0.f586a) {
                        ah.r0.b bVar = ah.r0.f995a;
                        cc.j jVarB = ah.r0.b(activity, eVar, hVar.A());
                        if (jVarB != null) {
                            fg.c cVar = (fg.c) jVarB.f5588a;
                            ng.e eVar2 = (ng.e) jVarB.f5589b;
                            og.b0.m("archive_show", cVar.f22868a);
                            if (showDescriptionView != null) {
                                showDescriptionView.k();
                            }
                            rVar.a(p3Var.f33098n.f5588a, eVar2, new ng.h(cVar), 0L);
                        }
                    } else if (hVar.u() >= System.currentTimeMillis() + ag.g0.f586a) {
                        new r(hVar, activity).a();
                    } else if (!eVar.f29052k) {
                        if (showDescriptionView != null) {
                            showDescriptionView.k();
                        }
                        p3Var.f33089d.invoke(p3Var.f33098n.f5588a, eVar);
                    } else {
                        og.b0.m("archive_show", hVar.k());
                        if (showDescriptionView != null) {
                            showDescriptionView.k();
                        }
                        rVar.a(p3Var.f33098n.f5588a, eVar, hVar, 0L);
                    }
                    break;
                }
                break;
            case 1:
                i4 i4Var = (i4) obj;
                oh.u3.b((FragmentActivity) obj2, i4Var.f32905e, null, i4Var.f32906f, null, 20);
                break;
            default:
                ((th.h) obj2).f34532d.invoke((ng.e) obj);
                break;
        }
    }
}
