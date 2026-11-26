package ah;

import java.util.HashMap;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f880a;

    public /* synthetic */ l(int i10) {
        this.f880a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f880a;
        boolean z10 = false;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                return m.f889a + "+";
            case 1:
                return new bh.b();
            case 2:
                return new HashMap(200);
            case 3:
                return 1060;
            case 4:
                return 1040;
            case 5:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.switch_to_another_series_episode);
            case 6:
                return a.f(152059022147584L, strArr);
            case 7:
                return a.f(152694677307392L, strArr);
            case 8:
                cc.n nVar = vh.p.f35950a;
                return vh.p.i() ? a.f(158703336554496L, strArr) : a.f(158720516423680L, strArr);
            case 9:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
                a.f(115285512159232L, strArr);
                return string;
            case 10:
                kg.g3.f26686i.getClass();
                return kg.g3.a.e();
            case 11:
                return new ag.a0(ag.h0.r(14));
            case 12:
                return dc.b0.g(new cc.j(1, a.f(37576668872704L, strArr)), new cc.j(2, a.f(37602438676480L, strArr)), new cc.j(3, a.f(37632503447552L, strArr)), new cc.j(4, a.f(37662568218624L, strArr)), new cc.j(5, a.f(37688338022400L, strArr)));
            case 13:
                Integer num = fh.m.f23010a;
                if (num != null && num.intValue() == 24) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 14:
                e2.f761a.getClass();
                e2.f764d.getClass();
                return p2.f();
            case 15:
                String str = studio.scillarium.ottnavigator.b.f33463h.get("vod-series");
                if (str != null) {
                    return str;
                }
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_series);
                if (string2.length() <= 0) {
                    return string2;
                }
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string2.charAt(0);
                return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string2, 1);
            case 16:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_timeshift);
            case 17:
                return a.f(45002667327488L, strArr);
            case 18:
                cc.n nVar2 = vh.p.f35950a;
                return vh.p.b().getPackageManager();
            case 19:
                return a.f(16230681411584L, strArr);
            default:
                return a.f(16527034155008L, strArr);
        }
    }
}
