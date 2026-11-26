package ah;

import android.app.Activity;
import com.huawei.openalliance.ad.constant.ag;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class v4 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1069a;

    public /* synthetic */ v4(int i10) {
        this.f1069a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f1069a;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        switch (i10) {
            case 0:
                ((d1.a) obj).f();
                return cc.r.f5602a;
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.hint_right_archives);
            case 2:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                return Boolean.TRUE;
            case 3:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_toggles_try_afr);
            case 4:
                return kg.e.e((kg.k) obj);
            case 5:
                return new gg.a(40);
            case 6:
                return new gg.a(61);
            case 7:
                a.f(203723183751168L, strArr);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_section_backup);
                a.f(203740363620352L, strArr);
                return string;
            case 8:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_no_categories);
            case 9:
                return 247;
            case 10:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("auto", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ext_player_auto)), new cc.j("chooser", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ext_player_chooser)), new cc.j("mx_free", "MX Player Free"), new cc.j("mx_pro", "MX Player Pro"), new cc.j("vlc", "VideoLAN (VLC)"), new cc.j("vimu", "Vimu Media Player"), new cc.j("nova", "Nova Video Player"), new cc.j("vpaf", "Video Player All Format"), new cc.j("clip", studio.scillarium.ottnavigator.b.a.a().getString(R.string.ext_player_copy_clipboard)));
            case 11:
                return "Hide provider details";
            case 12:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.scroll_speed_for_desc);
            case 13:
                return 1264;
            case 14:
                return Boolean.TRUE;
            case 15:
                a.f(150645977907200L, strArr);
                return Boolean.valueOf(!kg.g3.f26666e0.l(true));
            case 16:
                a.f(151758374436864L, strArr);
                boolean z11 = vh.m1.f35931a;
                Activity activity = ((kg.k) obj).f26826a;
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_restart);
                a.f(151775554306048L, strArr);
                vh.m1.B(activity, string2, null);
                return cc.r.f5602a;
            case 17:
                return 3;
            case 18:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            case 19:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.ignored_words);
            case 20:
                kg.k kVar = (kg.k) obj;
                if (!kVar.f26832g && !kVar.f26833h) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 21:
                cc.n nVar = ag.g0.f588c;
                ag.g0.f587b = ((long) ((int) kg.g3.f26655b4.t(true))) * 60000;
                return cc.r.f5602a;
            case 22:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("freq", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_freq)), new cc.j("prov", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_prov)), new cc.j("name", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_name)), new cc.j("numb", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_numb)));
            case 23:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_categories);
            case 24:
                return Boolean.valueOf(!((kg.k) obj).f26829d);
            case 25:
                return Boolean.valueOf(((kg.k) obj).f26830e);
            case 26:
                return Boolean.valueOf(!((kg.k) obj).f26833h);
            case 27:
                return Boolean.valueOf(!studio.scillarium.ottnavigator.a.f33453f);
            case 28:
                return Integer.valueOf(ag.f13156ag);
            default:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("Fit", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_resize_mode_fit)), new cc.j("Fill", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_resize_mode_fill)), new cc.j("Zoom", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_resize_mode_zoom)), new cc.j("ZoomIn", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_resize_mode_zoom_in)), new cc.j("to169", "4:3→16:9"), new cc.j("to219", "21:9→16:9"), new cc.j("to189", "16:9→18:9"), new cc.j("shrink", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_zoom_shrink)));
        }
    }
}
