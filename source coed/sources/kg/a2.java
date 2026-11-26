package kg;

import ah.x3;
import android.app.Activity;
import java.util.Arrays;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26515a;

    public /* synthetic */ a2(int i10) {
        this.f26515a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f26515a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_resize_mode);
            case 1:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_stream_q);
            case 2:
                return new gg.a(94);
            case 3:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.unlock_premium);
            case 4:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_codec);
            case 5:
                ah.a.f(147051090280448L, strArr);
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_prov_remove_sd_hd);
                ah.a.f(147068270149632L, strArr);
                return string;
            case 6:
                return "△ ChUp / Prog+";
            case 7:
                return v0.c((k) obj);
            case 8:
                return new gg.a(47);
            case 9:
                return v0.c((k) obj);
            case 10:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 11:
                return new gg.a(12);
            case 12:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_btn_green);
            case 13:
                return v0.c((k) obj);
            case 14:
                k kVar = (k) obj;
                cc.n nVar2 = x3.f1092a;
                Activity activity = kVar.f26826a;
                pc.a<cc.r> aVar = kVar.j;
                String str = (String) x3.f1094c.getValue();
                String str2 = (String) x3.f1092a.getValue();
                if ((str == null || str.equals((String) x3.f1095d.getValue())) && (str2 == null || str2.equals((String) x3.f1093b.getValue()))) {
                    x3.h(1, activity, aVar);
                } else {
                    ag.a aVar2 = new ag.a(1, activity, aVar);
                    studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                    new sh.e0(studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_restricted_unlock), new a3.b(aVar2, 1)).m(activity);
                }
                return cc.r.f5602a;
            case 15:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_codec);
            case 16:
                ah.a.f(204990199103488L, strArr);
                return ah.a.f(205003084005376L, strArr);
            case 17:
                return new gg.a(49);
            case 18:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.swipe_vertical);
            case 19:
                return new gg.a(51);
            case 20:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_section_desc);
            case 21:
                cc.n nVar3 = vh.p.f35950a;
                return Boolean.valueOf(!((Boolean) vh.p.f35959k.getValue()).booleanValue());
            case 22:
                return "#2";
            case 23:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.opacity);
            case 24:
                k kVar2 = (k) obj;
                boolean z10 = vh.m1.f35931a;
                Activity activity2 = kVar2.f26826a;
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                vh.m1.B(activity2, "Restart the app (" + studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_restart) + ")", null);
                String strE = ag.h0.E(g3.f26711m1.y(true));
                if (strE != null) {
                    vh.z.a(kVar2.f26826a, strE, true);
                }
                Arrays.fill(vh.j1.f35910n, (Object) null);
                CopyOnWriteArrayList<ah.d1.a> copyOnWriteArrayList = ah.d1.f732a;
                ah.d1.b(new s1(26));
                return cc.r.f5602a;
            case 25:
                ah.a.f(35704063131648L, strArr);
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.check_for_updates);
                ah.a.f(35721243000832L, strArr);
                return string2;
            case 26:
                ah.a.f(99849399697408L, strArr);
                return new vg.n(null);
            case 27:
                ah.a.f(99561636888576L, strArr);
                return new vg.m0(ah.a.f(99574521790464L, strArr), null, null, 62);
            case 28:
                return new vg.x(null, null, null, 15);
            default:
                ah.a.f(127410204835840L, strArr);
                return ((ng.e) obj).displayName();
        }
    }
}
