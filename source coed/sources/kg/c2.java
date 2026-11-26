package kg;

import android.app.Activity;
import com.applovin.impl.v8;
import com.huawei.openalliance.ad.ppskit.am;
import java.util.Locale;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26529a;

    public /* synthetic */ c2(int i10) {
        this.f26529a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v22, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r2v23, types: [java.lang.Object, java.util.Map] */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f26529a;
        boolean z10 = false;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                return 2076;
            case 1:
                return new gg.a(37);
            case 2:
                Activity activity = ((k) obj).f26826a;
                PlayerActivity playerActivity = activity instanceof PlayerActivity ? (PlayerActivity) activity : null;
                if (playerActivity != null) {
                    PlayerHud playerHud = playerActivity.f33407v;
                    PlayerHud playerHud2 = playerHud != null ? playerHud : null;
                    if (playerHud2 != null) {
                        playerHud2.a();
                    }
                }
                return cc.r.f5602a;
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j(am.aK, "1/10 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))), new cc.j("200", "1/5 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))), new cc.j("333", "1/3 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))), new cc.j("500", "1/2 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))), new cc.j("750", "3/2 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))), new cc.j("1000", "1 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))), new cc.j("1500", "1.5 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))), new cc.j("2000", "2 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))), new cc.j(com.huawei.openalliance.ad.constant.w.dm, "3 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))), new cc.j("4000", "4 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))), new cc.j("5000", "5 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))));
            case 4:
                ah.a.f(148322400600064L, strArr);
                String strF = ah.a.f(148335285501952L, strArr);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.choose_auto);
                ah.a.f(148361055305728L, strArr);
                return dc.b0.g(new cc.j(strF, string), new cc.j("hls", ah.a.f(148425479815168L, strArr)), new cc.j("ts", ah.a.f(148442659684352L, strArr)));
            case 5:
                return new gg.a(47);
            case 6:
                return v0.c((k) obj);
            case 7:
                return new gg.a(47);
            case 8:
                return v0.c((k) obj);
            case 9:
                return new gg.a(67);
            case 10:
                return v0.c((k) obj);
            case 11:
                return "← Left";
            case 12:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_set_content_restricted_code);
            case 13:
                cg.l lVar = cg.l.f5872h;
                lVar.getClass();
                cg.k.h(lVar, null);
                cg.l lVar2 = cg.l.f5873i;
                lVar2.getClass();
                cg.k.h(lVar2, null);
                return cc.r.f5602a;
            case 14:
                return v0.c((k) obj);
            case 15:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_bottom), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.reversed_direction), ")");
            case 16:
                return new gg.a(51);
            case 17:
                k kVar = (k) obj;
                kVar.f26826a.getTheme().applyStyle(g3.V0.q(), true);
                boolean z11 = vh.m1.f35931a;
                vh.m1.f35934d.evictAll();
                Activity activity2 = kVar.f26826a;
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                a3.c.e(R.string.feature_requires_restart, activity2, null);
                return cc.r.f5602a;
            case 18:
                g3 g3Var = g3.f26711m1;
                String strE = ag.h0.E(g3Var.y(true));
                if (strE == null) {
                    return null;
                }
                if (!strE.equals("en")) {
                    cc.j jVar = (cc.j) b3.f26523a.get(g3Var.y(true));
                    return a9.a.d(jVar != null ? (String) jVar.f5588a : null, "\nChange app language");
                }
                cc.j jVar2 = (cc.j) b3.f26523a.get(g3Var.y(true));
                if (jVar2 != null) {
                    return (String) jVar2.f5588a;
                }
                return null;
            case 19:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.background_color);
            case 20:
                boolean z12 = vh.m1.f35931a;
                vh.m1.b(((k) obj).f26826a.getWindow());
                return cc.r.f5602a;
            case 21:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.random_choice);
                if (string2.length() <= 0) {
                    return string2;
                }
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string2.charAt(0);
                return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string2, 1);
            case 22:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l() && f3.T.a()) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 23:
                ah.a.f(35575214112768L, strArr);
                return ah.a.f(35588099014656L, strArr);
            case 24:
                ah.a.f(103779294773248L, strArr);
                return new vg.k();
            case 25:
                ah.a.f(101021925769216L, strArr);
                return new vg.i(ah.a.f(101034810671104L, strArr), false);
            case 26:
                ah.a.f(126512556670976L, strArr);
                return ((ng.e) obj).displayName();
            case 27:
                return Boolean.FALSE;
            case 28:
                ah.a.f(139612206923776L, strArr);
                return Boolean.TRUE;
            default:
                nh.u uVar = (nh.u) obj;
                if (uVar.e()) {
                    PlayerActivity.B(uVar.f29189a, 0, null, uVar.f29190b, uVar.f29193e, 0, 0L, false, 112);
                }
                return cc.r.f5602a;
        }
    }
}
