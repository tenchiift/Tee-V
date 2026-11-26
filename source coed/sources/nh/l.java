package nh;

import ag.g0;
import ah.e2;
import ah.m4;
import ah.p2;
import ah.v1;
import android.annotation.SuppressLint;
import android.app.Activity;
import android.app.Dialog;
import android.content.Intent;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.Handler;
import android.view.Display;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import com.applovin.impl.ya;
import com.applovin.impl.za;
import com.google.android.exoplayer.text.SubtitleLayout;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Semaphore;
import jg.q0;
import kg.e3;
import kg.g3;
import og.i0;
import oh.c1;
import sh.c4;
import sh.f2;
import sh.g2;
import sh.o0;
import sh.q1;
import sh.r2;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView;
import studio.scillarium.ottnavigator.ui.views.HudInfoView;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import vh.h0;
import vh.k0;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PlayerActivity f29141a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final u f29142b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public cc.j<Integer, Long> f29143c = new cc.j(0, 0L);

    public static final class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                l lVar = l.this;
                PlayerActivity playerActivity = lVar.f29141a;
                u uVar = lVar.f29142b;
                PlayerActivity.B(playerActivity, 0, null, uVar.f29190b, uVar.f29193e, 7, 0L, false, 96);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class b<T> implements Comparator {
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            Display.Mode modeE = androidx.appcompat.view.menu.r.e(t10);
            Float fValueOf = Float.valueOf(modeE.getRefreshRate() * modeE.getPhysicalWidth() * modeE.getPhysicalHeight());
            Display.Mode modeE2 = androidx.appcompat.view.menu.r.e(t11);
            return com.google.android.gms.common.api.internal.n.b(fValueOf, Float.valueOf(modeE2.getRefreshRate() * modeE2.getPhysicalWidth() * modeE2.getPhysicalHeight()));
        }
    }

    public l(u uVar, PlayerActivity playerActivity) {
        this.f29141a = playerActivity;
        this.f29142b = uVar;
    }

    public static cc.r a(l lVar, Display.Mode mode) {
        WindowManager.LayoutParams attributes;
        PlayerActivity playerActivity = lVar.f29141a;
        Window window = playerActivity.getWindow();
        if (window != null && (attributes = window.getAttributes()) != null) {
            attributes.preferredDisplayModeId = mode.getModeId();
            playerActivity.getWindow().setAttributes(attributes);
        }
        return cc.r.f5602a;
    }

    @SuppressLint({"InlinedApi"})
    public final boolean b(int i10, KeyEvent keyEvent) {
        int i11;
        int i12;
        pc.a<Boolean> aVar;
        PlayerLayerOverlayView.b bVar = PlayerLayerOverlayView.b.f33794d;
        cc.n nVar = g0.f588c;
        if (!keyEvent.isCanceled()) {
            this.f29143c = new cc.j(Integer.valueOf(i10), Long.valueOf(System.currentTimeMillis() + g0.f586a));
            Set<Integer> set = k0.f35915a;
            if (set.contains(Integer.valueOf(i10))) {
                ChannelInfoQuickSwitchView channelInfoQuickSwitchView = this.f29141a.u;
                if (channelInfoQuickSwitchView == null) {
                    channelInfoQuickSwitchView = null;
                }
                if (!channelInfoQuickSwitchView.d()) {
                }
                return true;
            }
            Semaphore semaphore = h0.f35876a;
            e3 e3VarD = h0.d(i10, this.f29142b);
            e3 e3Var = e3.f26561h;
            if (e3VarD != e3Var && (aVar = e3VarD.f26594d) != null && ((Boolean) aVar.invoke()).booleanValue()) {
                e(e3VarD, null);
                return true;
            }
            if (set.contains(Integer.valueOf(i10)) || i10 == 19 || i10 == 20 || i10 == 82) {
                keyEvent.startTracking();
                return true;
            }
            if ((i10 == 21 || i10 == 22) && ((this.f29142b.g() && !this.f29142b.h()) || e3VarD != e3Var)) {
                keyEvent.startTracking();
                return true;
            }
            if (e3VarD == e3Var) {
                u uVar = this.f29142b;
                if (!uVar.f29205r) {
                    if (i10 == 21 || i10 == 275 || i10 == 89 || i10 == 137 || i10 == 104) {
                        if (this.f29141a.f33630g.isEmpty()) {
                            if (this.f29142b.e()) {
                                i11 = keyEvent.getRepeatCount() < 15 ? 1 : 2;
                                PlayerActivity playerActivity = this.f29141a;
                                ng.f fVar = playerActivity.G;
                                int i13 = -i11;
                                long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
                                int i14 = i13 + (fVar != null ? fVar.f29062a : 0);
                                playerActivity.H(i14 == 0 ? null : new ng.f(i14, jCurrentTimeMillis));
                                PlayerLayerOverlayView playerLayerOverlayView = this.f29141a.f33406t;
                                if (playerLayerOverlayView == null) {
                                    playerLayerOverlayView = null;
                                }
                                playerLayerOverlayView.a(bVar);
                            } else {
                                u uVar2 = this.f29142b;
                                if (uVar2.f29190b.f29052k) {
                                    h0.b(uVar2, false, 60000L);
                                } else if (uVar2.h()) {
                                    i11 = keyEvent.getRepeatCount() < 15 ? 1 : 2;
                                    PlayerActivity playerActivity2 = this.f29141a;
                                    ng.f fVar2 = playerActivity2.G;
                                    int i15 = -i11;
                                    long jCurrentTimeMillis2 = System.currentTimeMillis() + g0.f586a;
                                    int i16 = i15 + (fVar2 != null ? fVar2.f29062a : 0);
                                    playerActivity2.H(i16 == 0 ? null : new ng.f(i16, jCurrentTimeMillis2));
                                    PlayerLayerOverlayView playerLayerOverlayView2 = this.f29141a.f33406t;
                                    if (playerLayerOverlayView2 == null) {
                                        playerLayerOverlayView2 = null;
                                    }
                                    playerLayerOverlayView2.a(bVar);
                                }
                            }
                        }
                        PlayerActivity playerActivity3 = this.f29141a;
                        PlayerLayerOverlayView playerLayerOverlayView3 = playerActivity3.f33406t;
                        (playerLayerOverlayView3 != null ? playerLayerOverlayView3 : null).getHudInfo().getClass();
                        playerActivity3.w(!HudInfoView.h());
                        return true;
                    }
                    if (i10 == 22 || i10 == 274 || i10 == 90 || i10 == 139 || i10 == 105) {
                        if (this.f29141a.f33630g.isEmpty()) {
                            if (this.f29142b.e()) {
                                if (keyEvent.getRepeatCount() < 15) {
                                    i12 = 1;
                                } else {
                                    i12 = keyEvent.getRepeatCount() < 40 ? 3 : 5;
                                }
                                PlayerActivity playerActivity4 = this.f29141a;
                                ng.f fVar3 = playerActivity4.G;
                                long jCurrentTimeMillis3 = System.currentTimeMillis() + g0.f586a;
                                int i17 = i12 + (fVar3 != null ? fVar3.f29062a : 0);
                                playerActivity4.H(i17 == 0 ? null : new ng.f(i17, jCurrentTimeMillis3));
                                PlayerLayerOverlayView playerLayerOverlayView4 = this.f29141a.f33406t;
                                if (playerLayerOverlayView4 == null) {
                                    playerLayerOverlayView4 = null;
                                }
                                playerLayerOverlayView4.a(bVar);
                            } else if (this.f29142b.h()) {
                                i11 = keyEvent.getRepeatCount() < 15 ? 1 : 2;
                                PlayerActivity playerActivity5 = this.f29141a;
                                ng.f fVar4 = playerActivity5.G;
                                long jCurrentTimeMillis4 = System.currentTimeMillis() + g0.f586a;
                                int i18 = i11 + (fVar4 != null ? fVar4.f29062a : 0);
                                playerActivity5.H(i18 == 0 ? null : new ng.f(i18, jCurrentTimeMillis4));
                                PlayerLayerOverlayView playerLayerOverlayView5 = this.f29141a.f33406t;
                                if (playerLayerOverlayView5 == null) {
                                    playerLayerOverlayView5 = null;
                                }
                                playerLayerOverlayView5.a(bVar);
                            }
                        }
                        PlayerActivity playerActivity6 = this.f29141a;
                        PlayerLayerOverlayView playerLayerOverlayView6 = playerActivity6.f33406t;
                        (playerLayerOverlayView6 != null ? playerLayerOverlayView6 : null).getHudInfo().getClass();
                        playerActivity6.w(!HudInfoView.h());
                        return true;
                    }
                    if (7 > i10 || i10 >= 17) {
                        if (i10 == 87) {
                            h0.m(uVar, this.f29141a);
                            return true;
                        }
                        if (i10 == 88) {
                            h0.n(uVar, this.f29141a);
                            return true;
                        }
                    } else if (!g3.P.l(true)) {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        if (studio.scillarium.ottnavigator.b.a.a().l()) {
                        }
                    }
                }
            }
            return true;
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @SuppressLint({"InlinedApi"})
    public final boolean c(int i10, KeyEvent keyEvent) {
        ng.c cVarG;
        cc.n nVar = g0.f588c;
        if (!keyEvent.isCanceled()) {
            int i11 = 1;
            if (((Number) this.f29143c.f5588a).intValue() == i10 && ((Number) this.f29143c.f5589b).longValue() + ((long) 2000) >= System.currentTimeMillis() + g0.f586a) {
                boolean zContains = k0.f35915a.contains(Integer.valueOf(i10));
                PlayerActivity playerActivity = this.f29141a;
                if (zContains) {
                    ChannelInfoQuickSwitchView channelInfoQuickSwitchView = playerActivity.u;
                    if (channelInfoQuickSwitchView == null) {
                        channelInfoQuickSwitchView = null;
                    }
                    if (channelInfoQuickSwitchView.d()) {
                        ChannelInfoQuickSwitchView channelInfoQuickSwitchView2 = playerActivity.u;
                        if (channelInfoQuickSwitchView2 == null) {
                            channelInfoQuickSwitchView2 = null;
                        }
                        if (channelInfoQuickSwitchView2.d()) {
                            ChannelInfoQuickSwitchView.b bVar = channelInfoQuickSwitchView2.f33676c;
                            if (bVar != null) {
                                bVar.run();
                                return true;
                            }
                        }
                        return true;
                    }
                }
                Semaphore semaphore = h0.f35876a;
                u uVar = this.f29142b;
                e3 e3VarD = h0.d(i10, uVar);
                if (e3VarD != e3.f26561h) {
                    pc.a<Boolean> aVar = e3VarD.f26594d;
                    if (aVar == null || !((Boolean) aVar.invoke()).booleanValue()) {
                        return e(e3VarD, null);
                    }
                    return true;
                }
                if (i10 == 76) {
                    if (keyEvent.hasModifiers(1)) {
                        new q1(uVar).y();
                        return true;
                    }
                    new q1(uVar).E(null);
                    return true;
                }
                if (i10 == 222) {
                    new q1(uVar).D(null);
                    return false;
                }
                if (i10 == 175) {
                    new q1(uVar).D(null);
                    return false;
                }
                if (i10 == 241) {
                    new q1(uVar).u(null);
                    return false;
                }
                if (7 <= i10 && i10 < 17 && !g3.P.l(true)) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                        boolean z10 = m1.f35931a;
                        m1.B(playerActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium), null);
                        cc.r rVar = cc.r.f5602a;
                        return true;
                    }
                    Bread bread = uVar.f29193e;
                    if (bread == null || (cVarG = bread.G()) == null) {
                        cVarG = uVar.f29190b.f29048f;
                    }
                    new sh.m(uVar.f29189a, cVarG, i10 - 7, new jh.r(cVarG, this, i11));
                    return true;
                }
            } else if (i10 == 4) {
                return true;
            }
        }
        return false;
    }

    public final boolean d(int i10) {
        e3 e3VarU;
        cc.n nVar = g0.f588c;
        if (k0.f35915a.contains(Integer.valueOf(i10))) {
            e3VarU = g3.f26706l2.u();
        } else if (i10 == 21) {
            e3VarU = g3.f26678g2.u();
        } else if (i10 == 22) {
            e3VarU = g3.f26764v2.u();
        } else if (i10 == 19) {
            e3VarU = g3.C2.u();
        } else if (i10 == 20) {
            e3VarU = g3.f26663d2.u();
        } else {
            e3VarU = i10 == 82 ? g3.f26689i2.u() : null;
        }
        if (e3VarU == null) {
            return false;
        }
        e(e3VarU, null);
        return true;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:197:0x0675  */
    /* JADX WARN: Code duplicated, block: B:199:0x067d  */
    /* JADX WARN: Code duplicated, block: B:204:0x068c  */
    /* JADX WARN: Code duplicated, block: B:206:0x0696  */
    /* JADX WARN: Code duplicated, block: B:209:0x069b  */
    /* JADX WARN: Code duplicated, block: B:211:0x069e  */
    /* JADX WARN: Code duplicated, block: B:213:0x06a2  */
    /* JADX WARN: Code duplicated, block: B:219:0x06ac  */
    /* JADX WARN: Code duplicated, block: B:220:0x06ae  */
    /* JADX WARN: Code duplicated, block: B:223:0x06b2  */
    /* JADX WARN: Code duplicated, block: B:225:0x06b8  */
    /* JADX WARN: Code duplicated, block: B:226:0x06bd  */
    /* JADX WARN: Code duplicated, block: B:229:0x06e0  */
    /* JADX WARN: Code duplicated, block: B:230:0x06e2  */
    /* JADX WARN: Code duplicated, block: B:232:0x06e5  */
    /* JADX WARN: Code duplicated, block: B:234:0x06eb  */
    /* JADX WARN: Code duplicated, block: B:235:0x06f0  */
    /* JADX WARN: Code duplicated, block: B:240:0x0714  */
    /* JADX WARN: Code duplicated, block: B:241:0x071a  */
    /* JADX WARN: Code duplicated, block: B:243:0x0722  */
    /* JADX WARN: Code duplicated, block: B:314:0x08db  */
    /* JADX WARN: Code duplicated, block: B:43:0x0127  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0, types: [pc.a] */
    /* JADX WARN: Type inference failed for: r10v2, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r10v37 */
    /* JADX WARN: Type inference failed for: r2v22, types: [T, nh.j] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final boolean e(e3 e3Var, Integer num) {
        ng.e eVar;
        int iT;
        Long l10;
        long jCurrentTimeMillis;
        boolean z10;
        boolean z11;
        og.m mVarA;
        og.a0.a aVar;
        og.v vVar;
        String[] strArr;
        boolean z12;
        Long l11;
        long jCurrentTimeMillis2;
        Integer num2;
        ng.h hVar;
        fg.c cVarM;
        ng.c cVar;
        PlayerLayerOverlayView.b bVar = PlayerLayerOverlayView.b.f33794d;
        PlayerLayerOverlayView.b bVar2 = PlayerLayerOverlayView.b.f33791a;
        PlayerActivity playerActivity = this.f29141a;
        u uVar = this.f29142b;
        int i10 = 0;
        int i11 = 0;
        z = false;
        boolean z13 = false;
        if (e3Var != e3.f26561h) {
            int i12 = 1;
            ?? r10 = 0;
            Object obj = null;
            if (e3Var.f26593c) {
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                    e2.f761a.getClass();
                    if (!e2.f763c) {
                        boolean z14 = m1.f35931a;
                        m1.B(uVar.f29189a, studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium), null);
                    }
                    return true;
                }
            }
            if (uVar.f29205r && e3Var != e3.W) {
                boolean z15 = m1.f35931a;
                PlayerActivity playerActivity2 = this.f29141a;
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                m1.B(playerActivity2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.screen_is_locked), null);
                return true;
            }
            cc.n nVar = g0.f588c;
            boolean z16 = e3Var.f26595e;
            int i13 = 3;
            int i14 = 4;
            int i15 = 2;
            switch (e3Var.ordinal()) {
                case 1:
                    if (playerActivity.x()) {
                        if (g3.m(g3.f26685h4)) {
                            Semaphore semaphore = h0.f35876a;
                            h0.j(this.f29142b, null, 6);
                        } else {
                            new o0(this.f29142b, 0, null, null, 30).a(playerActivity);
                        }
                    }
                    cc.r rVar = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 2:
                    if (playerActivity.x()) {
                        if (g3.m(g3.f26685h4)) {
                            Semaphore semaphore2 = h0.f35876a;
                            u uVar2 = this.f29142b;
                            cc.n nVar2 = ng.b.f29012a;
                            h0.j(uVar2, (ng.c) ng.b.f29012a.getValue(), 4);
                        } else {
                            u uVar3 = this.f29142b;
                            cc.n nVar3 = ng.b.f29012a;
                            new o0(uVar3, 1, (ng.c) ng.b.f29012a.getValue(), null, 20).a(playerActivity);
                        }
                    }
                    cc.r rVar2 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 3:
                    if (playerActivity.x()) {
                        if (g3.m(g3.f26685h4)) {
                            Semaphore semaphore3 = h0.f35876a;
                            u uVar4 = this.f29142b;
                            cc.n nVar4 = ng.b.f29012a;
                            h0.j(uVar4, (ng.c) ng.b.f29014c.getValue(), 4);
                        } else {
                            u uVar5 = this.f29142b;
                            cc.n nVar5 = ng.b.f29012a;
                            new o0(uVar5, 1, (ng.c) ng.b.f29014c.getValue(), null, 20).a(playerActivity);
                        }
                    }
                    cc.r rVar3 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 4:
                    if (playerActivity.x()) {
                        new o0(this.f29142b, 1, null, null, 24).a(playerActivity);
                    }
                    cc.r rVar4 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 5:
                    Semaphore semaphore4 = h0.f35876a;
                    h0.j(this.f29142b, null, 6);
                    cc.r rVar5 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 6:
                    int i16 = uVar.a().u().f30008n;
                    uc.f fVar = new uc.f();
                    int i17 = fVar.f34756a;
                    int i18 = fVar.f34757b;
                    int i19 = i16 + 1;
                    if (i17 > i19 || i19 > i18) {
                        i19 = 1;
                    }
                    e2 e2Var = e2.f761a;
                    e2Var.getClass();
                    p2 p2Var = e2.f764d;
                    ng.e eVarB = uVar.b();
                    p2Var.getClass();
                    ah.m1 m1VarQ = eVarB.q();
                    m1VarQ.getClass();
                    g3.f26686i.getClass();
                    String str = (String) g3.a.h().get(Integer.valueOf(i19));
                    if (str == null) {
                        str = (String) ((Map.Entry) g3.a.h().entrySet().iterator().next()).getValue();
                    }
                    m1VarQ.f905n = str;
                    cc.r rVar6 = cc.r.f5602a;
                    e2Var.getClass();
                    v1 v1Var = e2.f769i;
                    v1Var.getClass();
                    v1Var.f1057f.a();
                    i0 i0VarU = uVar.a().u();
                    i0VarU.f30008n = i19;
                    i0VarU.a();
                    playerActivity.w(z16);
                    return true;
                case 7:
                    if (Build.VERSION.SDK_INT >= 26) {
                        uVar.a().I();
                    } else {
                        boolean z17 = m1.f35931a;
                        PlayerActivity playerActivityA = uVar.a();
                        studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                        m1.B(playerActivityA, studio.scillarium.ottnavigator.b.a.a().getString(R.string.err_need_newer_android), null);
                        cc.r rVar7 = cc.r.f5602a;
                    }
                    playerActivity.w(z16);
                    return true;
                case 8:
                    WeakReference<ng.e> weakReference = studio.scillarium.ottnavigator.a.f33455h;
                    if (weakReference == null || (eVar = weakReference.get()) == null) {
                        cc.j<ng.e, Bread> jVar = uVar.f29197i;
                        eVar = jVar != null ? (ng.e) jVar.f5588a : null;
                    }
                    if (eVar == null || eVar.equals(uVar.f29190b)) {
                        eVar = null;
                    }
                    ng.e eVarA = fh.i.a(playerActivity, eVar, Collections.singletonList(uVar.f29190b));
                    if (eVarA != null) {
                        ((lh.v) playerActivity.A.getValue()).g(eVarA);
                    } else {
                        og.a0 a0Var = og.a0.f29882a;
                        if (og.a0.g()) {
                            final kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
                            ?? r11 = new pc.p() { // from class: nh.j
                                @Override // pc.p
                                public final Object invoke(Object obj2, Object obj3) {
                                    ng.c cVar2 = (ng.c) obj2;
                                    ng.e eVar2 = (ng.e) obj3;
                                    final l lVar = this.f29137a;
                                    final kotlin.jvm.internal.a0 a0Var3 = a0Var2;
                                    new c4(cVar2, null, eVar2, new pc.p() { // from class: nh.i
                                        @Override // pc.p
                                        public final Object invoke(Object obj4, Object obj5) {
                                            ng.c cVar3 = (ng.c) obj4;
                                            ng.e eVar3 = (ng.e) obj5;
                                            l lVar2 = lVar;
                                            PlayerActivity playerActivity3 = lVar2.f29141a;
                                            ng.e eVarA2 = fh.i.a(playerActivity3, eVar3, Collections.singletonList(lVar2.f29142b.f29190b));
                                            if (eVarA2 != null) {
                                                ((lh.v) playerActivity3.A.getValue()).g(eVarA2);
                                            } else {
                                                ((pc.p) a0Var3.f27018a).invoke(cVar3, eVar3);
                                            }
                                            return cc.r.f5602a;
                                        }
                                    }, null, null, false, 230).m(lVar.f29141a);
                                    return cc.r.f5602a;
                                }
                            };
                            a0Var2.f27018a = r11;
                            Bread bread = uVar.f29193e;
                            r11.invoke(bread != null ? bread.G() : 0, uVar.f29190b);
                        }
                    }
                    cc.r rVar8 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 9:
                    uVar.f29189a.finish();
                    Intent intent = new Intent(uVar.f29189a, (Class<?>) StudioActivity.class);
                    intent.putExtra(LocalChannelInfo.KEY_CHANNEL, uVar.f29190b.f29043a);
                    ng.e eVarB2 = ((lh.v) playerActivity.A.getValue()).b();
                    if (eVarB2 != null && !eVarB2.equals(uVar.f29190b)) {
                        intent.putExtra("channel2", eVarB2.f29043a);
                    }
                    uVar.a().startActivity(intent);
                    cc.r rVar9 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 10:
                    lh.v vVar2 = (lh.v) playerActivity.A.getValue();
                    if (vVar2.f27981i) {
                        vVar2.j();
                    }
                    vVar2.h();
                    cc.r rVar10 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 11:
                    if (((lh.v) playerActivity.A.getValue()).c()) {
                        ((lh.v) playerActivity.A.getValue()).i();
                    }
                    cc.r rVar11 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 12:
                    new q1(uVar).y();
                    cc.r rVar12 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 13:
                    q1 q1Var = new q1(uVar);
                    studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                    q1Var.C(2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_video), false);
                    cc.r rVar13 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 14:
                    q1 q1Var2 = new q1(uVar);
                    studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                    q1Var2.C(1, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_audio), false);
                    cc.r rVar14 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 15:
                    q1 q1Var3 = new q1(uVar);
                    studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                    q1Var3.C(3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_sub), false);
                    cc.r rVar15 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 16:
                    boolean z18 = uVar.f29206s;
                    uVar.f29206s = !z18;
                    i10 = z18 ? 0 : 8;
                    ((u.b) uVar.f29212z.getValue()).f29217e.setVisibility(i10);
                    SubtitleLayout subtitleLayout = ((u.b) uVar.f29212z.getValue()).f29220h;
                    if (subtitleLayout != null) {
                        subtitleLayout.setVisibility(i10);
                        cc.r rVar16 = cc.r.f5602a;
                    }
                    ((u.b) uVar.f29212z.getValue()).a().setVisibility(i10);
                    cc.r rVar17 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 17:
                    new q1(uVar).u(null);
                    cc.r rVar18 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 18:
                    c1.b(uVar.b(), uVar.a(), null, null, null, 28);
                    cc.r rVar19 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 19:
                    q1.c cVar2 = q1.j;
                    q1.a.b(playerActivity, uVar.m(false));
                    cc.r rVar20 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 20:
                    new sh.b0().b(playerActivity, new jh.e(this, i15));
                    cc.r rVar21 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 21:
                    if (uVar.e() || uVar.h()) {
                        ng.f fVar2 = playerActivity.G;
                        cc.n nVar6 = g0.f588c;
                        long jCurrentTimeMillis3 = g0.f586a + System.currentTimeMillis();
                        int i20 = (-1) + (fVar2 != null ? fVar2.f29062a : 0);
                        playerActivity.H(i20 == 0 ? null : new ng.f(i20, jCurrentTimeMillis3));
                        playerActivity.v().a(bVar);
                        playerActivity.v().getHudInfo().getClass();
                        if (HudInfoView.h()) {
                            playerActivity.f33400n = 0L;
                            PlayerHud playerHud = playerActivity.f33407v;
                            (playerHud != null ? playerHud : null).setVisibility(8);
                        }
                        cc.r rVar22 = cc.r.f5602a;
                        z16 = z13;
                        playerActivity.w(z16);
                        return true;
                    }
                    if (uVar.b().k()) {
                        Semaphore semaphore5 = h0.f35876a;
                        h0.b(uVar, false, (long) (Integer.valueOf((int) g3.f26724o3.t(true)).doubleValue() * 1000));
                    }
                    z13 = z16;
                    cc.r rVar23 = cc.r.f5602a;
                    z16 = z13;
                    playerActivity.w(z16);
                    return true;
                case 22:
                    if (uVar.e() || uVar.h()) {
                        ng.f fVar3 = playerActivity.G;
                        cc.n nVar7 = g0.f588c;
                        long jCurrentTimeMillis4 = g0.f586a + System.currentTimeMillis();
                        int i21 = (fVar3 != null ? fVar3.f29062a : 0) + 1;
                        playerActivity.H(i21 == 0 ? null : new ng.f(i21, jCurrentTimeMillis4));
                        playerActivity.v().a(bVar);
                        playerActivity.v().getHudInfo().getClass();
                        if (HudInfoView.h()) {
                            playerActivity.f33400n = 0L;
                            PlayerHud playerHud2 = playerActivity.f33407v;
                            (playerHud2 != null ? playerHud2 : null).setVisibility(8);
                        } else {
                            z13 = z16;
                        }
                    } else {
                        z13 = z16;
                    }
                    cc.r rVar24 = cc.r.f5602a;
                    z16 = z13;
                    playerActivity.w(z16);
                    return true;
                case 23:
                    if (vh.k.a(-1, uVar.a().u())) {
                        playerActivity.v().a(bVar2);
                        cc.r rVar25 = cc.r.f5602a;
                        playerActivity.w(z16);
                        return true;
                    }
                    break;
                case 24:
                    if (vh.k.a(1, uVar.a().u())) {
                        playerActivity.v().a(bVar2);
                        cc.r rVar26 = cc.r.f5602a;
                        playerActivity.w(z16);
                        return true;
                    }
                    break;
                case 25:
                    playerActivity.v().getSeek_bar_volume().setAlpha(1.0f);
                    playerActivity.v().getSeek_bar_volume().setVisibility(0);
                    playerActivity.v().getSeek_bar_volume().requestFocus();
                    playerActivity.w(z16);
                    return true;
                case 26:
                    if (vh.k.e(uVar.a().u())) {
                        playerActivity.v().a(bVar2);
                        cc.r rVar27 = cc.r.f5602a;
                        playerActivity.w(z16);
                        return true;
                    }
                    break;
                case 27:
                    if (playerActivity.x()) {
                        if (g3.m(g3.f26685h4)) {
                            Semaphore semaphore6 = h0.f35876a;
                            h0.j(this.f29142b, null, 6);
                        } else {
                            u uVar6 = this.f29142b;
                            new o0(uVar6, 5, null, uVar6.b(), 12).a(playerActivity);
                        }
                    }
                    cc.r rVar28 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 28:
                    if (uVar.e()) {
                        PlayerActivity.B(uVar.a(), 0, null, uVar.b(), null, 0, 0L, false, 112);
                    } else if (uVar.b().k()) {
                        e2.f(e2.f761a, new ah.d0(this, 6));
                    }
                    cc.r rVar29 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 29:
                    if (uVar.g() && uVar.b().k()) {
                        Semaphore semaphore7 = h0.f35876a;
                        h0.b(this.f29142b, true, 60000L);
                    }
                    cc.r rVar30 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 30:
                    if (uVar.g() && uVar.b().k()) {
                        Semaphore semaphore8 = h0.f35876a;
                        h0.b(this.f29142b, false, 60000L);
                    }
                    cc.r rVar31 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 31:
                    new q1(uVar).m(playerActivity);
                    cc.r rVar32 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 32:
                    if (playerActivity.x()) {
                        playerActivity.E(false);
                    }
                    cc.r rVar33 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 33:
                    if (playerActivity.x()) {
                        playerActivity.E(true);
                    }
                    cc.r rVar34 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 34:
                    Semaphore semaphore9 = h0.f35876a;
                    h0.l(uVar);
                    cc.r rVar35 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 35:
                    if (uVar.a().u().q()) {
                        i0 i0VarU2 = uVar.a().u();
                        u uVar7 = i0VarU2.f29996a;
                        boolean zG = uVar7.g();
                        PlayerActivity playerActivity3 = uVar7.f29189a;
                        if (zG && uVar7.f29190b.f29052k && g3.A.l(true)) {
                            cc.n nVar8 = g0.f588c;
                            Long l12 = i0VarU2.f30011q;
                            if ((l12 != null ? l12.longValue() : System.currentTimeMillis() + g0.f586a) + ((long) 120000) >= System.currentTimeMillis() + g0.f586a || (cVarM = uVar7.m(false)) == null) {
                                if (uVar7.g()) {
                                    z11 = true;
                                } else {
                                    if (iT == 0) {
                                        og.a0 a0Var3 = og.a0.f29882a;
                                        mVarA = og.a0.a(uVar7.f29190b);
                                        if (mVarA != null) {
                                            aVar = mVarA.f30064a;
                                            if (aVar == null) {
                                                aVar = null;
                                            }
                                            if (aVar != null) {
                                                og.v vVar3 = aVar.f29896l;
                                                if (vVar3 != null) {
                                                }
                                                if (vVar != null) {
                                                    if (strArr.length == 0) {
                                                        z12 = true;
                                                    } else {
                                                        z12 = false;
                                                    }
                                                    if (!z12) {
                                                        cc.n nVar9 = g0.f588c;
                                                        l11 = i0VarU2.f30011q;
                                                        if (l11 != null) {
                                                            jCurrentTimeMillis2 = l11.longValue();
                                                        } else {
                                                            jCurrentTimeMillis2 = System.currentTimeMillis() + g0.f586a;
                                                        }
                                                        num2 = 20;
                                                        if (jCurrentTimeMillis2 + ((long) (num2.doubleValue() * 1000)) < System.currentTimeMillis() + g0.f586a) {
                                                            z10 = true;
                                                        } else {
                                                            z10 = false;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        z11 = true;
                                    } else {
                                        cc.n nVar10 = g0.f588c;
                                        l10 = i0VarU2.f30011q;
                                        if (l10 != null) {
                                            jCurrentTimeMillis = l10.longValue();
                                        } else {
                                            jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
                                        }
                                        if (jCurrentTimeMillis + ((long) (Integer.valueOf(iT).doubleValue() * 1000)) < System.currentTimeMillis() + g0.f586a) {
                                            z10 = true;
                                        } else {
                                            z10 = false;
                                        }
                                    }
                                    z11 = !z10;
                                }
                                if (z11) {
                                    cc.n nVar11 = g0.f588c;
                                    i0VarU2.z(false);
                                } else {
                                    cc.n nVar12 = g0.f588c;
                                    ng.e eVar2 = uVar7.f29190b;
                                    hVar = uVar7.f29192d;
                                    if (hVar == null) {
                                        hVar = new ng.h(uVar7.m(false));
                                    }
                                    PlayerActivity.D(playerActivity3, eVar2, hVar, uVar7.f29193e, i0VarU2.f() + uVar7.f29194f, 16);
                                }
                            } else {
                                Long l13 = i0VarU2.f30011q;
                                long jLongValue = l13 != null ? l13.longValue() : System.currentTimeMillis() + g0.f586a;
                                long j = cVarM.f22874g;
                                long j10 = jLongValue - j;
                                if (j10 < Math.abs(cVarM.f22875h - j)) {
                                    og.b0.f(uVar7.f29190b.f29045c);
                                    playerActivity3.C(uVar7.f29190b, new ng.h(cVarM), uVar7.f29193e, j10, true);
                                }
                            }
                        } else {
                            if (uVar7.g() && (iT = (int) g3.B.t(true)) != -1) {
                                if (iT == 0) {
                                    og.a0 a0Var4 = og.a0.f29882a;
                                    mVarA = og.a0.a(uVar7.f29190b);
                                    if (mVarA != null) {
                                        aVar = mVarA.f30064a;
                                        if (aVar == null) {
                                            aVar = null;
                                        }
                                        if (aVar != null) {
                                            og.v vVar4 = aVar.f29896l;
                                            vVar = vVar4 != null ? vVar4 : null;
                                            if (vVar != null && (strArr = vVar.f30105o) != null) {
                                                if (strArr.length == 0) {
                                                    z12 = true;
                                                } else {
                                                    z12 = false;
                                                }
                                                if (!z12) {
                                                    cc.n nVar13 = g0.f588c;
                                                    l11 = i0VarU2.f30011q;
                                                    if (l11 != null) {
                                                        jCurrentTimeMillis2 = l11.longValue();
                                                    } else {
                                                        jCurrentTimeMillis2 = System.currentTimeMillis() + g0.f586a;
                                                    }
                                                    num2 = 20;
                                                    if (jCurrentTimeMillis2 + ((long) (num2.doubleValue() * 1000)) < System.currentTimeMillis() + g0.f586a) {
                                                        z10 = true;
                                                    } else {
                                                        z10 = false;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    z11 = true;
                                } else {
                                    cc.n nVar14 = g0.f588c;
                                    l10 = i0VarU2.f30011q;
                                    if (l10 != null) {
                                        jCurrentTimeMillis = l10.longValue();
                                    } else {
                                        jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
                                    }
                                    if (jCurrentTimeMillis + ((long) (Integer.valueOf(iT).doubleValue() * 1000)) < System.currentTimeMillis() + g0.f586a) {
                                        z10 = true;
                                    } else {
                                        z10 = false;
                                    }
                                }
                                z11 = !z10;
                            } else {
                                z11 = true;
                            }
                            if (z11) {
                                cc.n nVar15 = g0.f588c;
                                i0VarU2.z(false);
                            } else {
                                cc.n nVar16 = g0.f588c;
                                ng.e eVar3 = uVar7.f29190b;
                                hVar = uVar7.f29192d;
                                if (hVar == null) {
                                    hVar = new ng.h(uVar7.m(false));
                                }
                                PlayerActivity.D(playerActivity3, eVar3, hVar, uVar7.f29193e, i0VarU2.f() + uVar7.f29194f, 16);
                            }
                        }
                    } else {
                        uVar.a().u().z(true);
                    }
                    cc.r rVar36 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 36:
                    cc.n nVar17 = vh.p.f35950a;
                    if (vh.p.e()) {
                        studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                        if (studio.scillarium.ottnavigator.b.a.a().l()) {
                            new r2(this.f29141a, null, null, null, 102);
                        } else {
                            boolean z19 = m1.f35931a;
                            m1.B(uVar.a(), studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium), null);
                            cc.r rVar37 = cc.r.f5602a;
                        }
                    }
                    cc.r rVar38 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 37:
                    cc.r rVar39 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 38:
                    playerActivity.v().getSeek_bar_brightness().setAlpha(1.0f);
                    playerActivity.v().getSeek_bar_brightness().setVisibility(0);
                    playerActivity.v().getSeek_bar_brightness().requestFocus();
                    playerActivity.w(z16);
                    return true;
                case 39:
                    new r2(this.f29141a, null, null, null, 118);
                    playerActivity.w(z16);
                    return true;
                case 40:
                    new g2(playerActivity, null);
                    playerActivity.w(z16);
                    return true;
                case 41:
                    boolean z20 = uVar.f29205r;
                    uVar.f29205r = !z20;
                    if (!z20) {
                        boolean z21 = m1.f35931a;
                        PlayerActivity playerActivity4 = this.f29141a;
                        studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                        m1.B(playerActivity4, studio.scillarium.ottnavigator.b.a.a().getString(R.string.screen_is_locked), null);
                    }
                    PlayerLayerOverlayView playerLayerOverlayView = playerActivity.f33406t;
                    (playerLayerOverlayView != null ? playerLayerOverlayView : null).getMarkerLocked$tv_release().setVisibility(uVar.f29205r ? 0 : 8);
                    cc.r rVar40 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 42:
                    if (playerActivity.f33630g.isEmpty()) {
                        ng.c cVar3 = uVar.f29190b.f29048f;
                        e2.f761a.getClass();
                        ah.i0 i0Var = e2.f765e;
                        cc.n nVar18 = ng.b.f29012a;
                        List listL = ah.i0.l(i0Var, (ng.c) ng.b.f29014c.getValue(), false, 62);
                        ArrayList arrayList = new ArrayList(dc.m.O(listL));
                        Iterator it = listL.iterator();
                        while (it.hasNext()) {
                            arrayList.add(((ng.e) it.next()).f29048f);
                        }
                        int size = arrayList.size();
                        while (i11 < size) {
                            Object obj2 = arrayList.get(i11);
                            i11++;
                            if (!kotlin.jvm.internal.l.a((ng.c) obj2, cVar3)) {
                                obj = obj2;
                                break;
                            }
                        }
                        ng.c cVar4 = (ng.c) obj;
                        u uVar8 = this.f29142b;
                        if (cVar4 == null) {
                            if (cVar3 == null) {
                                cc.n nVar19 = ng.b.f29012a;
                                cVar3 = (ng.c) ng.b.f29012a.getValue();
                            }
                            cVar = cVar3;
                        } else {
                            cVar = cVar4;
                        }
                        new o0(uVar8, 1, cVar, null, 20).a(playerActivity);
                    }
                    cc.r rVar41 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 43:
                    if (((int) g3.P0.t(true)) >= 0) {
                        e2.f761a.getClass();
                        v1 v1Var2 = e2.f769i;
                        ng.e eVar4 = uVar.f29190b;
                        v1Var2.getClass();
                        if (v1.h(eVar4)) {
                            ng.e eVar5 = uVar.f29190b;
                            v1Var2.getClass();
                            v1.i(eVar5, false);
                            boolean z22 = m1.f35931a;
                            PlayerActivity playerActivity5 = this.f29141a;
                            String strDisplayName = uVar.f29190b.displayName();
                            studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                            m1.B(playerActivity5, strDisplayName + ": " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_off_details), null);
                        } else {
                            ng.e eVar6 = uVar.f29190b;
                            v1Var2.getClass();
                            v1.i(eVar6, true);
                            boolean z23 = m1.f35931a;
                            PlayerActivity playerActivity6 = this.f29141a;
                            String strDisplayName2 = uVar.f29190b.displayName();
                            studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                            m1.B(playerActivity6, strDisplayName2 + ": " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_on_details), null);
                        }
                    }
                    cc.r rVar42 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 44:
                    PlayerActivity playerActivity7 = uVar.f29189a;
                    FrameLayout frameLayout = playerActivity7.f33409x;
                    if (frameLayout == null) {
                        frameLayout = null;
                    }
                    lh.q.d(playerActivity7, frameLayout, null);
                    cc.r rVar43 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 45:
                    new q1(uVar).B(uVar);
                    cc.r rVar44 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 46:
                    uVar.f29189a.finish();
                    cc.r rVar45 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 47:
                    og.a0.a aVar2 = (og.a0.a) dc.s.c0(og.a0.f29884c);
                    if (aVar2 != null) {
                        new sh.a(aVar2, null, null, 12).m(playerActivity);
                        cc.r rVar46 = cc.r.f5602a;
                    }
                    playerActivity.w(z16);
                    return true;
                case 48:
                    fg.c cVarM2 = uVar.m(true);
                    if (cVarM2 != null) {
                        new sh.n(cVarM2, cVarM2, kg.a.f26503k).m(playerActivity);
                        cc.r rVar47 = cc.r.f5602a;
                    }
                    playerActivity.w(z16);
                    return true;
                case 49:
                    new q1(uVar).q();
                    cc.r rVar48 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 50:
                    if (Build.VERSION.SDK_INT >= 23) {
                        List listB = e.b(playerActivity);
                        if (listB.size() < 2) {
                            boolean z24 = m1.f35931a;
                            PlayerActivity playerActivity8 = this.f29141a;
                            studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                            m1.B(playerActivity8, studio.scillarium.ottnavigator.b.a.a().getString(R.string.not_supported_by_device), null);
                        } else {
                            studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                            sh.h hVar2 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_fixed_screen_res), (pc.a) r10, 6);
                            Iterator it2 = dc.s.p0(dc.s.r0(listB, new b())).iterator();
                            while (it2.hasNext()) {
                                Display.Mode modeE = androidx.appcompat.view.menu.r.e(it2.next());
                                sh.h.d(hVar2, modeE.getPhysicalWidth() + "×" + modeE.getPhysicalHeight() + ", " + modeE.getRefreshRate() + " fps", null, null, false, false, null, null, null, null, null, null, false, null, null, false, new m4(i14, this, modeE), 65534);
                            }
                            hVar2.g(playerActivity);
                        }
                    }
                    cc.r rVar49 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 51:
                    c1.d(this.f29141a, uVar.f29190b, null, null, null);
                    cc.r rVar50 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 52:
                    new sh.w(new th.h(playerActivity), null, new k(this, i10), 2).m(playerActivity);
                    cc.r rVar51 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 53:
                    new sh.w(new th.p(playerActivity, new ag.e0(17)), new com.unity3d.services.core.configuration.a(this, i15), null, 4).m(playerActivity);
                    cc.r rVar52 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 54:
                    studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                    sh.h hVar3 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_video_effect), (pc.a) r10, i15);
                    g3.f26686i.getClass();
                    for (Map.Entry entry : ((Map) g3.f26750t.getValue()).entrySet()) {
                        sh.h.d(hVar3, (CharSequence) ((pc.a) entry.getValue()).invoke(), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new q0(i15, this, (String) entry.getKey()), 65534);
                    }
                    hVar3.g(playerActivity);
                    cc.r rVar53 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 55:
                    f2.b(14, this.f29141a, null);
                    cc.r rVar54 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 56:
                    int iIntValue = num != null ? num.intValue() : 17;
                    sh.i0 i0Var2 = new sh.i0(iIntValue, uVar);
                    Dialog dialog = new Dialog(uVar.f29189a);
                    Window window = dialog.getWindow();
                    if (window != null) {
                        window.clearFlags(2);
                    }
                    Window window2 = dialog.getWindow();
                    if (window2 != null) {
                        window2.setBackgroundDrawable(new ColorDrawable(0));
                    }
                    dialog.setCancelable(true);
                    dialog.requestWindowFeature(1);
                    dialog.setContentView(R.layout.one_hand_control_widget);
                    Window window3 = dialog.getWindow();
                    if (window3 != null) {
                        window3.setLayout(-1, -1);
                    }
                    View viewFindViewById = dialog.findViewById(R.id.click_catcher);
                    if (viewFindViewById != null) {
                        viewFindViewById.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.e(dialog, i13));
                    }
                    View viewFindViewById2 = dialog.findViewById(R.id.div_control_block);
                    if (viewFindViewById2 != null) {
                        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) viewFindViewById2.getLayoutParams();
                        layoutParams.gravity = iIntValue;
                        viewFindViewById2.setLayoutParams(layoutParams);
                        viewFindViewById2.setOnClickListener(new sh.f0());
                    }
                    View viewFindViewById3 = dialog.findViewById(R.id.btn_prev);
                    if (viewFindViewById3 != null) {
                        viewFindViewById3.setOnClickListener(new oh.r2(i0Var2, i15));
                    }
                    View viewFindViewById4 = dialog.findViewById(R.id.btn_menu);
                    if (viewFindViewById4 != null) {
                        viewFindViewById4.setOnClickListener(new sh.g0(i10, dialog, i0Var2));
                    }
                    View viewFindViewById5 = dialog.findViewById(R.id.btn_next);
                    if (viewFindViewById5 != null) {
                        viewFindViewById5.setOnClickListener(new ya(i0Var2, i14));
                    }
                    View viewFindViewById6 = dialog.findViewById(R.id.btn_seek_left);
                    if (viewFindViewById6 != null) {
                        viewFindViewById6.setOnClickListener(new za(i0Var2, i15));
                    }
                    View viewFindViewById7 = dialog.findViewById(R.id.btn_timetable);
                    if (viewFindViewById7 != null) {
                        viewFindViewById7.setOnClickListener(new sh.h0(i10, dialog, i0Var2));
                    }
                    View viewFindViewById8 = dialog.findViewById(R.id.btn_seek_right);
                    if (viewFindViewById8 != null) {
                        viewFindViewById8.setOnClickListener(new sh.e(i0Var2, i12));
                    }
                    try {
                        dialog.show();
                        vh.e.b(new gh.k(dialog, 11));
                        break;
                    } catch (WindowManager.BadTokenException e10) {
                        g0.b(e10, null);
                    }
                    cc.r rVar55 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 57:
                    cc.n nVar20 = g0.f588c;
                    Integer num3 = -1;
                    long jLongValue2 = num3.longValue();
                    a aVar3 = new a();
                    if (jLongValue2 <= 0) {
                        ((Handler) g0.f588c.getValue()).post(aVar3);
                    } else {
                        ((Handler) g0.f588c.getValue()).postDelayed(aVar3, jLongValue2);
                    }
                    cc.r rVar56 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 58:
                    if (uVar.e()) {
                        i0 i0Var3 = playerActivity.f33405s;
                        if (i0Var3 == null) {
                            i0Var3 = null;
                        }
                        i0Var3.getClass();
                        if (i0Var3 instanceof rg.g) {
                            boolean z25 = m1.f35931a;
                            PlayerActivity playerActivity9 = this.f29141a;
                            studio.scillarium.ottnavigator.b bVar16 = studio.scillarium.ottnavigator.b.f33462g;
                            m1.B(playerActivity9, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred), null);
                        } else {
                            new q1(uVar).x();
                        }
                    } else {
                        boolean z26 = m1.f35931a;
                        PlayerActivity playerActivity10 = this.f29141a;
                        studio.scillarium.ottnavigator.b bVar17 = studio.scillarium.ottnavigator.b.f33462g;
                        m1.B(playerActivity10, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred), null);
                    }
                    cc.r rVar57 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 59:
                    cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar2 = studio.scillarium.ottnavigator.c.o0;
                    cc.n nVar21 = g0.f588c;
                    studio.scillarium.ottnavigator.c.o0 = new cc.j(Long.valueOf(g0.f586a + System.currentTimeMillis()), new fh.z(i14));
                    uVar.f29189a.finish();
                    cc.r rVar58 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 60:
                    cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar3 = studio.scillarium.ottnavigator.c.o0;
                    cc.n nVar22 = g0.f588c;
                    studio.scillarium.ottnavigator.c.o0 = new cc.j(Long.valueOf(g0.f586a + System.currentTimeMillis()), new fh.a0(i15));
                    uVar.f29189a.finish();
                    cc.r rVar59 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 61:
                    cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar4 = studio.scillarium.ottnavigator.c.o0;
                    cc.n nVar23 = g0.f588c;
                    studio.scillarium.ottnavigator.c.o0 = new cc.j(Long.valueOf(g0.f586a + System.currentTimeMillis()), new ah.g0(i13));
                    uVar.f29189a.finish();
                    cc.r rVar60 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 62:
                    if (uVar.f29190b.f29052k) {
                        Semaphore semaphore10 = h0.f35876a;
                        h0.m(uVar, playerActivity);
                    }
                    cc.r rVar61 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 63:
                    if (uVar.f29190b.f29052k) {
                        Semaphore semaphore11 = h0.f35876a;
                        h0.n(uVar, playerActivity);
                    }
                    cc.r rVar62 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
                case 64:
                    e2.f(e2.f761a, new kg.n(uVar.f29189a, i10));
                    cc.r rVar63 = cc.r.f5602a;
                    playerActivity.w(z16);
                    return true;
            }
        }
        return false;
    }
}
