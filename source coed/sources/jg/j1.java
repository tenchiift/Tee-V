package jg;

import ah.e2;
import ah.p2;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.view.LayoutInflater;
import android.view.SurfaceView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.fragment.app.FragmentActivity;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import java.util.Map;
import kg.f3;
import kg.g3;
import sh.n3;
import sh.p3;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.ListWDesc;

/* JADX INFO: loaded from: classes4.dex */
public final class j1 extends lh.b {
    public ListWDesc V;
    public p3 W;
    public pc.a<? extends cc.j<? extends ng.c, ng.e>> X;
    public ViewGroup Y;
    public SurfaceView Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public tg.h f25702a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public cc.j<? extends ng.c, ng.e> f25703b0;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ng.c f25705b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ ng.e f25706c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f25707d;

        public a(ng.c cVar, ng.e eVar, String str) {
            this.f25705b = cVar;
            this.f25706c = eVar;
            this.f25707d = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                j1 j1Var = j1.this;
                ng.c cVar = this.f25705b;
                ng.e eVar = this.f25706c;
                j1Var.f25703b0 = new cc.j(cVar, eVar);
                tg.h hVar = j1Var.f25702a0;
                if (hVar != null) {
                    hVar.i(this.f25707d, eVar);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0038  */
    /* JADX WARN: Code duplicated, block: B:17:0x003b  */
    /* JADX WARN: Code duplicated, block: B:22:0x0050  */
    /* JADX WARN: Code duplicated, block: B:24:0x0053  */
    /* JADX WARN: Code duplicated, block: B:29:0x0070  */
    /* JADX WARN: Code duplicated, block: B:31:0x0084  */
    /* JADX WARN: Code duplicated, block: B:34:0x0096  */
    /* JADX WARN: Code duplicated, block: B:36:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:39:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:42:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:45:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:48:0x00c7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:49:0x00c9  */
    /* JADX WARN: Code duplicated, block: B:50:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:54:0x00d8 A[ADDED_TO_REGION] */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // lh.b, androidx.fragment.app.c
    public final void D() {
        ng.e eVar;
        Object obj;
        Map<String, String> map;
        Map<String, String> map2;
        Map<String, String> map3;
        FragmentActivity fragmentActivityD;
        Bread bread;
        cg.w wVarB;
        String str;
        ng.e eVarH;
        String str2;
        ng.c cVarG;
        cc.j jVar;
        Map<String, String> map4;
        Map<String, String> map5;
        ng.c cVarG2;
        cc.j jVar2;
        ng.c cVarG3;
        Intent intent;
        cc.j<? extends ng.c, ng.e> jVar3;
        ng.c cVar;
        super.D();
        p3 p3Var = this.W;
        Object hVar = null;
        if (p3Var != null) {
            cg.l lVar = cg.l.f5870f;
            lVar.getClass();
            cg.w wVarB2 = cg.k.b(lVar, null);
            e2.f761a.getClass();
            ah.i0 i0Var = e2.f765e;
            ng.e eVarH2 = ah.i0.h(i0Var, (wVarB2 == null || (map3 = wVarB2.f5919c) == null) ? null : map3.get(LocalChannelInfo.KEY_CHANNEL));
            ng.c cVarG4 = ah.i0.g(i0Var, (wVarB2 == null || (map2 = wVarB2.f5919c) == null) ? null : map2.get(com.huawei.openalliance.ad.constant.w.cl), null, 2);
            if (cVarG4 == null) {
                cVarG4 = eVarH2 != null ? eVarH2.f29048f : null;
            }
            fg.c cVar2 = kotlin.jvm.internal.l.a((wVarB2 == null || (map = wVarB2.f5919c) == null) ? null : map.get("type"), "archive") ? wVarB2.f5918b : null;
            p3 p3Var2 = this.W;
            if (p3Var2 != null) {
                p3Var2.f33097m = null;
                ng.c cVar3 = cVarG4 == null ? (ng.c) p3Var2.f33098n.f5588a : cVarG4;
                if (cVar2 != null) {
                    eVar = eVarH2;
                } else {
                    eVar = eVarH2 != null ? null : (ng.e) p3Var2.f33098n.f5589b;
                }
                if (cVar2 != null) {
                    hVar = new ng.h(cVar2);
                } else {
                    if (eVarH2 != null) {
                        obj = eVarH2;
                    }
                    p3.h(p3Var2, cVar3, eVar, obj, new n3(p3Var2, 0), 8);
                }
                obj = hVar;
                p3.h(p3Var2, cVar3, eVar, obj, new n3(p3Var2, 0), 8);
            }
            if (eVarH2 != null) {
                T(cVarG4, eVarH2);
                return;
            }
            return;
        }
        pc.a<? extends cc.j<? extends ng.c, ng.e>> aVar = this.X;
        if (aVar != null) {
            jVar2 = (cc.j) aVar.invoke();
        } else if (p3Var == null || (jVar3 = p3Var.f33098n) == null || (cVar = (ng.c) jVar3.f5588a) == null || cVar.f29017a != og.i.Adult) {
            fragmentActivityD = d();
            if (fragmentActivityD != null || (intent = fragmentActivityD.getIntent()) == null) {
                bread = null;
            } else {
                bread = (Bread) intent.getParcelableExtra("bread");
            }
            if (bread != null) {
                cVarG3 = bread.G();
                e2.f761a.getClass();
                ng.e eVarH3 = ah.i0.h(e2.f765e, bread.f33639b);
                if (cVarG3 != null || eVarH3 == null) {
                    e2.f761a.getClass();
                    if (ag.h0.E(p2.j(e2.f764d, am.bj)) != null || (cVarG2 = ah.i0.g(e2.f765e, null, p2.i(am.bj), 1)) == null) {
                        cg.l lVar2 = cg.l.f5870f;
                        lVar2.getClass();
                        wVarB = cg.k.b(lVar2, null);
                        ah.i0 i0Var2 = e2.f765e;
                        if (wVarB != null || (map5 = wVarB.f5919c) == null) {
                            str = null;
                        } else {
                            str = map5.get(LocalChannelInfo.KEY_CHANNEL);
                        }
                        eVarH = ah.i0.h(i0Var2, str);
                        if (wVarB != null || (map4 = wVarB.f5919c) == null) {
                            str2 = null;
                        } else {
                            str2 = map4.get(com.huawei.openalliance.ad.constant.w.cl);
                        }
                        cVarG = ah.i0.g(i0Var2, str2, null, 2);
                        if (cVarG == null) {
                            if (eVarH != null) {
                                cVarG = eVarH.f29048f;
                            } else {
                                cVarG = null;
                            }
                        }
                        if (((int) g3.f26674f3.t(true)) < 0 || cVarG == null || eVarH == null) {
                            jVar2 = null;
                        } else {
                            jVar = new cc.j(cVarG, eVarH);
                        }
                    } else {
                        jVar = new cc.j(cVarG2, null);
                    }
                } else {
                    jVar = new cc.j(cVarG3, eVarH3);
                }
                jVar2 = jVar;
            } else {
                e2.f761a.getClass();
                if (ag.h0.E(p2.j(e2.f764d, am.bj)) != null) {
                    cg.l lVar3 = cg.l.f5870f;
                    lVar3.getClass();
                    wVarB = cg.k.b(lVar3, null);
                    ah.i0 i0Var3 = e2.f765e;
                    if (wVarB != null) {
                        str = null;
                    } else {
                        str = null;
                    }
                    eVarH = ah.i0.h(i0Var3, str);
                    if (wVarB != null) {
                        str2 = null;
                    } else {
                        str2 = null;
                    }
                    cVarG = ah.i0.g(i0Var3, str2, null, 2);
                    if (cVarG == null) {
                        if (eVarH != null) {
                            cVarG = eVarH.f29048f;
                        } else {
                            cVarG = null;
                        }
                    }
                    if (((int) g3.f26674f3.t(true)) < 0) {
                        jVar = new cc.j(cVarG, eVarH);
                        jVar2 = jVar;
                    }
                    jVar2 = null;
                } else {
                    cg.l lVar4 = cg.l.f5870f;
                    lVar4.getClass();
                    wVarB = cg.k.b(lVar4, null);
                    ah.i0 i0Var4 = e2.f765e;
                    if (wVarB != null) {
                        str = null;
                    } else {
                        str = null;
                    }
                    eVarH = ah.i0.h(i0Var4, str);
                    if (wVarB != null) {
                        str2 = null;
                    } else {
                        str2 = null;
                    }
                    cVarG = ah.i0.g(i0Var4, str2, null, 2);
                    if (cVarG == null) {
                        if (eVarH != null) {
                            cVarG = eVarH.f29048f;
                        } else {
                            cVarG = null;
                        }
                    }
                    if (((int) g3.f26674f3.t(true)) < 0) {
                        jVar = new cc.j(cVarG, eVarH);
                        jVar2 = jVar;
                    }
                    jVar2 = null;
                }
            }
        } else {
            g3.f26686i.getClass();
            if (g3.a.k()) {
                fragmentActivityD = d();
                if (fragmentActivityD != null) {
                    bread = null;
                } else {
                    bread = null;
                }
                if (bread != null) {
                    cVarG3 = bread.G();
                    e2.f761a.getClass();
                    ng.e eVarH4 = ah.i0.h(e2.f765e, bread.f33639b);
                    if (cVarG3 != null) {
                        e2.f761a.getClass();
                        if (ag.h0.E(p2.j(e2.f764d, am.bj)) != null) {
                            cg.l lVar5 = cg.l.f5870f;
                            lVar5.getClass();
                            wVarB = cg.k.b(lVar5, null);
                            ah.i0 i0Var5 = e2.f765e;
                            if (wVarB != null) {
                                str = null;
                            } else {
                                str = null;
                            }
                            eVarH = ah.i0.h(i0Var5, str);
                            if (wVarB != null) {
                                str2 = null;
                            } else {
                                str2 = null;
                            }
                            cVarG = ah.i0.g(i0Var5, str2, null, 2);
                            if (cVarG == null) {
                                if (eVarH != null) {
                                    cVarG = eVarH.f29048f;
                                } else {
                                    cVarG = null;
                                }
                            }
                            if (((int) g3.f26674f3.t(true)) < 0) {
                                jVar = new cc.j(cVarG, eVarH);
                                jVar2 = jVar;
                            }
                            jVar2 = null;
                        } else {
                            cg.l lVar6 = cg.l.f5870f;
                            lVar6.getClass();
                            wVarB = cg.k.b(lVar6, null);
                            ah.i0 i0Var6 = e2.f765e;
                            if (wVarB != null) {
                                str = null;
                            } else {
                                str = null;
                            }
                            eVarH = ah.i0.h(i0Var6, str);
                            if (wVarB != null) {
                                str2 = null;
                            } else {
                                str2 = null;
                            }
                            cVarG = ah.i0.g(i0Var6, str2, null, 2);
                            if (cVarG == null) {
                                if (eVarH != null) {
                                    cVarG = eVarH.f29048f;
                                } else {
                                    cVarG = null;
                                }
                            }
                            if (((int) g3.f26674f3.t(true)) < 0) {
                                jVar = new cc.j(cVarG, eVarH);
                                jVar2 = jVar;
                            }
                            jVar2 = null;
                        }
                    } else {
                        e2.f761a.getClass();
                        if (ag.h0.E(p2.j(e2.f764d, am.bj)) != null) {
                            cg.l lVar7 = cg.l.f5870f;
                            lVar7.getClass();
                            wVarB = cg.k.b(lVar7, null);
                            ah.i0 i0Var7 = e2.f765e;
                            if (wVarB != null) {
                                str = null;
                            } else {
                                str = null;
                            }
                            eVarH = ah.i0.h(i0Var7, str);
                            if (wVarB != null) {
                                str2 = null;
                            } else {
                                str2 = null;
                            }
                            cVarG = ah.i0.g(i0Var7, str2, null, 2);
                            if (cVarG == null) {
                                if (eVarH != null) {
                                    cVarG = eVarH.f29048f;
                                } else {
                                    cVarG = null;
                                }
                            }
                            if (((int) g3.f26674f3.t(true)) < 0) {
                                jVar = new cc.j(cVarG, eVarH);
                                jVar2 = jVar;
                            }
                            jVar2 = null;
                        } else {
                            cg.l lVar8 = cg.l.f5870f;
                            lVar8.getClass();
                            wVarB = cg.k.b(lVar8, null);
                            ah.i0 i0Var8 = e2.f765e;
                            if (wVarB != null) {
                                str = null;
                            } else {
                                str = null;
                            }
                            eVarH = ah.i0.h(i0Var8, str);
                            if (wVarB != null) {
                                str2 = null;
                            } else {
                                str2 = null;
                            }
                            cVarG = ah.i0.g(i0Var8, str2, null, 2);
                            if (cVarG == null) {
                                if (eVarH != null) {
                                    cVarG = eVarH.f29048f;
                                } else {
                                    cVarG = null;
                                }
                            }
                            if (((int) g3.f26674f3.t(true)) < 0) {
                                jVar = new cc.j(cVarG, eVarH);
                                jVar2 = jVar;
                            }
                            jVar2 = null;
                        }
                    }
                } else {
                    e2.f761a.getClass();
                    if (ag.h0.E(p2.j(e2.f764d, am.bj)) != null) {
                        cg.l lVar9 = cg.l.f5870f;
                        lVar9.getClass();
                        wVarB = cg.k.b(lVar9, null);
                        ah.i0 i0Var9 = e2.f765e;
                        if (wVarB != null) {
                            str = null;
                        } else {
                            str = null;
                        }
                        eVarH = ah.i0.h(i0Var9, str);
                        if (wVarB != null) {
                            str2 = null;
                        } else {
                            str2 = null;
                        }
                        cVarG = ah.i0.g(i0Var9, str2, null, 2);
                        if (cVarG == null) {
                            if (eVarH != null) {
                                cVarG = eVarH.f29048f;
                            } else {
                                cVarG = null;
                            }
                        }
                        if (((int) g3.f26674f3.t(true)) < 0) {
                            jVar = new cc.j(cVarG, eVarH);
                            jVar2 = jVar;
                        }
                        jVar2 = null;
                    } else {
                        cg.l lVar10 = cg.l.f5870f;
                        lVar10.getClass();
                        wVarB = cg.k.b(lVar10, null);
                        ah.i0 i0Var10 = e2.f765e;
                        if (wVarB != null) {
                            str = null;
                        } else {
                            str = null;
                        }
                        eVarH = ah.i0.h(i0Var10, str);
                        if (wVarB != null) {
                            str2 = null;
                        } else {
                            str2 = null;
                        }
                        cVarG = ah.i0.g(i0Var10, str2, null, 2);
                        if (cVarG == null) {
                            if (eVarH != null) {
                                cVarG = eVarH.f29048f;
                            } else {
                                cVarG = null;
                            }
                        }
                        if (((int) g3.f26674f3.t(true)) < 0) {
                            jVar = new cc.j(cVarG, eVarH);
                            jVar2 = jVar;
                        }
                        jVar2 = null;
                    }
                }
            } else {
                jVar2 = null;
            }
        }
        final FragmentActivity fragmentActivityK = K();
        ListWDesc listWDesc = this.V;
        this.W = new p3(fragmentActivityK, listWDesc == null ? null : listWDesc, false, jVar2 != null ? (ng.c) jVar2.f5588a : null, null, jVar2 != null ? (ng.e) jVar2.f5589b : null, new pc.p() { // from class: jg.d1
            @Override // pc.p
            public final Object invoke(Object obj2, Object obj3) {
                String str3;
                ng.c cVar4 = (ng.c) obj2;
                ng.e eVar2 = (ng.e) obj3;
                j1 j1Var = this.f25672a;
                SurfaceView surfaceView = j1Var.Z;
                FragmentActivity fragmentActivity = fragmentActivityK;
                if (surfaceView == null) {
                    if (cVar4 != null) {
                        str3 = cVar4.f29019c;
                    } else {
                        ng.c cVar5 = eVar2.f29048f;
                        str3 = cVar5 != null ? cVar5.f29019c : null;
                    }
                    nh.u.a.a(fragmentActivity, 0, eVar2, null, new Bread(str3, eVar2.f29043a), 0L, null, false, false, 0, 992);
                    return cc.r.f5602a;
                }
                cc.n nVar = ag.g0.f588c;
                Integer num = 16;
                long jLongValue = num.longValue();
                i1 i1Var = new i1(j1Var, fragmentActivity, eVar2, cVar4);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(i1Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(i1Var, jLongValue);
                }
                return cc.r.f5602a;
            }
        }, new pc.r() { // from class: jg.e1
            @Override // pc.r
            public final Object a(Object obj2, Object obj3, Object obj4, Object obj5) {
                String str3;
                ng.c cVar4 = (ng.c) obj2;
                ng.e eVar2 = (ng.e) obj3;
                ng.h hVar2 = (ng.h) obj4;
                long jLongValue = ((Long) obj5).longValue();
                if (cVar4 != null) {
                    str3 = cVar4.f29019c;
                } else {
                    ng.c cVar5 = eVar2.f29048f;
                    str3 = cVar5 != null ? cVar5.f29019c : null;
                }
                nh.u.a.a(fragmentActivityK, 1, eVar2, hVar2, new Bread(str3, eVar2.f29043a), jLongValue, null, false, false, 0, 960);
                return cc.r.f5602a;
            }
        }, null, true);
    }

    @Override // androidx.fragment.app.c
    public final void G() {
        tg.h hVar = this.f25702a0;
        if (hVar != null) {
            hVar.j();
        }
        this.E = true;
    }

    @Override // lh.b
    public final String P() {
        return "live";
    }

    @Override // lh.b
    public final int R() {
        boolean z10 = vh.m1.f35931a;
        return vh.m1.y(d()) ? R.layout.live_screen_vert : R.layout.live_screen;
    }

    @Override // lh.b
    public final boolean S() {
        p3 p3Var;
        cc.n nVar = vh.p.f35950a;
        return (vh.p.k() || (p3Var = this.W) == null || !p3.g(p3Var, true, 5)) ? false : true;
    }

    public final void T(ng.c cVar, ng.e eVar) {
        tg.h hVar = this.f25702a0;
        if (hVar != null) {
            hVar.j();
        }
        SurfaceView surfaceView = this.Z;
        if (surfaceView != null) {
            surfaceView.setAlpha(0.0f);
        }
        ag.g0.d(new hh.t(eVar, this, cVar, 1));
    }

    @Override // lh.b, androidx.fragment.app.c
    public final View x(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        ViewGroup viewGroup2;
        View viewX = super.x(layoutInflater, viewGroup, bundle);
        this.V = (ListWDesc) viewX.findViewById(R.id.list_holder);
        cc.n nVar = vh.p.f35950a;
        if (vh.p.k() || !f3.f26605c0.a()) {
            viewGroup2 = null;
        } else {
            viewGroup2 = (ViewGroup) viewX.findViewById(R.id.media_holder);
            this.Y = viewGroup2;
        }
        if (viewGroup2 != null) {
            SurfaceView surfaceView = new SurfaceView(j());
            surfaceView.setZOrderMediaOverlay(true);
            this.Z = surfaceView;
            surfaceView.setClickable(true);
            surfaceView.setOnClickListener(new f1(this, 0));
            viewGroup2.addView(surfaceView, new FrameLayout.LayoutParams(-1, -1, 17));
        }
        return viewX;
    }

    @Override // androidx.fragment.app.c
    public final void z() {
        tg.h hVar = this.f25702a0;
        if (hVar != null) {
            hVar.b();
        }
        this.f25702a0 = null;
        this.E = true;
    }
}
