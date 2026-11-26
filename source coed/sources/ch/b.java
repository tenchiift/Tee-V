package ch;

import ah.e2;
import android.app.Activity;
import android.os.Build;
import cc.r;
import com.applovin.impl.v8;
import com.ctc.wstx.cfg.XmlConsts;
import dc.b0;
import dc.s;
import java.util.Arrays;
import kg.f3;
import kg.v0;
import og.a0;
import sh.b2;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5938a;

    public /* synthetic */ b(int i10) {
        this.f5938a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f5938a;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        boolean z11 = true;
        switch (i10) {
            case 0:
                String string = ((CharSequence) obj).toString();
                a4.c.e(23);
                return Byte.valueOf((byte) Integer.parseInt(string, 23));
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.hint_fav_sorting);
            case 2:
                return ((ng.e) obj).f29048f;
            case 3:
                return r.f5602a;
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_toggles_try_afr);
            case 5:
                boolean z12 = m1.f35931a;
                m1.t(((kg.k) obj).f26826a, null);
                return r.f5602a;
            case 6:
                if (!((kg.k) obj).f26833h) {
                    boolean z13 = kg.a.f26494a;
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 7:
                a0 a0Var = a0.f29882a;
                return Boolean.valueOf(a0.f());
            case 8:
                ah.a.f(201768973631488L, strArr);
                return 215;
            case 9:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_categories);
            case 10:
                return Boolean.valueOf(!((kg.k) obj).f26831f);
            case 11:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.selection_bitrate);
            case 12:
                return 244;
            case 13:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.epg_multi_threaded);
            case 14:
                e2.f(e2.f761a, new kg.n(((kg.k) obj).f26826a, null == true ? 1 : 0));
                return r.f5602a;
            case 15:
                ah.a.f(149958783139840L, strArr);
                String strF = ah.a.f(149971668041728L, strArr);
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
                ah.a.f(149988847910912L, strArr);
                cc.j jVar = new cc.j(strF, string2);
                String strF2 = ah.a.f(150053272420352L, strArr);
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes);
                ah.a.f(150074747256832L, strArr);
                cc.j jVar2 = new cc.j(strF2, string3);
                String strF3 = ah.a.f(150139171766272L, strArr);
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes);
                ah.a.f(150164941570048L, strArr);
                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live);
                ah.a.f(150233661046784L, strArr);
                return b0.g(jVar, jVar2, new cc.j(strF3, v8.d(string4, " (", string5, ")")));
            case 16:
                ah.a.f(150916560846848L, strArr);
                return 1677;
            case 17:
                ah.a.f(148627343278080L, strArr);
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_installation_number);
                ah.a.f(148648818114560L, strArr);
                cc.n nVar = vh.b0.f35783a;
                String strF4 = vh.k.f();
                ah.a.f(148713242624000L, strArr);
                new b2(string6, s.h0(Arrays.asList(vh.b0.a(strF4), Build.DEVICE + " " + studio.scillarium.ottnavigator.b.a.a().h() + jg.a.f25652a, bg.f.f4683e), ah.a.f(148773372166144L, strArr), null, null, null, 62), z11).m(((kg.k) obj).f26826a);
                return r.f5602a;
            case 18:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_select_screen_main);
            case 19:
                return Boolean.valueOf(!studio.scillarium.ottnavigator.a.f33453f);
            case 20:
                boolean z14 = v0.a.f26938a;
                cc.n nVar2 = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 21:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return b0.g(new cc.j(XmlConsts.XML_SA_NO, studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show)), new cc.j("auto", studio.scillarium.ottnavigator.b.a.a().getString(R.string.choose_auto)), new cc.j("prov", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_logo_from_provider)), new cc.j("file", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_logo_from_file)), new cc.j("epg", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_logo_from_epg)));
            case 22:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.verify_net_before_update);
            case 23:
                return 634;
            case 24:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return b0.g(new cc.j("", studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default)), new cc.j("freq", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_freq)), new cc.j("prov", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_prov)), new cc.j("name", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_name)));
            case 25:
                kg.k kVar = (kg.k) obj;
                String strC = f3.G.c();
                if (strC != null && xc.l.w(strC, "card", false) && f3.K.d() < 100) {
                    boolean z15 = m1.f35931a;
                    Activity activity = kVar.f26826a;
                    studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                    a3.c.e(R.string.recommend_disabling_item_description, activity, null);
                }
                return r.f5602a;
            case 26:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.fold_ch_by);
            case 27:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_cyclic_category_navigation);
            case 28:
                return Boolean.valueOf(!((kg.k) obj).f26829d);
            default:
                String str = studio.scillarium.ottnavigator.b.f33463h.get("archive");
                return str == null ? studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_archive) : str;
        }
    }
}
