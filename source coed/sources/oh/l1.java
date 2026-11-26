package oh;

import ah.d5;
import ah.l5;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.os.Build;
import android.os.Handler;
import android.widget.Toast;
import androidx.fragment.app.FragmentActivity;
import com.ctc.wstx.cfg.XmlConsts;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final class l1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final lh.e f30416a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final studio.scillarium.ottnavigator.c f30417b;

    public l1(lh.e eVar, studio.scillarium.ottnavigator.c cVar) {
        this.f30416a = eVar;
        this.f30417b = cVar;
    }

    public static void a(String str) {
        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
        xh.b.a("auto_act", Collections.singletonMap("action", str));
    }

    /* JADX WARN: Code duplicated, block: B:116:0x02d9  */
    /* JADX WARN: Code duplicated, block: B:211:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:72:0x01d9  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // java.lang.Runnable
    public final void run() {
        long j;
        boolean z10;
        int i10;
        boolean z11;
        fg.c cVar;
        ng.e eVarH;
        boolean z12;
        Object next;
        boolean z13;
        fg.c cVarF;
        ng.c cVar2;
        String str;
        boolean zL;
        FragmentActivity fragmentActivityD = this.f30417b.d();
        if (fragmentActivityD != null) {
            String str2 = null;
            FragmentActivity fragmentActivity = !fragmentActivityD.isFinishing() ? fragmentActivityD : null;
            if (fragmentActivity == null) {
                return;
            }
            cc.n nVar = ah.x3.f1092a;
            int i11 = 2;
            boolean z14 = false;
            if (!ah.x3.a()) {
                a("req_unlock");
                ah.x3.d(fragmentActivity, 2, false, new ah.f0(new l5(this, 12), i11));
                return;
            }
            og.a0 a0Var = og.a0.f29882a;
            if (!og.a0.e()) {
                a("no_prov");
                kg.v0.h(fragmentActivity);
                return;
            }
            if ((jg.a.f25653b & 8) != 8) {
                this.f30416a.postDelayed(this, 50L);
                return;
            }
            if (kg.f3.R.a()) {
                CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = ah.b3.f659a;
                if (ah.b3.a()) {
                    a("sel_profile");
                    ah.b3.g(fragmentActivity);
                    return;
                }
            }
            if ((jg.a.f25653b & 2) != 2) {
                this.f30416a.postDelayed(this, 50L);
                return;
            }
            if (kg.f3.f26624m0.a() && Build.VERSION.SDK_INT >= 24 && !vh.q1.a()) {
                if (vh.q1.a()) {
                    return;
                }
                for (String str3 : Arrays.asList("de.blinkt.openvpn", "com.wireguard.android", "net.openvpn.openvpn", "com.nordvpn.android", "com.expressvpn.vpn", "com.surfshark.vpnclient.android", "com.cyberghostvpn", "com.privatevpn.android", "com.ipvanish.vpnclient", "com.windscribe.vpn")) {
                    try {
                        Intent intent = new Intent();
                        intent.setPackage(str3);
                        intent.setAction("android.intent.action.MAIN");
                        intent.addCategory("android.intent.category.LAUNCHER");
                        intent.addFlags(268435456);
                        fragmentActivity.startActivity(intent);
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        Toast.makeText(fragmentActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ensure_vpn_on_start), 1).show();
                        return;
                    } catch (ActivityNotFoundException unused) {
                    }
                }
                if (Build.VERSION.SDK_INT < 24) {
                    boolean z15 = vh.m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    vh.m1.B(fragmentActivity, "VPN: " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred) + " (2)", null);
                    return;
                }
                try {
                    fragmentActivity.startActivity(new Intent("android.settings.VPN_SETTINGS"));
                    return;
                } catch (ActivityNotFoundException unused2) {
                    boolean z16 = vh.m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    vh.m1.B(fragmentActivity, "VPN: " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred) + " (1)", null);
                    return;
                }
            }
            if (this.f30417b.V != null) {
                if ((jg.a.f25653b & 2) == 2) {
                    a("intent_ch");
                    ah.e2.f761a.getClass();
                    ng.e eVarH2 = ah.i0.h(ah.e2.f765e, this.f30417b.V);
                    studio.scillarium.ottnavigator.c cVar3 = this.f30417b;
                    cc.j<Long, Long> jVar = cVar3.W;
                    cVar3.V = null;
                    cVar3.W = null;
                    if (eVarH2 == null) {
                        j = 200;
                        z10 = false;
                        i10 = 3;
                    } else {
                        if (jVar != null) {
                            ah.v0 v0Var = ah.e2.f766f;
                            long jLongValue = ((Number) jVar.f5588a).longValue();
                            v0Var.getClass();
                            cVarF = ah.v0.f(jLongValue, eVarH2);
                            if (cVarF == null) {
                                cVarF = new fg.c(((Number) jVar.f5588a).longValue(), ag.h0.s(3) + ((Number) jVar.f5588a).longValue(), eVarH2.f29043a);
                            }
                        } else {
                            cVarF = null;
                        }
                        if (kg.g3.L1.l(true)) {
                            cVar2 = (ng.c) ng.b.f29013b.getValue();
                        } else {
                            Boolean bool = ah.p0.f956a;
                            if (bool != null) {
                                zL = bool.booleanValue();
                            } else {
                                zL = kg.g3.f26666e0.l(true);
                                ah.p0.f956a = Boolean.valueOf(zL);
                            }
                            if (zL) {
                                cVar2 = (ng.c) ng.b.f29013b.getValue();
                            } else {
                                cVar2 = (ng.c) ng.b.f29012a.getValue();
                            }
                        }
                        if (cVar2 != null) {
                            str = cVar2.f29019c;
                        } else {
                            ng.c cVar4 = eVarH2.f29048f;
                            str = cVar4 != null ? cVar4.f29019c : null;
                        }
                        Bread bread = new Bread(str, eVarH2.f29043a);
                        if (cVarF == null) {
                            z10 = false;
                            nh.u.a.a(fragmentActivity, 0, eVarH2, null, bread, 0L, null, false, false, 0, 992);
                            i10 = 3;
                        } else {
                            z10 = false;
                            ng.h hVar = new ng.h(cVarF);
                            i10 = 3;
                            nh.u.a.a(fragmentActivity, 1, eVarH2, hVar, bread, 0L, null, false, false, 0, 992);
                        }
                        z14 = true;
                        j = 200;
                    }
                } else {
                    z10 = false;
                    i10 = 3;
                    j = 200;
                    this.f30416a.postDelayed(this, 200L);
                    z14 = true;
                }
                if (z14) {
                    return;
                }
            } else {
                j = 200;
                z10 = false;
                i10 = 3;
            }
            if (this.f30417b.X != null) {
                if ((jg.a.f25653b & 128) == 128) {
                    a("intent_vod");
                    ah.e2.f761a.getClass();
                    Iterator it = d5.r(ah.e2.f768h, null, i10).iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!kotlin.jvm.internal.l.a(((jh.j) next).f25967c.e(), this.f30417b.X));
                    jh.j jVar2 = (jh.j) next;
                    if (jVar2 != null) {
                        ah.e2.f761a.getClass();
                        d5 d5Var = ah.e2.f768h;
                        d5Var.getClass();
                        jVar2.f25965a = d5.g();
                        this.f30417b.X = null;
                        if (jVar2.f25968d.isEmpty()) {
                            d5.A(d5Var, fragmentActivity, jVar2, 28);
                        } else {
                            studio.scillarium.ottnavigator.c cVar5 = this.f30417b;
                            d4 d4Var = new d4();
                            d4Var.f30240q0 = jVar2;
                            cc.r rVar = cc.r.f5602a;
                            cVar5.l0("vod", d4Var, z10, new jd.a());
                        }
                    } else {
                        z13 = false;
                    }
                    if (z13) {
                        return;
                    }
                } else {
                    this.f30416a.postDelayed(this, j);
                }
                z13 = true;
                if (z13) {
                    return;
                }
            }
            studio.scillarium.ottnavigator.c cVar6 = this.f30417b;
            studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l()) {
                cg.p pVar = new cg.p(i10);
                ah.e2.f761a.getClass();
                ah.i0 i0Var = ah.e2.f765e;
                ng.e eVarH3 = ah.i0.h(i0Var, kg.f3.f26627o.c());
                if (eVarH3 != null) {
                    a("fixed_ch");
                    ng.c cVar7 = (ng.c) pVar.invoke(eVarH3, null);
                    if (kg.g3.f26685h4.l(true)) {
                        cVar6.f0(cVar7, eVarH3);
                    } else {
                        jg.j1 j1Var = new jg.j1();
                        j1Var.X = new ah.r2(cVar7, 9);
                        cc.r rVar2 = cc.r.f5602a;
                        cVar6.l0("live", j1Var, true, new androidx.lifecycle.s());
                    }
                    og.b0.e();
                    cc.n nVar2 = ag.g0.f588c;
                    Integer num = 200;
                    long jLongValue2 = num.longValue();
                    k1 k1Var = new k1(fragmentActivity, eVarH3, cVar7);
                    if (jLongValue2 <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(k1Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(k1Var, jLongValue2);
                    }
                    z11 = true;
                } else {
                    String strY = kg.g3.L.y(true);
                    if (kotlin.jvm.internal.l.a(strY, XmlConsts.XML_SA_NO)) {
                        strY = null;
                    }
                    if (strY != null) {
                        cg.l lVar = cg.l.f5870f;
                        lVar.getClass();
                        cg.w wVarB = cg.k.b(lVar, null);
                        if (wVarB == null) {
                            z11 = true;
                        } else {
                            Map<String, String> map = wVarB.f5919c;
                            ng.e eVarH4 = ah.i0.h(i0Var, map.get(LocalChannelInfo.KEY_CHANNEL));
                            if (eVarH4 == null) {
                                z11 = true;
                            } else {
                                ng.c cVar8 = (ng.c) pVar.invoke(eVarH4, map.get(com.huawei.openalliance.ad.constant.w.cl));
                                ah.e2.f764d.getClass();
                                String strE = ag.h0.E(ah.p2.i(am.bq));
                                Map mapSingletonMap = (strE == null || (eVarH = ah.i0.h(i0Var, strE)) == null) ? null : Collections.singletonMap("channel2", eVarH.f29043a);
                                a("last_ch");
                                if (kotlin.jvm.internal.l.a(map.get("type"), "live")) {
                                    cVar6.g0();
                                    og.b0.e();
                                    if (cVar8 != null) {
                                        str2 = cVar8.f29019c;
                                    } else {
                                        ng.c cVar9 = eVarH4.f29048f;
                                        if (cVar9 != null) {
                                            str2 = cVar9.f29019c;
                                        }
                                    }
                                    Map map2 = mapSingletonMap;
                                    z11 = true;
                                    nh.u.a.a(fragmentActivity, 0, eVarH4, null, new Bread(str2, eVarH4.f29043a), 0L, map2, false, false, 0, 936);
                                } else {
                                    Map map3 = mapSingletonMap;
                                    z11 = true;
                                    if (kotlin.jvm.internal.l.a(map.get("type"), "archive") && (cVar = wVarB.f5918b) != null) {
                                        cVar6.g0();
                                        if (strY.equals("live") || cVar.f22874g < eVarH4.p()) {
                                            og.b0.e();
                                            if (cVar8 != null) {
                                                str2 = cVar8.f29019c;
                                            } else {
                                                ng.c cVar10 = eVarH4.f29048f;
                                                if (cVar10 != null) {
                                                    str2 = cVar10.f29019c;
                                                }
                                            }
                                            nh.u.a.a(fragmentActivity, 0, eVarH4, null, new Bread(str2, eVarH4.f29043a), 0L, map3, false, false, 0, 936);
                                        } else {
                                            og.b0.e();
                                            if (cVar8 != null) {
                                                str2 = cVar8.f29019c;
                                            } else {
                                                ng.c cVar11 = eVarH4.f29048f;
                                                if (cVar11 != null) {
                                                    str2 = cVar11.f29019c;
                                                }
                                            }
                                            nh.u.a.a(fragmentActivity, 1, eVarH4, new ng.h(cVar), new Bread(str2, eVarH4.f29043a), 0L, map3, false, false, 0, 928);
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        z11 = true;
                    }
                    z12 = false;
                }
                z12 = true;
            } else {
                z11 = true;
                z12 = false;
            }
            if (z12) {
                return;
            }
            ah.e2.f761a.getClass();
            if (ag.h0.E(ah.p2.j(ah.e2.f764d, am.bj)) != null) {
                a("fixed_cat");
                this.f30417b.g0();
            } else if (kg.g3.L1.l(z11)) {
                a("ch_browser");
                this.f30417b.g0();
            }
        }
    }
}
