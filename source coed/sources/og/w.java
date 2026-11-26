package og;

import android.app.Activity;
import android.view.View;
import java.util.List;
import oh.d4;
import studio.scillarium.ottnavigator.R;
import vg.g1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30106a;

    public /* synthetic */ w(int i10) {
        this.f30106a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f30106a) {
            case 0:
                return new g1(null);
            case 1:
                return new d4.c((View) obj);
            case 2:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_lr);
            case 3:
                return new cc.o(239, null, null);
            case 4:
                return new cc.o(398, null, null);
            case 5:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                cc.n nVar = ag.g0.f588c;
                studio.scillarium.ottnavigator.c.o0 = new cc.j(Long.valueOf(System.currentTimeMillis() + ag.g0.f586a), new fh.t(2));
                ((nh.u) obj).f29189a.finish();
                return cc.r.f5602a;
            default:
                return (String) ((List) vh.b0.f35783a.getValue()).get(Integer.parseInt((String) obj));
        }
    }
}
