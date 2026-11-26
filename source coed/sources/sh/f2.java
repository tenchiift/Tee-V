package sh;

import android.app.Activity;
import com.applovin.impl.v8;
import com.applovin.sdk.AppLovinEventTypes;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class f2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final og.p f32785a = new og.p(13);

    /* JADX WARN: Code duplicated, block: B:47:0x0252  */
    /* JADX WARN: Multi-variable type inference failed */
    public static void a(final Activity activity, final pc.a aVar, final ah.u3 u3Var, boolean z10) throws Throwable {
        og.p pVar;
        studio.scillarium.ottnavigator.c cVarP;
        WeakReference<androidx.fragment.app.c> weakReference;
        Throwable th2 = null;
        h hVar = new h((String) (null == true ? 1 : 0), (pc.a) (null == true ? 1 : 0), 2);
        og.p pVar2 = f32785a;
        int i10 = 7;
        if (((Boolean) pVar2.invoke(AppLovinEventTypes.USER_EXECUTED_SEARCH)).booleanValue()) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_search), null, null, false, false, null, 840, null, null, null, null, false, null, null, false, new ag.h(i10, activity, u3Var), 65470);
        }
        boolean zBooleanValue = ((Boolean) pVar2.invoke("live")).booleanValue();
        int i11 = R.string.menu_live;
        if (zBooleanValue && !z10) {
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (!(((mainActivity == null || (cVarP = mainActivity.p()) == null || (weakReference = cVarP.f33473c0) == null) ? null : weakReference.get()) instanceof jg.j1)) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live), null, null, false, false, new gg.a(15), null, null, null, null, null, false, null, null, false, new ah.z0(11, u3Var, activity), 65502);
            }
        }
        final int i12 = 1;
        int i13 = 0;
        if (((Boolean) pVar2.invoke("qs")).booleanValue() && z10) {
            og.a0 a0Var = og.a0.f29882a;
            if (og.a0.h() && kg.g3.S2.l(true)) {
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live), null, null, false, false, new gg.a(15), null, null, null, null, null, false, null, null, false, new e2(aVar, i13), 65502);
                int i14 = 0;
                for (Object obj : og.a0.f29884c) {
                    int i15 = i14 + 1;
                    if (i14 < 0) {
                        Throwable th3 = th2;
                        dc.l.N();
                        throw th3;
                    }
                    og.a0.a aVar2 = (og.a0.a) obj;
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    Throwable th4 = th2;
                    String strD = v8.d(studio.scillarium.ottnavigator.b.a.a().getString(i11), " (", aVar2.f29889d, ")");
                    boolean z11 = vh.m1.f35931a;
                    h.d(hVar, strD, null, null, false, true, new gg.a(vh.m1.s(i14)), null, null, null, null, null, false, null, null, false, new ah.b1(i10, aVar2, aVar), 65486);
                    i14 = i15;
                    th2 = th4;
                    i11 = R.string.menu_live;
                }
            }
        }
        if (((Boolean) pVar2.invoke("archive")).booleanValue()) {
            og.a0 a0Var2 = og.a0.f29882a;
            if (og.a0.f() && kg.g3.B1.l(true)) {
                if (((int) kg.g3.C3.t(true)) >= 0) {
                    studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                    h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_vr_continue), null, null, false, true, null, 337, null, null, null, null, false, null, null, false, new oh.y2(activity, u3Var, aVar), 65454);
                }
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                pVar = pVar2;
                h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_movies), null, null, false, true, null, 565, null, null, null, null, false, null, null, false, new pc.a() { // from class: sh.c2
                    @Override // pc.a
                    public final Object invoke() {
                        switch (i12) {
                            case 0:
                                pc.a aVar3 = u3Var;
                                if (aVar3 != null) {
                                    aVar3.invoke();
                                }
                                Activity activity2 = activity;
                                new w(new th.h(activity2, new ah.w3(1, activity2, aVar)), null, new nh.k(activity2, 2), 2).m(activity2);
                                break;
                            default:
                                pc.a aVar4 = u3Var;
                                if (aVar4 != null) {
                                    aVar4.invoke();
                                }
                                Activity activity3 = activity;
                                new w(new th.a(activity3, new ah.l4(6, activity3, aVar)), new ah.j1(activity3, 1), null, 4).m(activity3);
                                break;
                        }
                        return cc.r.f5602a;
                    }
                }, 65454);
                h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_tv_series), null, null, false, true, null, 565, null, null, null, null, false, null, null, false, new oh.r(activity, u3Var, aVar), 65454);
                hVar = hVar;
            } else {
                pVar = pVar2;
            }
        } else {
            pVar = pVar2;
        }
        if (((Boolean) pVar.invoke("recent")).booleanValue() && ((int) kg.g3.f26674f3.t(true)) >= 0) {
            studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
            h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recent_channels), null, null, false, true, null, 729, null, null, null, null, false, null, null, false, new kg.s0(u3Var, activity, aVar, 3), 65454);
        }
        if (((Boolean) pVar.invoke("js")).booleanValue()) {
            studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
            final int i16 = 0;
            h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.streams_just_started), null, null, false, true, new gg.a(96), null, null, null, null, null, false, null, null, false, new pc.a() { // from class: sh.c2
                @Override // pc.a
                public final Object invoke() {
                    switch (i16) {
                        case 0:
                            pc.a aVar3 = u3Var;
                            if (aVar3 != null) {
                                aVar3.invoke();
                            }
                            Activity activity2 = activity;
                            new w(new th.h(activity2, new ah.w3(1, activity2, aVar)), null, new nh.k(activity2, 2), 2).m(activity2);
                            break;
                        default:
                            pc.a aVar4 = u3Var;
                            if (aVar4 != null) {
                                aVar4.invoke();
                            }
                            Activity activity3 = activity;
                            new w(new th.a(activity3, new ah.l4(6, activity3, aVar)), new ah.j1(activity3, 1), null, 4).m(activity3);
                            break;
                    }
                    return cc.r.f5602a;
                }
            }, 65486);
        }
        if (((Boolean) pVar.invoke("qs")).booleanValue()) {
            og.a0 a0Var3 = og.a0.f29882a;
            if (og.a0.h() && kg.g3.S2.l(true)) {
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l()) {
                    h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider), null, null, false, true, null, 1248, null, null, null, null, false, null, null, false, new jg.y0(7, activity, aVar), 65454);
                }
            }
        }
        if (((Boolean) pVar.invoke("settings")).booleanValue() && ((int) kg.g3.f26778y0.t(true)) >= 0) {
            studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
            h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings), null, null, false, false, new gg.a(72), null, null, null, null, null, false, null, null, false, new og.h0(8, u3Var, activity), 65502);
        }
        hVar.g(activity);
    }

    public static /* synthetic */ void b(int i10, Activity activity, pc.a aVar) throws Throwable {
        if ((i10 & 2) != 0) {
            aVar = null;
        }
        a(activity, aVar, null, false);
    }
}
