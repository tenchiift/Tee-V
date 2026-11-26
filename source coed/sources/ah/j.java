package ah;

import android.app.Activity;
import java.util.Iterator;
import java.util.Locale;
import java.util.Set;
import studio.scillarium.ottnavigator.AppStd;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LauncherButtons;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f850a;

    public /* synthetic */ j(int i10) {
        this.f850a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f850a;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        switch (i10) {
            case 0:
                String str = (String) obj;
                if (!androidx.lifecycle.s.l(str) && !((Set) og.k.f30049d.getValue()).contains(str)) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.hint_setup_touch);
            case 2:
                Activity activity = (Activity) obj;
                int i11 = AppStd.j;
                String[] strArr2 = xa.a.f36799a;
                a.f(7135108434102980796L, strArr2);
                String strF = a.f(7135108416923111612L, strArr2);
                cc.n nVar = vh.p.f35950a;
                if (vh.p.i() || ((Boolean) vh.p.j.getValue()).booleanValue()) {
                    ag.p.c(activity, strF, true, false, 120);
                } else if (vh.p.f()) {
                    boolean z11 = vh.m1.f35931a;
                    vh.m1.t(activity, a.f(7135108240829452476L, strArr2));
                } else {
                    new sh.b2(null, "https://play.google.com/store/apps/details?id=".concat(strF), z10).m(activity);
                }
                return cc.r.f5602a;
            case 3:
                return kg.e.b((kg.k) obj);
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.with_stats);
            case 5:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.help_faq);
            case 6:
                a.f(201498390691840L, strArr);
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_data);
                a.f(201515570561024L, strArr);
                return string;
            case 7:
                a.f(201794743435264L, strArr);
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.other_backup_options);
                a.f(201811923304448L, strArr);
                return string2;
            case 8:
                return 1229;
            case 9:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec_vlc);
            case 10:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_codec_exo_q);
            case 11:
                return 582;
            case 12:
                return 473;
            case 13:
                return ag.h0.E(dc.s.h0(kg.g3.s(kg.g3.f26714m4, ';'), "\n", null, null, new w2(13), 30));
            case 14:
                a.f(150310970458112L, strArr);
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_exit_child_mode);
                a.f(150328150327296L, strArr);
                return string3;
            case 15:
                a.f(151011050127360L, strArr);
                return Boolean.valueOf(!((kg.k) obj).f26829d);
            case 16:
                a.f(148867861446656L, strArr);
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_exp_level);
                a.f(148885041315840L, strArr);
                return string4;
            case 17:
                return new gg.a(58);
            case 18:
                kg.k kVar = (kg.k) obj;
                kg.i3 i3Var = new kg.i3(kVar.f26826a, kVar.j);
                String strE = ag.h0.E(kg.f3.Q.c());
                if (strE != null) {
                    Iterator it = xc.n.X(strE, new String[]{","}, 0, 6).iterator();
                    while (it.hasNext()) {
                        LauncherButtons.t tVarA = LauncherButtons.t.a.a((String) it.next());
                        i3Var.f26814d.put(tVarA.f33661a, tVarA);
                    }
                }
                i3Var.a();
                return cc.r.f5602a;
            case 19:
                return ((vh.p.a) obj).f35964b;
            case 20:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.normalize_tv_show_name);
            case 21:
                kg.k kVar2 = (kg.k) obj;
                if (kg.a.f26501h && !kVar2.f26832g && !kVar2.f26833h) {
                    cc.n nVar2 = vh.p.f35950a;
                    if (!vh.p.i()) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 22:
                return 1566;
            case 23:
                return Boolean.valueOf(!((kg.k) obj).f26829d);
            case 24:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.current_epg_info);
            case 25:
                return 1108;
            case 26:
                return Boolean.valueOf(kg.v0.a.f26940c);
            case 27:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_same_as_in_live)), new cc.j("4", studio.scillarium.ottnavigator.b.a.a().getString(R.string.buffer_size_no)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.buffer_size_p1)), new cc.j("2", studio.scillarium.ottnavigator.b.a.a().getString(R.string.buffer_size_p2)), new cc.j("3", studio.scillarium.ottnavigator.b.a.a().getString(R.string.buffer_size_p3)));
            case 28:
                String str2 = studio.scillarium.ottnavigator.b.f33463h.get("vod");
                if (str2 != null) {
                    return str2;
                }
                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library);
                if (string5.length() <= 0) {
                    return string5;
                }
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string5.charAt(0);
                return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string5, 1);
            default:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.settings_player_buffer_size, "…");
        }
    }
}
