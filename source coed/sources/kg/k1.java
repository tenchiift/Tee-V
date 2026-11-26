package kg;

import ah.m3;
import android.app.Activity;
import android.os.Handler;
import android.view.View;
import android.widget.EditText;
import java.util.ArrayList;
import java.util.List;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26842a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26843b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26844c;

    public /* synthetic */ k1(int i10, Object obj, Object obj2) {
        this.f26842a = i10;
        this.f26843b = obj;
        this.f26844c = obj2;
    }

    @Override // pc.a
    public final Object invoke() throws Throwable {
        ng.e eVar;
        fg.c cVarA;
        ng.h hVar;
        long jCurrentTimeMillis;
        String str;
        int i10 = 12;
        Object obj = null;
        fg.c cVarG = null;
        switch (this.f26842a) {
            case 0:
                k kVar = (k) this.f26843b;
                ArrayList arrayList = (ArrayList) this.f26844c;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.append_user_source), false, null, 14).q(kVar.f26826a, null, new m3(3, kVar, arrayList));
                return cc.r.f5602a;
            case 1:
                nh.d0 d0Var = (nh.d0) this.f26843b;
                ng.e eVar2 = (ng.e) this.f26844c;
                if (!g3.U0.l(true)) {
                    ah.r0.b bVar2 = ah.r0.f995a;
                    nh.u uVar = d0Var.f29107a;
                    List listC = ah.r0.c(uVar.f29190b);
                    if (listC != null) {
                        ng.h hVar2 = uVar.f29192d;
                        if (hVar2 == null || !uVar.e()) {
                            hVar2 = null;
                        }
                        if (hVar2 == null) {
                            eVar = (ng.e) dc.s.b0(dc.s.W(listC, 1));
                        } else {
                            for (Object obj2 : dc.s.t0(listC.size() - 1, listC)) {
                                ng.e eVar3 = (ng.e) obj2;
                                if (eVar3.f29052k && eVar3.p() < hVar2.u()) {
                                    obj = obj2;
                                    break;
                                }
                            }
                            eVar = (ng.e) obj;
                        }
                        if (eVar != null) {
                            ah.e2.f761a.getClass();
                            ah.e2.f765e.s(uVar.f29190b);
                            d0Var.b(0);
                            ah.r0.e(4, eVar);
                        }
                    }
                }
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                nh.b0 b0Var = new nh.b0(eVar2, d0Var);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(b0Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(b0Var, jLongValue);
                }
                return cc.r.f5602a;
            case 2:
                Throwable cause = (Throwable) this.f26843b;
                Exception exc = (Exception) this.f26844c;
                if (cause == null) {
                    cause = exc;
                }
                while (cause.getCause() != null) {
                    cause = cause.getCause();
                }
                return cause;
            case 3:
                sh.f2.b(12, (Activity) this.f26843b, (pc.a) this.f26844c);
                return cc.r.f5602a;
            case 4:
                sh.a3 a3Var = (sh.a3) this.f26843b;
                String str2 = (String) this.f26844c;
                EditText editText = a3Var.f32693l;
                if (editText == null) {
                    editText = null;
                }
                editText.setText(str2);
                View view = a3Var.f32694m;
                (view != null ? view : null).requestFocus();
                return cc.r.f5602a;
            case 5:
                nh.u uVar2 = (nh.u) this.f26843b;
                PlayerActivity playerActivity = (PlayerActivity) this.f26844c;
                ng.h hVar3 = uVar2.f29192d;
                if (hVar3 != null) {
                    cVarA = hVar3.A();
                } else {
                    ah.e2.f761a.getClass();
                    ah.v0 v0Var = ah.e2.f766f;
                    ng.e eVar4 = uVar2.f29190b;
                    cc.n nVar2 = ag.g0.f588c;
                    cVarA = (fg.c) dc.s.c0(v0Var.h(eVar4, 1, System.currentTimeMillis() + ag.g0.f586a));
                }
                if (cVarA != null) {
                    ah.e2.f761a.getClass();
                    ah.v0 v0Var2 = ah.e2.f766f;
                    ng.e eVar5 = uVar2.f29190b;
                    long j = cVarA.f22874g - ((long) 1000);
                    v0Var2.getClass();
                    cVarG = ah.v0.g(eVar5, j, false);
                }
                if (cVarG == null) {
                    ah.e2.f761a.getClass();
                    ah.v0 v0Var3 = ah.e2.f766f;
                    if (cVarA != null) {
                        jCurrentTimeMillis = cVarA.f22874g;
                    } else {
                        ng.h hVar4 = uVar2.f29192d;
                        if (hVar4 != null) {
                            jCurrentTimeMillis = hVar4.u();
                        } else {
                            cc.n nVar3 = ag.g0.f588c;
                            jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                        }
                    }
                    long jT = jCurrentTimeMillis - ag.h0.t(2);
                    ng.e eVar6 = uVar2.f29190b;
                    v0Var3.getClass();
                    hVar = ah.v0.o(jT, eVar6);
                } else {
                    hVar = new ng.h(cVarG);
                }
                PlayerActivity.B(playerActivity, 1, hVar, uVar2.f29190b, uVar2.f29193e, 1, 0L, false, 96);
                playerActivity.w(true);
                return cc.r.f5602a;
            default:
                String str3 = (String) this.f26843b;
                wh.h hVar5 = (wh.h) this.f26844c;
                wh.t0 t0Var = wh.a.f36431a;
                if (t0Var == null || (str = t0Var.f36539a) == null) {
                    return cc.r.f5602a;
                }
                String[] strArr = xa.j.f36808a;
                wh.a.a(new gh.h(hVar5, i10), new zf.a(ah.a.f(3891240370176L, strArr), ah.a.f(3925600108544L, strArr), dc.b0.g(new cc.j(ah.a.f(3826815860736L, strArr), str), new cc.j(ah.a.f(3861175599104L, strArr), str3)), false));
                return cc.r.f5602a;
        }
    }
}
