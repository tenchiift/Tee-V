package ah;

import android.app.Activity;
import android.os.Build;
import com.ctc.wstx.cfg.XmlConsts;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c4 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f726a;

    public /* synthetic */ c4(int i10) {
        this.f726a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10 = false;
        switch (this.f726a) {
            case 0:
                return Boolean.valueOf(((jh.j) obj).f25967c.f22884r > 0);
            case 1:
                return Boolean.valueOf(((q5.a) obj).f986b);
            case 2:
                return 1105;
            case 3:
                if (!kotlin.jvm.internal.l.a(kg.g3.I.y(true), XmlConsts.XML_SA_NO) && Build.VERSION.SDK_INT >= 23) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 4:
                kg.k kVar = (kg.k) obj;
                Activity activity = kVar.f26826a;
                pc.a<cc.r> aVar = kVar.j;
                a.f(26431228739584L, xa.k.f36809a);
                wh.n0 n0Var = kg.v0.f26937d;
                if (n0Var != null) {
                    n0Var.invoke(activity);
                } else {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    studio.scillarium.ottnavigator.b.a.b().b();
                    HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
                    if (aVar != null) {
                        aVar.invoke();
                    }
                }
                return cc.r.f5602a;
            case 5:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            case 6:
                a.f(203710298849280L, xa.k.f36809a);
                return Boolean.valueOf(kg.a.f26498e);
            case 7:
                a.f(203297981988864L, xa.k.f36809a);
                return 553;
            case 8:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.enable)));
            case 9:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_external_player);
            case 10:
                return "Service";
            case 11:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.no_not_show_poster);
            case 12:
                new hh.e(null).a(true);
                return cc.r.f5602a;
            case 13:
                String[] strArr = xa.k.f36809a;
                a.f(150551488626688L, strArr);
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_child_mode_number);
                a.f(150568668495872L, strArr);
                return string;
            case 14:
                String[] strArr2 = xa.k.f36809a;
                a.f(151595165679616L, strArr2);
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.premium_fea_pre_vid);
                a.f(151612345548800L, strArr2);
                return string2;
            case 15:
                return 773;
            case 16:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_vertical_view_on_phone);
            case 17:
                return Boolean.valueOf(kg.v0.a.f26950n);
            case 18:
                ((Boolean) obj).getClass();
                e2 e2Var = e2.f761a;
                s sVar = new s(0);
                e2Var.getClass();
                e2.e(500, sVar);
                return cc.r.f5602a;
            case 19:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.exit_on_back_press);
            case 20:
                return 340;
            case 21:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode);
            case 22:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_sort_order);
            case 23:
                vh.c0.f35793b = kg.g3.K.l(true);
                return cc.r.f5602a;
            case 24:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap = Collections.singletonMap("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected));
                List listAsList = Arrays.asList(1, 2, 3, 4, 5, 6, 7, 8, 9);
                ArrayList arrayList = new ArrayList(dc.m.O(listAsList));
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    androidx.appcompat.view.menu.r.i(String.valueOf(iIntValue), String.valueOf(iIntValue), arrayList);
                }
                return dc.b0.k(mapSingletonMap, arrayList);
            case 25:
                return dc.s.h0(kg.g3.s(kg.g3.f26725o4, ';'), "\n", null, null, new g4(29), 30);
            case 26:
                if (kg.f3.T.a() || (kg.v0.a.f26952p && !studio.scillarium.ottnavigator.a.f33453f)) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 27:
                kg.k kVar2 = (kg.k) obj;
                Activity activity2 = kVar2.f26826a;
                if (activity2 instanceof PlayerActivity) {
                    int i10 = PlayerActivity.O;
                    ((PlayerActivity) activity2).s(kg.g3.f26737q4.y(true));
                    pc.a<cc.r> aVar2 = kVar2.j;
                    if (aVar2 != null) {
                        aVar2.invoke();
                    }
                }
                return cc.r.f5602a;
            case 28:
                return new gg.a(95);
            default:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_pla_hud_settings);
        }
    }
}
