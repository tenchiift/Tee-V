package og;

import ah.d1;
import android.view.View;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class z implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30109a;

    public /* synthetic */ z(int i10) {
        this.f30109a = i10;
    }

    public /* synthetic */ z(sh.a aVar) {
        this.f30109a = 4;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f30109a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                return new vg.m0(null, null, null, 63);
            case 1:
                ah.a.f(126160369352704L, strArr);
                return ((ng.e) obj).displayName();
            case 2:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("abc", studio.scillarium.ottnavigator.b.a.a().getString(R.string.sort_order_abc)), new cc.j("cba", studio.scillarium.ottnavigator.b.a.a().getString(R.string.sort_order_cba)), new cc.j("upl", studio.scillarium.ottnavigator.b.a.a().getString(R.string.sort_order_uploaded)), new cc.j("prov", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_prov)), new cc.j("year", studio.scillarium.ottnavigator.b.a.a().getString(R.string.release_date)), new cc.j("rate", studio.scillarium.ottnavigator.b.a.a().getString(R.string.highest_rated)));
            case 3:
                Map.Entry entry = (Map.Entry) obj;
                ah.a.f(121848222187520L, strArr);
                return ((o) entry.getKey()).f30080b.invoke() + " = " + entry.getValue();
            case 4:
                ((d1.a) obj).o();
                return cc.r.f5602a;
            case 5:
                return new cc.o(new gg.a(93), null, null);
            case 6:
                String strE = ag.h0.E(((jh.j) obj).f25967c.f22868a);
                return strE != null ? strE : "🎞";
            default:
                return new th.c.a((View) obj);
        }
    }
}
