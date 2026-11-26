package cg;

import ag.g0;
import ag.h0;
import dc.b0;
import kg.g3;
import og.a0;
import org.videolan.libvlc.LibVLC;
import studio.scillarium.ottnavigator.R;
import vh.c0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5858a;

    public /* synthetic */ i(int i10) {
        this.f5858a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f5858a) {
            case 0:
                return Boolean.valueOf(((l) obj).f5890b);
            case 1:
                return (String) obj;
            case 2:
                return Boolean.valueOf(!((kg.k) obj).f26833h);
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_offer_to_seek_to_last_pos);
            case 4:
                ah.a.f(203590039764992L, xa.k.f36809a);
                return 588;
            case 5:
                String[] strArr = xa.k.f36809a;
                ah.a.f(202692391600128L, strArr);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_load);
                ah.a.f(202709571469312L, strArr);
                return string;
            case 6:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_vr_continue);
            case 7:
                cc.n nVar = hg.b.f24012a;
                LibVLC libVLC = hg.b.f24017f;
                if (libVLC != null) {
                    libVLC.release();
                }
                hg.b.f24017f = null;
                return cc.r.f5602a;
            case 8:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return b0.g(new cc.j("", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no)), new cc.j("sd", "SD (480p)"), new cc.j("hd", "HD (720p)"), new cc.j("fhd", "Full HD (1080p)"), new cc.j("4k", "4K (1440p, 2160p, 4320p)"));
            case 9:
                return 1195;
            case 10:
                return 2302;
            case 11:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.no_teleguide);
            case 12:
                ah.a.f(148571508703232L, xa.k.f36809a);
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                String strK = studio.scillarium.ottnavigator.b.a.a().k();
                cc.n nVar2 = g0.f588c;
                long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
                studio.scillarium.ottnavigator.b.a.a().getClass();
                return strK + " released " + ((jCurrentTimeMillis - 1774905323798L) / h0.r(1)) + " days ago";
            case 13:
                ah.a.f(151350352543744L, xa.k.f36809a);
                a0 a0Var = a0.f29882a;
                return Boolean.valueOf(a0.f());
            case 14:
                String[] strArr2 = xa.k.f36809a;
                ah.a.f(149675315298304L, strArr2);
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_categories);
                ah.a.f(149692495167488L, strArr2);
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_channels);
                ah.a.f(149761214644224L, strArr2);
                return a9.b.c(string2, ", ", string3);
            case 15:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_ip_address);
            case 16:
                kg.k kVar = (kg.k) obj;
                a0.a aVar = (a0.a) dc.s.c0(a0.f29884c);
                if (aVar != null) {
                    new sh.a(aVar, null, null, 12).m(kVar.f26826a);
                }
                return cc.r.f5602a;
            case 17:
                return Boolean.valueOf(kg.a.f26494a);
            case 18:
                a0 a0Var2 = a0.f29882a;
                return Boolean.valueOf(a0.f());
            case 19:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.group_categories_by_country);
            case 20:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.setting_list_view_title);
            case 21:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_custom_ch_order);
            case 22:
                c0.f35792a = g3.f26740r1.l(true);
                return cc.r.f5602a;
            case 23:
                return 398;
            case 24:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_epg_update_frequency);
            case 25:
                return "Chromecast";
            case 26:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_video_effect);
            case 27:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ban_bad_channels_qs);
            case 28:
                studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            default:
                studio.scillarium.ottnavigator.b bVar16 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_and_hud);
        }
    }
}
