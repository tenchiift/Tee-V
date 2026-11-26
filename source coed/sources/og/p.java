package og;

import android.view.View;
import com.applovin.sdk.AppLovinEventTypes;
import kg.f2;
import kg.g3;
import kg.v0;
import sh.o0;
import sh.p3;
import sh.q1;
import studio.scillarium.ottnavigator.R;
import vg.r0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30082a;

    public /* synthetic */ p(int i10) {
        this.f30082a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f30082a) {
            case 0:
                ah.a.f(99862284599296L, xa.k.f36809a);
                return new vg.a(false);
            case 1:
                ah.a.f(99351183491072L, xa.k.f36809a);
                return new r0(null);
            case 2:
                String[] strArr = xa.k.f36809a;
                ah.a.f(101438537596928L, strArr);
                return new vg.m0(ah.a.f(101451422498816L, strArr), new f2(28), new s(), 40);
            case 3:
                return new vg.y(null, null, null, 15);
            case 4:
                ah.a.f(126353642881024L, xa.k.f36809a);
                return ((ng.e) obj).displayName();
            case 5:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
            case 6:
                ah.a.f(121796682579968L, xa.k.f36809a);
                return Boolean.TRUE;
            case 7:
                pg.p.f31067d = (Integer) obj;
                return cc.r.f5602a;
            case 8:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.rewind_speed);
            case 9:
                ((sh.h.c) obj).a(g3.o0.l(true));
                return cc.r.f5602a;
            case 10:
                nh.u uVar = (nh.u) obj;
                new o0(uVar, 0, null, null, 30).a(uVar.f29189a);
                return cc.r.f5602a;
            case 11:
                return new cc.o(632, null, String.valueOf(((nh.u) obj).f29207t.size()));
            case 12:
                q1.c cVar = q1.c.f33172l;
                return Boolean.TRUE;
            case 13:
                return Boolean.valueOf(kotlin.jvm.internal.l.a((String) obj, AppLovinEventTypes.USER_EXECUTED_SEARCH) ? v0.a.f26953q : true);
            case 14:
                return new p3.l((View) obj);
            case 15:
                return ((ng.h) obj).k();
            default:
                ah.a.f(68590627717120L, xa.k.f36809a);
                return String.valueOf(((ng.e) obj).f29049g);
        }
    }
}
