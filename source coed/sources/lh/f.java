package lh;

import ah.c5;
import ah.e2;
import ah.i0;
import ah.m2;
import android.app.Activity;
import java.util.ArrayList;
import oh.i1;
import sh.a3;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27928a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27929b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f27930c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f27931d;

    public /* synthetic */ f(Object obj, Object obj2, Object obj3, int i10) {
        this.f27928a = i10;
        this.f27929b = obj;
        this.f27930c = obj2;
        this.f27931d = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f27928a;
        Object obj = this.f27931d;
        Object obj2 = this.f27930c;
        Object obj3 = this.f27929b;
        switch (i10) {
            case 0:
                LauncherButtons launcherButtons = (LauncherButtons) obj2;
                studio.scillarium.ottnavigator.c cVar = launcherButtons.f33644b;
                LauncherButtons.i iVar = (LauncherButtons.i) obj;
                boolean z10 = m1.f35931a;
                if (((LauncherButtons.LauncherView) obj3).isInTouchMode()) {
                    m1.f35935e = true;
                }
                cVar.W();
                iVar.f33657e.invoke(launcherButtons.f33643a, cVar);
                break;
            case 1:
                oh.u.a((ng.c) obj3, (Activity) obj2, (pc.a) obj);
                break;
            case 2:
                ng.c cVar2 = (ng.c) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String strC = a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_channels), "/", cVar2.f29018b);
                e2.f761a.getClass();
                ((oh.b0) obj3).p((Activity) obj2, strC, i0.l(e2.f765e, cVar2, false, 58));
                break;
            case 3:
                ((i1) obj3).a((ArrayList) obj2, (hh.v.b) obj, null);
                break;
            case 4:
                f fVar = (f) obj2;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                new a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.add_new_item), false, null, 14).q((Activity) obj3, new m2(fVar, 13), new mg.s(3, fVar, (oh.p) obj));
                break;
            default:
                wh.e eVar = (wh.e) obj3;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password);
                ah.a.f(9607841841152L, xa.j.f36808a);
                new a3(string, false, null, 6).q(eVar.f36444a, new c5(eVar, 16), new bg.e(eVar, (String) obj2, (String) obj));
                break;
        }
        return cc.r.f5602a;
    }
}
