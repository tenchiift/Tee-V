package sh;

import android.view.View;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33289a;

    public /* synthetic */ t1(int i10) {
        this.f33289a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f33289a) {
            case 0:
                return new cc.o(new gg.a(90), null, null);
            case 1:
                nh.u uVar = (nh.u) obj;
                boolean zG = uVar.g();
                PlayerActivity playerActivity = uVar.f29189a;
                if (zG) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    h hVar = new h(a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_timeshift), ". ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_timeshift_on_details)), (pc.a) null, 6);
                    h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.archive_auto_seek_no), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new w1(0, uVar), 65534);
                    h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_timeshift_from_current), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new ah.u3(uVar, 12), 65534);
                    hVar.g(playerActivity);
                } else {
                    PlayerActivity.B(playerActivity, 0, uVar.f29192d, uVar.f29190b, uVar.f29193e, 0, 0L, false, 112);
                }
                return cc.r.f5602a;
            case 2:
                ((h.c) obj).a(kg.f3.f26606d.a());
                return cc.r.f5602a;
            default:
                return new p3.i((View) obj);
        }
    }
}
