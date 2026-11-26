package kg;

import com.huawei.hms.ads.jsb.constant.Constant;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26810a;

    public /* synthetic */ i2(int i10) {
        this.f26810a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f26810a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j(Constant.MAP_KEY_TOP, studio.scillarium.ottnavigator.b.a.a().getString(R.string.on_top)), new cc.j("ctr", studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_center)), new cc.j("btm", studio.scillarium.ottnavigator.b.a.a().getString(R.string.on_bottom)));
            case 1:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.keep_hud_while_in_menu);
            case 2:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.premium_fea_pre_vid);
            case 3:
                ah.a.f(146874996621312L, strArr);
                return 1164;
            case 4:
                return "☰ Menu";
            case 5:
                return "ᐊ Back";
            case 6:
                return new gg.a(47);
            case 7:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 8:
                return "F9";
            case 9:
                g3.a.b(g3.f26686i, ed.j.b());
                return cc.r.f5602a;
            case 10:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_btn_red);
            case 11:
                return v0.c((k) obj);
            case 12:
                g3 g3Var = g3.Z;
                String strY = g3Var.y(true);
                if (strY == null || strY.equals(g3Var.v())) {
                    studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                    return studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
                }
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes);
            case 13:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_future_in_search);
            case 14:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_left);
            case 15:
                return new gg.a(50);
            case 16:
                return v0.c((k) obj);
            case 17:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_tv_guide);
            case 18:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_shadow_sz);
            case 19:
                return "#1";
            case 20:
                return 1477;
            case 21:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_trans_wind);
            case 22:
                return new gg.a(37);
            case 23:
                return Boolean.TRUE;
            case 24:
                return Boolean.FALSE;
            case 25:
                ah.a.f(35648228556800L, strArr);
                return new gg.a(67);
            case 26:
                ah.a.f(103607496081408L, strArr);
                return new vg.b(null, null, null, 15);
            case 27:
                ah.a.f(101185134526464L, strArr);
                return new vg.x(null, null, new ah.a1((og.a0.a) obj, 9), 7);
            case 28:
                cc.n nVar2 = vh.p.f35950a;
                return Boolean.valueOf(vh.p.i());
            default:
                String strE = ag.h0.E(((qg.d) obj).f31817b);
                return strE != null ? strE : "unknown";
        }
    }
}
