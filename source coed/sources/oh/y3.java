package oh;

import android.view.View;
import java.util.List;
import java.util.concurrent.Semaphore;
import sh.w4;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y3 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30720a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30721b;

    public /* synthetic */ y3(Object obj, int i10) {
        this.f30720a = i10;
        this.f30721b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f30720a;
        Object obj = this.f30721b;
        switch (i10) {
            case 0:
                d4 d4Var = (d4) obj;
                cc.n nVar = new cc.n(new ch.f(d4Var, 9));
                if (!kg.g3.f26771w4.l(true)) {
                    new sh.r2(d4Var.K(), null, null, null, 126);
                } else {
                    int i11 = 5;
                    if (((List) nVar.getValue()).size() >= 5) {
                        List list = (List) nVar.getValue();
                        jh.j jVar = d4Var.f30236l0;
                        if (jVar == null) {
                            jVar = null;
                        }
                        String strH0 = dc.s.h0(jVar.l(), "/", null, null, new v3(0), 30);
                        jh.j jVar2 = d4Var.f30236l0;
                        new sh.v(list, a9.b.c(strH0, "/", (jVar2 != null ? jVar2 : null).f25967c.f22868a), new ch.g(d4Var, i11), 12).b(d4Var.K());
                        cc.r rVar = cc.r.f5602a;
                    } else {
                        new sh.r2(d4Var.K(), null, null, null, 126);
                    }
                }
                break;
            case 1:
                PlayerHud playerHud = (PlayerHud) obj;
                nh.u uVar = playerHud.f33769t;
                if (!(uVar == null ? null : uVar).f29205r) {
                    Semaphore semaphore = vh.h0.f35876a;
                    if (uVar == null) {
                        uVar = null;
                    }
                    PlayerActivity playerActivity = playerHud.f33768s;
                    vh.h0.m(uVar, playerActivity != null ? playerActivity : null);
                } else {
                    boolean z10 = vh.m1.f35931a;
                    PlayerActivity playerActivity2 = playerHud.f33768s;
                    if (playerActivity2 == null) {
                        playerActivity2 = null;
                    }
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    vh.m1.B(playerActivity2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.screen_is_locked), null);
                }
                break;
            case 2:
                sh.a aVar = (sh.a) obj;
                w4 w4Var = aVar.f32751b;
                (w4Var != null ? w4Var : null).dismiss();
                pc.a<cc.r> aVar2 = aVar.f32674h;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                break;
            case 3:
                ((sh.i4) obj).d();
                break;
            default:
                ((uh.g) obj).b();
                break;
        }
    }
}
