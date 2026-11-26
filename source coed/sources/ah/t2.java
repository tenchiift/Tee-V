package ah;

import android.app.Activity;
import android.os.Handler;
import androidx.fragment.app.FragmentActivity;
import java.lang.ref.WeakReference;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1022a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1023b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1024c;

    public /* synthetic */ t2(int i10, Object obj, Object obj2) {
        this.f1022a = i10;
        this.f1023b = obj;
        this.f1024c = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:54:0x012b  */
    @Override // pc.a
    public final Object invoke() {
        String str;
        int i10 = 0;
        switch (this.f1022a) {
            case 0:
                dg.a aVar = (dg.a) this.f1023b;
                FragmentActivity fragmentActivity = (FragmentActivity) this.f1024c;
                if (aVar.f21827e != null) {
                    new sh.e0(aVar.f21824b, new u2(0, aVar, fragmentActivity)).m(fragmentActivity);
                } else {
                    CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
                    b3.i(aVar, new v2(fragmentActivity, i10));
                }
                break;
            case 1:
                ((kg.z0) this.f1023b).f27003r.invoke((kg.k) this.f1024c);
                break;
            case 2:
                LauncherButtons.t tVar = (LauncherButtons.t) this.f1023b;
                kg.i3 i3Var = (kg.i3) this.f1024c;
                tVar.f33662b = Boolean.TRUE;
                i3Var.b(tVar);
                i3Var.a();
                break;
            case 3:
                fg.c cVar = (fg.c) this.f1023b;
                nh.f0 f0Var = (nh.f0) this.f1024c;
                ng.h hVar = new ng.h(cVar);
                og.a0 a0Var = og.a0.f29882a;
                og.m mVarA = og.a0.a(f0Var.f29124b.f29190b);
                og.i0 i0Var = f0Var.f29123a.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                String str2 = i0Var.f30007m;
                if (!(str2 == null ? false : str2.equals("ts"))) {
                    cc.n nVar = ag.g0.f588c;
                    PlayerActivity playerActivity = f0Var.f29123a;
                    nh.u uVar = f0Var.f29124b;
                    PlayerActivity.B(playerActivity, 1, hVar, uVar.f29190b, uVar.f29193e, 1, 0L, false, 96);
                } else if (mVarA != null && mVarA.L()) {
                    cc.n nVar2 = ag.g0.f588c;
                    PlayerActivity playerActivity2 = f0Var.f29123a;
                    nh.u uVar2 = f0Var.f29124b;
                    ng.e eVar = uVar2.f29190b;
                    Bread bread = uVar2.f29193e;
                    nh.u uVar3 = playerActivity2.f33401o;
                    nh.u uVar4 = uVar3 != null ? uVar3 : null;
                    int i11 = (uVar3 != null ? uVar3 : null).f29191c;
                    if (uVar3 == null) {
                        uVar3 = null;
                    }
                    uVar4.k(i11, eVar, hVar, bread, uVar3.f29195g, 0L);
                    Integer num = 200;
                    long jLongValue = num.longValue();
                    PlayerHud playerHud = playerActivity2.f33407v;
                    if (playerHud == null) {
                        playerHud = null;
                    }
                    jg.m0 m0Var = new jg.m0(playerHud != null ? new WeakReference(playerHud) : null, playerActivity2);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(m0Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(m0Var, jLongValue);
                    }
                } else {
                    cc.n nVar3 = ag.g0.f588c;
                    PlayerActivity playerActivity3 = f0Var.f29123a;
                    nh.u uVar5 = f0Var.f29124b;
                    PlayerActivity.B(playerActivity3, 1, hVar, uVar5.f29190b, uVar5.f29193e, 1, 0L, false, 96);
                }
                break;
            case 4:
                ((oh.b0) this.f1023b).q((Activity) this.f1024c);
                break;
            case 5:
                ShowDescriptionView showDescriptionView = (ShowDescriptionView) this.f1023b;
                ng.e eVar2 = (ng.e) this.f1024c;
                int i12 = ShowDescriptionView.U;
                showDescriptionView.j(eVar2, null, null, null);
                break;
            case 6:
                ((pc.l) this.f1023b).invoke((ng.e) this.f1024c);
                break;
            default:
                String str3 = (String) this.f1023b;
                a1 a1Var = (a1) this.f1024c;
                wh.t0 t0Var = wh.a.f36431a;
                if (t0Var != null && (str = t0Var.f36539a) != null) {
                    String[] strArr = xa.j.f36808a;
                    int i13 = 4;
                    wh.a.a(new hh.a0(a1Var, i13), new zf.a(a.f(2817498546176L, strArr), a.f(2851858284544L, strArr), i13, dc.b0.g(new cc.j(a.f(2869038153728L, strArr), str), new cc.j(a.f(2903397892096L, strArr), str3))));
                }
                break;
        }
        return cc.r.f5602a;
    }
}
