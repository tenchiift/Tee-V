package kg;

import android.app.Activity;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26891a;

    public /* synthetic */ q1(int i10) {
        this.f26891a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean zL;
        int i10 = 4;
        boolean z10 = false;
        z10 = false;
        z10 = false;
        z10 = false;
        z10 = false;
        z10 = false;
        z10 = false;
        z10 = false;
        int i11 = 1;
        switch (this.f26891a) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player);
            case 1:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_video_cutout);
            case 2:
                List listAsList = Arrays.asList(50, 55, 60, 65, 70, 75, 80, 85, 90, 95, 100, 105, 110, 115, 120, 125, 130, 135, 140, 145, 150);
                int iC = dc.a0.c(dc.m.O(listAsList));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    linkedHashMap.put(String.valueOf(iIntValue), iIntValue + "%");
                }
                return linkedHashMap;
            case 3:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_menu_type);
            case 4:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_deny_hud_on_update);
            case 5:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_toggle_btn_buy_no_ads);
            case 6:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.premium_fea_pre_vid_wp);
            case 7:
                String[] strArr = xa.k.f36809a;
                ah.a.f(147132694659072L, strArr);
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.applies_to_provider_loded);
                ah.a.f(147149874528256L, strArr);
                return string;
            case 8:
                return v0.c((k) obj);
            case 9:
                return new gg.a(47);
            case 10:
                return v0.c((k) obj);
            case 11:
                return v0.c((k) obj);
            case 12:
                return new gg.a(47);
            case 13:
                k kVar = (k) obj;
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_preset), new q2(kVar, false ? 1 : 0), 4);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new fh.e(i10), 65534);
                sh.h.d(hVar, "STB 1", null, null, false, false, null, null, null, null, null, null, false, null, null, false, new ah.w(6), 65534);
                hVar.g(kVar.f26826a);
                return cc.r.f5602a;
            case 14:
                return v0.c((k) obj);
            case 15:
                return new gg.a(47);
            case 16:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.lock_settings);
            case 17:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_studio_maximize_size);
            case 18:
                ah.a.f(205106163220480L, xa.k.f36809a);
                Activity activity = ((k) obj).f26826a;
                if ((activity instanceof BaseTopLevelActivity ? (BaseTopLevelActivity) activity : null) != null) {
                    BaseTopLevelActivity.j(((BaseTopLevelActivity) activity).getWindow());
                }
                return cc.r.f5602a;
            case 19:
                return v0.c((k) obj);
            case 20:
                return new gg.a(51);
            case 21:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_touch_control);
            case 22:
                return Boolean.valueOf(!((k) obj).f26833h);
            case 23:
                return new gg.a(g3.Z3.l(true) ? 97 : 98);
            case 24:
                k kVar2 = (k) obj;
                new sh.j0(g3.f26681h0, new g1(kVar2, i11), 7).m(kVar2.f26826a);
                return cc.r.f5602a;
            case 25:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_font_style);
            case 26:
                if (g3.Z3.l(true)) {
                    cc.n nVar = ag.g0.f588c;
                    return vh.j1.f(System.currentTimeMillis() + ag.g0.f586a, true);
                }
                cc.n nVar2 = ag.g0.f588c;
                return vh.j1.f(System.currentTimeMillis() + ag.g0.f586a, false);
            case 27:
                return new gg.a(61);
            case 28:
                if (v0.a.f26939b) {
                    Boolean bool = ah.p0.f956a;
                    if (bool != null) {
                        zL = bool.booleanValue();
                    } else {
                        zL = g3.f26666e0.l(true);
                        ah.p0.f956a = Boolean.valueOf(zL);
                    }
                    if (!zL) {
                        studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                        if (studio.scillarium.ottnavigator.b.a.a().l()) {
                            if ((jg.a.f25653b & 8) == 8) {
                                if (((jg.a.f25653b & 2) == 2) && g3.G1.l(true) && ((int) g3.f26778y0.t(true)) >= 0) {
                                    og.a0 a0Var = og.a0.f29882a;
                                    if (og.a0.g()) {
                                        z10 = true;
                                    }
                                }
                            }
                        }
                    }
                }
                return Boolean.valueOf(z10);
            default:
                String[] strArr2 = xa.k.f36809a;
                ah.a.f(35798552412160L, strArr2);
                return Boolean.valueOf(!kotlin.jvm.internal.l.a(f3.f26602b.c(), ah.a.f(35811437314048L, strArr2)));
        }
    }
}
