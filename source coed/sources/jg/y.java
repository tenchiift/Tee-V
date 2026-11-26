package jg;

import ah.b5;
import ah.i4;
import ah.l4;
import ah.t2;
import ah.x3;
import android.app.Activity;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import java.util.Iterator;
import kg.g3;
import kg.i3;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LauncherButtons;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25810a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25811b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25812c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f25813d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f25814e;

    public /* synthetic */ y(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f25810a = i10;
        this.f25811b = obj;
        this.f25812c = obj2;
        this.f25813d = obj3;
        this.f25814e = obj4;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0059  */
    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f25810a;
        int i11 = 2;
        Object obj = this.f25814e;
        Object obj2 = this.f25813d;
        Object obj3 = this.f25812c;
        Object obj4 = this.f25811b;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.c.a aVar = (studio.scillarium.ottnavigator.c.a) obj3;
                studio.scillarium.ottnavigator.c.b bVar = (studio.scillarium.ottnavigator.c.b) obj2;
                FragmentActivity fragmentActivity = (FragmentActivity) obj;
                boolean z10 = vh.m1.f35931a;
                View view = ((studio.scillarium.ottnavigator.c.C0349c) obj4).itemView;
                if (view != null && view.isInTouchMode()) {
                    vh.m1.f35935e = true;
                }
                pc.l<Activity, cc.r> lVar = aVar.f33484a.f33480j0.get(bVar);
                if (lVar == null) {
                    return null;
                }
                lVar.invoke(fragmentActivity);
                return cc.r.f5602a;
            case 1:
                final i3 i3Var = (i3) obj4;
                String str = (String) obj3;
                final LauncherButtons.t tVar = (LauncherButtons.t) obj2;
                String str2 = (String) obj;
                if (tVar == null) {
                    tVar = new LauncherButtons.t(str2, null, null);
                }
                sh.h hVar = new sh.h(str, new i4(i3Var, 6), 4);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_modifications), null, null, false, false, new gg.a(74), null, null, null, null, null, false, null, null, false, new b5(4, tVar, i3Var), 65502);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_center), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(tVar.f33662b, Boolean.TRUE)), false, null, null, false, new t2(i11, tVar, i3Var), 64510);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_bottom), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(tVar.f33662b, Boolean.FALSE)), false, null, null, false, new l4(1, tVar, i3Var), 64510);
                hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_sort_order));
                Iterator it = new uc.f(1, 10, 1).iterator();
                while (((uc.e) it).f34761c) {
                    final int iNextInt = ((uc.e) it).nextInt();
                    String strValueOf = String.valueOf(iNextInt);
                    Integer num = tVar.f33663c;
                    sh.h.d(hVar, strValueOf, null, null, false, false, null, null, null, null, null, Boolean.valueOf(num != null && num.intValue() == iNextInt), false, null, null, false, new pc.a() { // from class: kg.h3
                        @Override // pc.a
                        public final Object invoke() {
                            Integer numValueOf = Integer.valueOf(iNextInt);
                            LauncherButtons.t tVar2 = tVar;
                            tVar2.f33663c = numValueOf;
                            i3 i3Var2 = i3Var;
                            i3Var2.b(tVar2);
                            i3Var2.a();
                            return cc.r.f5602a;
                        }
                    }, 64510);
                }
                hVar.g(i3Var.f26811a);
                return cc.r.f5602a;
            default:
                Activity activity = (Activity) obj4;
                oh.c cVar = new oh.c(activity, (ng.c) obj3, (pc.a) obj2, (pc.l) obj, 0);
                if (g3.Y.l(true)) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.a().l()) {
                        cc.n nVar = x3.f1092a;
                        if (x3.c(2)) {
                            boolean z11 = vh.m1.f35931a;
                            vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                            x3.d(activity, 2, true, new ng.a(cVar, 1));
                        } else {
                            cVar.invoke();
                        }
                    } else {
                        cVar.invoke();
                    }
                } else {
                    cVar.invoke();
                }
                return cc.r.f5602a;
        }
    }
}
