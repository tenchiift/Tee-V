package sh;

import java.io.InputStream;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33353a;

    public /* synthetic */ x1(int i10) {
        this.f33353a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f33353a) {
            case 0:
                int i10 = ((nh.u) obj).g() ? R.string.player_menu_timeshift_on_details : R.string.player_menu_timeshift_off_details;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return new cc.o(264, null, studio.scillarium.ottnavigator.b.a.a().getString(i10));
            case 1:
                InputStream inputStream = (InputStream) obj;
                if (inputStream != null) {
                    vh.a0.c(inputStream);
                }
                return cc.r.f5602a;
            default:
                kg.k kVar = (kg.k) obj;
                new wh.e(kVar.f26826a, new kg.q2(kVar, 1));
                return cc.r.f5602a;
        }
    }
}
