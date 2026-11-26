package og;

import android.app.Activity;
import android.view.View;
import com.applovin.impl.v8;
import oh.p1;
import sh.p3;
import studio.scillarium.ottnavigator.R;
import vg.x0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30086a;

    public /* synthetic */ t(int i10) {
        this.f30086a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f30086a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                ah.a.f(99750615449600L, strArr);
                return new x0(ah.a.f(90696824389632L, strArr));
            case 1:
                return new gg.a(103);
            case 2:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                cc.n nVar = ag.g0.f588c;
                studio.scillarium.ottnavigator.c.o0 = new cc.j(Long.valueOf(System.currentTimeMillis() + ag.g0.f586a), new fh.g0(2));
                ((nh.u) obj).f29189a.finish();
                return cc.r.f5602a;
            case 3:
                return new p3.h((View) obj);
            case 4:
                ah.a.f(143404663046144L, strArr);
                return new p1.b((View) obj);
            case 5:
                return ((ng.h) obj).k();
            case 6:
                return Boolean.valueOf(!((ng.e) obj).u());
            default:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_section_backup), ")");
        }
    }
}
