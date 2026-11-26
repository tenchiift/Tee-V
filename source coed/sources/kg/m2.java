package kg;

import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26862a;

    public /* synthetic */ m2(int i10) {
        this.f26862a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String str;
        String str2;
        String str3;
        String str4;
        switch (this.f26862a) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.premium_fea_pre_vid);
            case 1:
                String[] strArr = xa.k.f36809a;
                ah.a.f(148227911319552L, strArr);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_stream_tech);
                ah.a.f(148245091188736L, strArr);
                return string;
            case 2:
                return "🆗 OK";
            case 3:
                return new gg.a(47);
            case 4:
                return v0.c((k) obj);
            case 5:
                return v0.c((k) obj);
            case 6:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 7:
                cc.n nVar2 = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 8:
                return new gg.a(47);
            case 9:
                return new gg.a(40);
            case 10:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_deep_search);
            case 11:
                String[] strArr2 = xa.k.f36809a;
                ah.a.f(204775450738688L, strArr2);
                return ah.a.f(204788335640576L, strArr2);
            case 12:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_pip_position_br);
            case 13:
                return new gg.a(50);
            case 14:
                return new gg.a(49);
            case 15:
                return new gg.a(48);
            case 16:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("Small", studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_sm)), new cc.j("Normal", studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_normal)), new cc.j("Large", studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_lr)), new cc.j("Huge", studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_hg)), new cc.j("Giant", studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_gi)));
            case 17:
                new sh.j0(null, null, 27).m(((k) obj).f26826a);
                return cc.r.f5602a;
            case 18:
                return new gg.a(70);
            case 19:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.random_choice);
                g3.f26686i.getClass();
                d3 d3Var = g3.f26744s;
                String str5 = "";
                if (d3Var == null || (str = d3Var.f26540d) == null) {
                    str = "";
                }
                cc.j jVar = new cc.j("rnd", a9.b.c(string2, " [Solid, Glass, Transparent]\n", str));
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.random_choice);
                d3 d3Var2 = g3.f26744s;
                if (d3Var2 == null || (str2 = d3Var2.f26540d) == null) {
                    str2 = "";
                }
                cc.j jVar2 = new cc.j("rnds", a9.b.c(string3, " [Solid]\n", str2));
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.random_choice);
                d3 d3Var3 = g3.f26744s;
                if (d3Var3 == null || (str3 = d3Var3.f26540d) == null) {
                    str3 = "";
                }
                cc.j jVar3 = new cc.j("rndg", a9.b.c(string4, " [Glass]\n", str3));
                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.random_choice);
                d3 d3Var4 = g3.f26744s;
                if (d3Var4 != null && (str4 = d3Var4.f26540d) != null) {
                    str5 = str4;
                }
                Map mapG = dc.b0.g(jVar, jVar2, jVar3, new cc.j("rndt", a9.b.c(string5, " [Transparent]\n", str5)));
                Iterable<d3> iterable = (Iterable) d3.f26534e.getValue();
                int iC = dc.a0.c(dc.m.O(iterable));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                for (d3 d3Var5 : iterable) {
                    linkedHashMap.put(d3Var5.f26537a, d3Var5.f26540d);
                }
                return dc.b0.i(mapG, linkedHashMap);
            case 20:
                return new gg.a(36);
            case 21:
                ah.a.f(115066468827136L, xa.k.f36809a);
                return cc.r.f5602a;
            case 22:
                ((ah.d1.a) obj).a();
                return cc.r.f5602a;
            case 23:
                Byte b10 = (Byte) obj;
                b10.byteValue();
                String[] strArr3 = xa.k.f36809a;
                String str6 = String.format(ah.a.f(105943958290432L, strArr3), Arrays.copyOf(new Object[]{b10}, 1));
                ah.a.f(105965433126912L, strArr3);
                return str6;
            case 24:
                String[] strArr4 = xa.k.f36809a;
                ah.a.f(100837242175488L, strArr4);
                return new vg.n(ah.a.f(100850127077376L, strArr4));
            case 25:
                ah.a.f(101219494264832L, xa.k.f36809a);
                return new vg.r(true);
            case 26:
                ah.a.f(125842541772800L, xa.k.f36809a);
                return ((ng.e) obj).displayName();
            case 27:
                cc.n nVar3 = vh.p.f35950a;
                return Boolean.valueOf(vh.p.i());
            case 28:
                new sh.q1((nh.u) obj).q();
                return cc.r.f5602a;
            default:
                og.i0 i0Var = ((nh.u) obj).f29189a.f33405s;
                return Boolean.valueOf(!(i0Var != null ? i0Var : null).q());
        }
    }
}
