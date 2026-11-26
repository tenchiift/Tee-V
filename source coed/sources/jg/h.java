package jg;

import ah.v2;
import android.app.Activity;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import studio.scillarium.ottnavigator.ui.views.StackedIconView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25683a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25684b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25685c;

    public /* synthetic */ h(int i10, Object obj, Object obj2) {
        this.f25683a = i10;
        this.f25684b = obj;
        this.f25685c = obj2;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        ShowDescriptionView showDescriptionView;
        int i10 = this.f25683a;
        Object obj2 = this.f25685c;
        Object obj3 = this.f25684b;
        switch (i10) {
            case 0:
                StackedIconView stackedIconView = (StackedIconView) obj3;
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) obj2;
                hh.o oVar = (hh.o) obj;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                if (oVar != null) {
                    StackedIconView.a(stackedIconView, "epg", 1106, null, new v2(cVar, 3), 12);
                } else {
                    stackedIconView.b("epg");
                }
                break;
            default:
                th.m.a aVar = (th.m.a) obj2;
                if (((th.m) obj3).f34518b.b(obj) && (showDescriptionView = aVar.f34527g) != null) {
                    ShowDescriptionView.b(showDescriptionView, obj, null, 14);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
