package kg;

import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26919a;

    public /* synthetic */ t1(int i10) {
        this.f26919a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10 = false;
        switch (this.f26919a) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            case 1:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_sub);
            case 2:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_buffer_size);
            case 3:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_show_clock_in_player_always);
            case 4:
                return new gg.a(94);
            case 5:
                k kVar = (k) obj;
                boolean z11 = a.f26494a;
                if (!kVar.f26833h && (studio.scillarium.ottnavigator.a.f33452e || kVar.f26834i)) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 6:
                String[] strArr = xa.k.f36809a;
                ah.a.f(147798414589952L, strArr);
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename);
                ah.a.f(147815594459136L, strArr);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.if_ch_name_starts_or_ends);
                ah.a.f(147884313935872L, strArr);
                return v8.d(string, " (", string2, ")");
            case 7:
                return v0.c((k) obj);
            case 8:
                return new gg.a(47);
            case 9:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            case 10:
                return v0.c((k) obj);
            case 11:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 12:
                return "↑ Up";
            case 13:
                return v0.c((k) obj);
            case 14:
                g3 g3Var = g3.W;
                String strY = g3Var.y(true);
                if (strY == null || strY.equals(g3Var.v())) {
                    studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                    return studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
                }
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes);
            case 15:
                String[] strArr2 = xa.k.f36809a;
                ah.a.f(204504867799040L, strArr2);
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.timezone);
                ah.a.f(204522047668224L, strArr2);
                return string3;
            case 16:
                return new gg.a(49);
            case 17:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_center), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.reversed_direction), ")");
            case 18:
                return new gg.a(51);
            case 19:
                return v0.c((k) obj);
            case 20:
                return new gg.a(70);
            case 21:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap = Collections.singletonMap("", studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default));
                cc.n nVar2 = d3.f26534e;
                Map mapC = d3.a.c();
                ArrayList arrayList = new ArrayList(mapC.size());
                for (Map.Entry entry : mapC.entrySet()) {
                    arrayList.add(new cc.j(entry.getKey(), entry.getKey()));
                }
                return dc.b0.i(mapSingletonMap, dc.b0.n(arrayList));
            case 22:
                return Boolean.valueOf(!g3.f26666e0.l(true));
            case 23:
                new lh.b0.a(15).m(((k) obj).f26826a);
                return cc.r.f5602a;
            case 24:
                if (studio.scillarium.ottnavigator.c.b.f33488f.f33500c && (jg.a.f25653b & 2) == 2 && g3.f26670e4.l(true) && f3.f26626n0.a()) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 25:
                ah.a.f(99548751986688L, xa.k.f36809a);
                return new vg.m();
            case 26:
                String[] strArr3 = xa.k.f36809a;
                ah.a.f(99776385253376L, strArr3);
                return new vg.x0(ah.a.f(99789270155264L, strArr3));
            case 27:
                ah.a.f(126001455562752L, xa.k.f36809a);
                return ((ng.e) obj).displayName();
            case 28:
                ah.a.f(126783139610624L, xa.k.f36809a);
                return ((ng.e) obj).displayName();
            default:
                int iIntValue = ((Integer) obj).intValue();
                String[] strArr4 = xa.k.f36809a;
                if (iIntValue == 0) {
                    return ah.a.f(130073084559360L, strArr4);
                }
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
                ah.a.f(130077379526656L, strArr4);
                return string4;
        }
    }
}
