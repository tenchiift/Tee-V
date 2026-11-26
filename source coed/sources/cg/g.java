package cg;

import com.applovin.impl.v8;
import dc.b0;
import kg.g3;
import kg.v0;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5855a;

    public /* synthetic */ g(int i10) {
        this.f5855a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:74:0x0295  */
    /* JADX WARN: Code duplicated, block: B:76:0x0299  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f5855a;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        switch (i10) {
            case 0:
                return Boolean.valueOf(((z) obj).j);
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.hint_auto_turn_off);
            case 2:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.about_app);
            case 3:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.rewind_speed);
            case 4:
                ah.a.f(203405356171264L, strArr);
                return 600;
            case 5:
                ah.a.f(201889232715776L, strArr);
                if (kg.a.f26494a) {
                    cc.n nVar = vh.p.f35950a;
                    if (vh.p.k() && ((int) g3.f26778y0.t(true)) <= 0) {
                        if (kg.a.f26498e) {
                        }
                    }
                } else {
                    z10 = kg.a.f26498e;
                }
                return Boolean.valueOf(z10);
            case 6:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_cat_recent);
            case 7:
                return 970;
            case 8:
                return 1076;
            case 9:
                return 1197;
            case 10:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.map_channel_to_epg), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider), ")");
            case 11:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_visual);
            case 12:
                return new gg.a(25);
            case 13:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_search);
            case 14:
                ah.a.f(148962350727168L, strArr);
                String strF = ah.a.f(148975235629056L, strArr);
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.simplified_mode);
                ah.a.f(148992415498240L, strArr);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.hide_advanced_features);
                ah.a.f(149061134974976L, strArr);
                cc.j jVar = new cc.j(strF, a9.b.c(string, "\n", string2));
                String strF2 = ah.a.f(149125559484416L, strArr);
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_exp_mode_normal);
                ah.a.f(149138444386304L, strArr);
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.hide_advanced_features);
                ah.a.f(149207163863040L, strArr);
                cc.j jVar2 = new cc.j(strF2, a9.b.c(string3, "\n", string4));
                String strF3 = ah.a.f(149271588372480L, strArr);
                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_exp_mode_expert);
                ah.a.f(149284473274368L, strArr);
                return b0.g(jVar, jVar2, new cc.j(strF3, string5));
            case 15:
                kg.k kVar = (kg.k) obj;
                ah.a.f(151187143786496L, strArr);
                if (!kVar.f26833h && !kVar.f26832g) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 16:
                ah.a.f(149456271966208L, strArr);
                if (g3.f26717n1.l(true) && studio.scillarium.ottnavigator.a.f33452e) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 17:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.launcher_button), " (↓ ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_bottom), ")");
            case 18:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.reload_data), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider), ")");
            case 19:
                ah.u.f1033a = g3.f26682h1.y(true);
                return cc.r.f5602a;
            case 20:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.time_warp), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_header_live), ")");
            case 21:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.allow_bad_ssl);
            case 22:
                return 1621;
            case 23:
                return Boolean.valueOf(!((kg.k) obj).f26829d);
            case 24:
                return Boolean.valueOf(!((kg.k) obj).f26829d || ((int) g3.f26730p3.t(true)) >= 0);
            case 25:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_switch_to_dup_on_error);
            case 26:
                return new gg.a(91);
            case 27:
                return Boolean.valueOf(v0.a.f26939b);
            case 28:
                return Boolean.valueOf(!((kg.k) obj).f26829d);
            default:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.choose_auto)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.always)));
        }
    }
}
