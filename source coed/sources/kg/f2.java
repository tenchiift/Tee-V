package kg;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26599a;

    public /* synthetic */ f2(int i10) {
        this.f26599a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f26599a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_menu_type);
            case 1:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_archive_playback_marker);
            case 2:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return Boolean.valueOf(studio.scillarium.ottnavigator.b.a.b().f21852a && vf.a.f35506b && !studio.scillarium.ottnavigator.a.f33452e);
            case 3:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_video_preview_sound);
            case 4:
                ah.a.f(147295903416320L, strArr);
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.applies_to_provider_loded);
                ah.a.f(147313083285504L, strArr);
                return string;
            case 5:
                return new gg.a(47);
            case 6:
                return "⏩ FF";
            case 7:
                return new gg.a(47);
            case 8:
                return new gg.a(47);
            case 9:
                return v0.c((k) obj);
            case 10:
                return v0.c((k) obj);
            case 11:
                return v0.c((k) obj);
            case 12:
                return "🔇 Mute";
            case 13:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.req_pass_on_start);
            case 14:
                Activity activity = ((k) obj).f26826a;
                if (activity instanceof StudioActivity) {
                    ((StudioActivity) activity).t();
                }
                return cc.r.f5602a;
            case 15:
                ah.a.f(205204947468288L, strArr);
                return new gg.a(67);
            case 16:
                return new gg.a(50);
            case 17:
                return v0.c((k) obj);
            case 18:
                return new gg.a(48);
            case 19:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_unfold_current_element_info);
            case 20:
                return new gg.a(27);
            case 21:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.field_name_of_tv_channel);
            case 22:
                return new gg.a(34);
            case 23:
                return Boolean.valueOf(f3.C.d() == -99);
            case 24:
                ah.a.f(111716394336256L, strArr);
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_downloaded_data);
                ah.a.f(111733574205440L, strArr);
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_schedule_epg_reload);
                ah.a.f(111802293682176L, strArr);
                return string2.concat(string3);
            case 25:
                cg.v.a aVar = (cg.v.a) obj;
                ah.e2.f761a.getClass();
                ng.e eVarH = ah.i0.h(ah.e2.f765e, aVar.f5916f.f22876i);
                return Boolean.valueOf(eVarH != null && eVarH.f29052k && eVarH.p() <= aVar.f5916f.f22874g);
            case 26:
                ah.a.f(99931004076032L, strArr);
                return new vg.x0(ah.a.f(99943888977920L, strArr));
            case 27:
                ah.a.f(99510097281024L, strArr);
                return new vg.b0(3, null, null, 14);
            case 28:
                ah.a.f(101232379166720L, strArr);
                cc.n nVar = vh.b0.f35783a;
                String strF = vh.k.f();
                ah.a.f(101245264068608L, strArr);
                return a4.b.j(vh.b0.a(strF));
            default:
                return new vg.e1(null, 63);
        }
    }
}
