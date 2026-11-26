package sh;

import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32792a;

    public /* synthetic */ g1(int i10) {
        this.f32792a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f32792a) {
            case 0:
                String strE = ag.h0.E(((qg.d) obj).f31817b);
                return strE != null ? strE : "unknown";
            case 1:
                return new cc.o(2103, null, ((nh.u) obj).f29190b.f29045c);
            case 2:
                ah.r0.b bVar = ah.r0.f995a;
                return Boolean.valueOf(ah.r0.c(((nh.u) obj).f29190b) != null);
            case 3:
                nh.u uVar = (nh.u) obj;
                og.i0 i0Var = uVar.f29189a.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                int i10 = !i0Var.q() ? R.string.player_menu_set_pause_on_title : R.string.player_menu_set_pause_off_title;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(i10);
                og.i0 i0Var2 = uVar.f29189a.f33405s;
                return new cc.o(1037, string, studio.scillarium.ottnavigator.b.a.a().getString(!(i0Var2 != null ? i0Var2 : null).q() ? R.string.player_menu_set_pause_on_details : R.string.player_menu_set_pause_off_details));
            default:
                return cc.r.f5602a;
        }
    }
}
