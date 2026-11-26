package studio.scillarium.ottnavigator;

import ag.g0;
import ag.w;
import ah.a1;
import ah.d1;
import ah.e2;
import ah.l5;
import ah.p0;
import ah.p2;
import ah.q1;
import ah.r0;
import ah.r2;
import ah.r4;
import ah.s4;
import ah.x1;
import ah.z0;
import ah.z3;
import android.annotation.SuppressLint;
import android.app.PendingIntent;
import android.app.PictureInPictureParams;
import android.app.RemoteAction;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.drawable.Icon;
import android.media.AudioManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Rational;
import android.view.GestureDetector;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.app.q;
import cc.n;
import cc.o;
import cc.r;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.cz;
import com.ramotion.fluidslider.FluidSlider;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import com.unity3d.services.core.device.MimeTypes;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.Semaphore;
import jg.k0;
import jg.l0;
import kg.f3;
import kg.g3;
import kg.k1;
import kg.v0;
import lh.v;
import nh.d0;
import nh.e0;
import nh.f0;
import nh.l;
import nh.m;
import nh.u;
import nh.z;
import og.a0;
import og.b0;
import og.i0;
import og.j;
import org.iq80.snappy.SnappyFramed;
import pg.p;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView;
import studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView.b;
import studio.scillarium.ottnavigator.ui.views.HudInfoView;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar;
import vh.f1;
import vh.h0;
import vh.j1;
import vh.m1;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class PlayerActivity extends BaseTopLevelActivity {
    public static final /* synthetic */ int O = 0;
    public volatile boolean C;
    public boolean D;
    public boolean E;
    public boolean F;
    public volatile ng.f G;
    public l H;
    public f0 I;
    public int J;
    public long K;
    public m L;
    public long M;
    public long N;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f33399m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f33400n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public u f33401o;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public e0 f33404r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public volatile i0 f33405s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public PlayerLayerOverlayView f33406t;
    public ChannelInfoQuickSwitchView u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public PlayerHud f33407v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public View f33408w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public FrameLayout f33409x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public long f33410y;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f33402p = true;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final n f33403q = new n(new l5(this, 3));

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final n f33411z = new n(new a1(this, 3));
    public final n A = new n(new r2(this, 2));
    public final a B = new a();

    public static final class a extends BroadcastReceiver {
        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            String action = intent != null ? intent.getAction() : null;
            if (action != null) {
                int iHashCode = action.hashCode();
                PlayerActivity playerActivity = PlayerActivity.this;
                if (iHashCode == -1774574471) {
                    if (action.equals("ottnav.PIP_NEXT_CHANNEL")) {
                        playerActivity.E(true);
                    }
                } else if (iHashCode == 1011874745 && action.equals("ottnav.PIP_PREV_CHANNEL")) {
                    playerActivity.E(false);
                }
            }
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ng.e f33413a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ PlayerActivity f33414b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ int f33415c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ ng.h f33416d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ Bread f33417e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ int f33418f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final /* synthetic */ boolean f33419g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final /* synthetic */ long f33420h;

        public b(ng.e eVar, PlayerActivity playerActivity, int i10, ng.h hVar, Bread bread, int i11, boolean z10, long j) {
            this.f33413a = eVar;
            this.f33414b = playerActivity;
            this.f33415c = i10;
            this.f33416d = hVar;
            this.f33417e = bread;
            this.f33418f = i11;
            this.f33419g = z10;
            this.f33420h = j;
        }

        /* JADX WARN: Code duplicated, block: B:16:0x0044  */
        /* JADX WARN: Code duplicated, block: B:66:0x00cb  */
        @Override // java.lang.Runnable
        public final void run() {
            long j;
            i0 i0VarA;
            try {
                n nVar = g0.f588c;
                r0.b bVar = r0.f995a;
                ng.e eVarA = r0.a(this.f33413a);
                if (z.a(this.f33414b, this.f33415c, this.f33416d, eVarA, this.f33417e, this.f33418f, this.f33419g)) {
                    return;
                }
                PlayerActivity.p(this.f33414b, this.f33415c, eVarA, this.f33416d);
                if (this.f33420h == 0) {
                    j = 0;
                } else {
                    i0 i0Var = this.f33414b.f33405s;
                    if (i0Var == null) {
                        i0Var = null;
                    }
                    if (i0Var.j()) {
                        j = 0;
                    } else {
                        j = this.f33420h;
                    }
                }
                u uVar = this.f33414b.f33401o;
                u uVar2 = uVar != null ? uVar : null;
                int i10 = this.f33415c;
                ng.h hVar = this.f33416d;
                Bread bread = this.f33417e;
                long j10 = 0;
                int i11 = this.f33418f;
                if (j <= 0) {
                    j10 = this.f33420h;
                }
                boolean zK = uVar2.k(i10, eVarA, hVar, bread, i11, j10);
                PlayerHud playerHud = this.f33414b.f33407v;
                if (playerHud == null) {
                    playerHud = null;
                }
                u uVar3 = playerHud.f33769t;
                if (uVar3 == null) {
                    uVar3 = null;
                }
                ng.h hVar2 = uVar3.f29192d;
                if (hVar2 != null) {
                    FluidSlider fluidSlider = playerHud.f33757g;
                    if (fluidSlider == null) {
                        fluidSlider = null;
                    }
                    fluidSlider.setEndText(j1.h(hVar2.p()));
                    FluidSlider fluidSlider2 = playerHud.f33757g;
                    if (fluidSlider2 == null) {
                        fluidSlider2 = null;
                    }
                    u uVar4 = playerHud.f33769t;
                    if (uVar4 == null) {
                        uVar4 = null;
                    }
                    fluidSlider2.setPosition(uVar4.f29194f / hVar2.p());
                }
                if (zK) {
                    u uVar5 = this.f33414b.f33401o;
                    if (uVar5 == null) {
                        uVar5 = null;
                    }
                    j.d(uVar5, true);
                }
                if (this.f33419g) {
                    i0VarA = this.f33414b.f33405s;
                    if (i0VarA == null) {
                        i0VarA = null;
                    }
                    u uVar6 = this.f33414b.f33401o;
                    if (uVar6 == null) {
                        uVar6 = null;
                    }
                    n nVar2 = p.f31064a;
                    p.f31068e = null;
                    if (i0VarA == null || !i0VarA.K(uVar6)) {
                        i0VarA = null;
                    }
                } else {
                    i0VarA = null;
                }
                if (i0VarA == null) {
                    PlayerActivity playerActivity = this.f33414b;
                    u uVar7 = playerActivity.f33401o;
                    if (uVar7 == null) {
                        uVar7 = null;
                    }
                    i0 i0Var2 = playerActivity.f33405s;
                    if (i0Var2 == null) {
                        i0Var2 = null;
                    }
                    i0VarA = i0.a.a(uVar7, i0Var2);
                }
                i0 i0Var3 = i0VarA;
                this.f33414b.f33405s = i0Var3;
                c cVar = new c(i0Var3, this.f33414b, this.f33415c, zK, eVarA, this.f33416d, this.f33420h, j);
                i0Var3.f30010p = false;
                e2.f(e2.f761a, new z3(4, i0Var3, cVar));
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class c implements pc.a<r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ i0 f33421a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ PlayerActivity f33422b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ int f33423c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ boolean f33424d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ ng.e f33425e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ ng.h f33426f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final /* synthetic */ long f33427g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final /* synthetic */ long f33428h;

        public c(i0 i0Var, PlayerActivity playerActivity, int i10, boolean z10, ng.e eVar, ng.h hVar, long j, long j10) {
            this.f33421a = i0Var;
            this.f33422b = playerActivity;
            this.f33423c = i10;
            this.f33424d = z10;
            this.f33425e = eVar;
            this.f33426f = hVar;
            this.f33427g = j;
            this.f33428h = j10;
        }

        /* JADX WARN: Code duplicated, block: B:31:0x006a  */
        /* JADX WARN: Code duplicated, block: B:43:0x0087  */
        /* JADX WARN: Code duplicated, block: B:45:0x008d  */
        /* JADX WARN: Code duplicated, block: B:47:0x009f  */
        /* JADX WARN: Code duplicated, block: B:48:0x00ab  */
        @Override // pc.a
        public final Object invoke() {
            ng.c cVarG;
            long j;
            long jLongValue;
            k0 k0Var;
            ng.c cVarG2;
            e2 e2Var = e2.f761a;
            e2Var.getClass();
            p2 p2Var = e2.f764d;
            PlayerActivity playerActivity = this.f33422b;
            u uVar = playerActivity.f33401o;
            if (uVar == null) {
                uVar = null;
            }
            ng.e eVar = uVar.f29190b;
            p2Var.getClass();
            g3.a aVar = g3.f26686i;
            String strY = eVar.q().f905n;
            if (strY == null) {
                strY = g3.f26679g3.y(true);
            }
            aVar.getClass();
            int iL = g3.a.l(strY);
            i0 i0Var = this.f33421a;
            i0Var.f30008n = iL;
            i0Var.a();
            int i10 = this.f33423c;
            ng.e eVar2 = this.f33425e;
            boolean z10 = this.f33424d;
            if (i10 == 1) {
                ng.h hVar = this.f33426f;
                if (z10) {
                    b0.d();
                    CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                    u uVar2 = playerActivity.f33401o;
                    if (uVar2 == null) {
                        uVar2 = null;
                    }
                    Bread bread = uVar2.f29193e;
                    if (bread == null || (cVarG2 = bread.G()) == null) {
                        cVarG2 = eVar2.f29048f;
                    }
                    d1.d(eVar2, cVarG2, hVar);
                }
                n nVar = g0.f588c;
                if (z10) {
                    j = this.f33427g;
                    if (hVar == null && j == 0) {
                        u uVar3 = playerActivity.f33401o;
                        if (uVar3 == null) {
                            uVar3 = null;
                        }
                        if ((uVar3.f29195g & 1) != 1) {
                            e2.f(e2Var, new e(hVar, i0Var));
                        } else if (this.f33428h > 0) {
                            Integer num = -1;
                            jLongValue = num.longValue();
                            k0Var = new k0(i0Var, j);
                            if (jLongValue <= 0) {
                                ((Handler) g0.f588c.getValue()).post(k0Var);
                            } else {
                                ((Handler) g0.f588c.getValue()).postDelayed(k0Var, jLongValue);
                            }
                        }
                    } else if (this.f33428h > 0) {
                        Integer num2 = -1;
                        jLongValue = num2.longValue();
                        k0Var = new k0(i0Var, j);
                        if (jLongValue <= 0) {
                            ((Handler) g0.f588c.getValue()).post(k0Var);
                        } else {
                            ((Handler) g0.f588c.getValue()).postDelayed(k0Var, jLongValue);
                        }
                    }
                } else {
                    u uVar4 = playerActivity.f33401o;
                    if (uVar4 == null) {
                        uVar4 = null;
                    }
                    if (uVar4.j == 1) {
                        j = this.f33427g;
                        if (hVar == null) {
                            if (this.f33428h > 0) {
                                Integer num3 = -1;
                                jLongValue = num3.longValue();
                                k0Var = new k0(i0Var, j);
                                if (jLongValue <= 0) {
                                    ((Handler) g0.f588c.getValue()).post(k0Var);
                                } else {
                                    ((Handler) g0.f588c.getValue()).postDelayed(k0Var, jLongValue);
                                }
                            }
                        } else if (this.f33428h > 0) {
                            Integer num4 = -1;
                            jLongValue = num4.longValue();
                            k0Var = new k0(i0Var, j);
                            if (jLongValue <= 0) {
                                ((Handler) g0.f588c.getValue()).post(k0Var);
                            } else {
                                ((Handler) g0.f588c.getValue()).postDelayed(k0Var, jLongValue);
                            }
                        }
                    }
                }
            } else if (z10) {
                b0.g();
                CopyOnWriteArrayList<d1.a> copyOnWriteArrayList2 = d1.f732a;
                u uVar5 = playerActivity.f33401o;
                if (uVar5 == null) {
                    uVar5 = null;
                }
                Bread bread2 = uVar5.f29193e;
                if (bread2 == null || (cVarG = bread2.G()) == null) {
                    cVarG = eVar2.f29048f;
                }
                d1.e(4, cVarG, eVar2);
            }
            Semaphore semaphore = h0.f35876a;
            u uVar6 = playerActivity.f33401o;
            if (uVar6 == null) {
                uVar6 = null;
            }
            ah.a.f(13516262080512L, k.f36809a);
            e2.f(e2Var, new vh.e0(uVar6, -1L));
            n nVar2 = g0.f588c;
            Integer num5 = 200;
            long jLongValue2 = num5.longValue();
            PlayerHud playerHud = playerActivity.f33407v;
            if (playerHud == null) {
                playerHud = null;
            }
            l0 l0Var = new l0(playerHud != null ? new WeakReference(playerHud) : null, playerActivity, z10);
            if (jLongValue2 <= 0) {
                ((Handler) g0.f588c.getValue()).post(l0Var);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(l0Var, jLongValue2);
            }
            return r.f5602a;
        }
    }

    public static /* synthetic */ void B(PlayerActivity playerActivity, int i10, ng.h hVar, ng.e eVar, Bread bread, int i11, long j, boolean z10, int i12) {
        if ((i12 & 16) != 0) {
            i11 = 0;
        }
        if ((i12 & 32) != 0) {
            j = 0;
        }
        if ((i12 & 64) != 0) {
            z10 = false;
        }
        playerActivity.A(i10, hVar, eVar, bread, i11, j, z10);
    }

    public static /* synthetic */ void D(PlayerActivity playerActivity, ng.e eVar, ng.h hVar, Bread bread, long j, int i10) {
        if ((i10 & 4) != 0) {
            bread = null;
        }
        Bread bread2 = bread;
        if ((i10 & 8) != 0) {
            j = 0;
        }
        playerActivity.C(eVar, hVar, bread2, j, (i10 & 16) == 0);
    }

    /* JADX WARN: Code duplicated, block: B:82:0x0104  */
    public static final void p(PlayerActivity playerActivity, int i10, ng.e eVar, ng.h hVar) {
        String str;
        PlayerLayerOverlayView playerLayerOverlayView = playerActivity.f33406t;
        if (playerLayerOverlayView == null) {
            playerLayerOverlayView = null;
        }
        playerLayerOverlayView.a(null);
        if (g3.O.l(true)) {
            n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            jg.i0 i0Var = new jg.i0(playerActivity);
            if (kotlin.jvm.internal.l.a(Looper.getMainLooper(), Looper.myLooper())) {
                i0Var.run();
            } else if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(i0Var);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(i0Var, jLongValue);
            }
        }
        u uVar = playerActivity.f33401o;
        if ((uVar != null ? uVar : null).f29196h != 0) {
            n nVar2 = g0.f588c;
            if (uVar == null) {
                uVar = null;
            }
            long j = uVar.f29196h;
            Integer num2 = 1;
            if (j + ((long) (num2.doubleValue() * 1000)) < System.currentTimeMillis() + g0.f586a) {
                u uVar2 = playerActivity.f33401o;
                if (uVar2 == null) {
                    uVar2 = null;
                }
                if (uVar2.e()) {
                    CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                    u uVar3 = playerActivity.f33401o;
                    ng.e eVar2 = (uVar3 != null ? uVar3 : null).f29190b;
                    ng.h hVar2 = (uVar3 != null ? uVar3 : null).f29192d;
                    if (uVar3 == null) {
                        uVar3 = null;
                    }
                    long j10 = uVar3.f29194f;
                    i0 i0Var2 = playerActivity.f33405s;
                    if (i0Var2 == null) {
                        i0Var2 = null;
                    }
                    d1.c(eVar2, hVar2, Long.valueOf(i0Var2.f() + j10));
                } else {
                    CopyOnWriteArrayList<d1.a> copyOnWriteArrayList2 = d1.f732a;
                    u uVar4 = playerActivity.f33401o;
                    if (uVar4 == null) {
                        uVar4 = null;
                    }
                    d1.f(uVar4.f29190b);
                }
            }
        }
        ChannelInfoQuickSwitchView channelInfoQuickSwitchView = playerActivity.u;
        if (channelInfoQuickSwitchView == null) {
            channelInfoQuickSwitchView = null;
        }
        if (channelInfoQuickSwitchView.d()) {
            ChannelInfoQuickSwitchView channelInfoQuickSwitchView2 = playerActivity.u;
            if (channelInfoQuickSwitchView2 == null) {
                channelInfoQuickSwitchView2 = null;
            }
            channelInfoQuickSwitchView2.a(true);
            ChannelInfoQuickSwitchView channelInfoQuickSwitchView3 = playerActivity.u;
            if (channelInfoQuickSwitchView3 == null) {
                channelInfoQuickSwitchView3 = null;
            }
            channelInfoQuickSwitchView3.f33675b = -1;
        }
        playerActivity.H(null);
        String str2 = eVar.f29043a;
        Object objValueOf = hVar != null ? Long.valueOf(hVar.f29066c) : "";
        og.m mVarA = a0.a(eVar);
        if (mVarA == null) {
            str = aw.f3do;
        } else {
            a0.a aVar = mVarA.f30064a;
            a0.a aVar2 = aVar != null ? aVar : null;
            if (aVar2 == null || (str = aVar2.f29888c) == null) {
                str = aw.f3do;
            }
        }
        b0.m("stream", i10 + ": " + str2 + "/" + objValueOf + "/" + str);
    }

    public static final void q(PlayerActivity playerActivity, boolean z10) {
        boolean zL;
        f0 f0Var = playerActivity.I;
        if (f0Var == null) {
            f0Var = null;
        }
        f0Var.a(false);
        PlayerHud playerHud = playerActivity.f33407v;
        if (playerHud == null) {
            playerHud = null;
        }
        playerHud.e();
        PlayerLayerOverlayView playerLayerOverlayView = playerActivity.f33406t;
        if (playerLayerOverlayView == null) {
            playerLayerOverlayView = null;
        }
        playerLayerOverlayView.getClass();
        if (z10) {
            Boolean bool = p0.f956a;
            if (bool != null) {
                zL = bool.booleanValue();
            } else {
                zL = g3.f26666e0.l(true);
                p0.f956a = Boolean.valueOf(zL);
            }
            if (!zL) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.b().f21852a) {
                    n nVar = g0.f588c;
                    e2.f761a.getClass();
                    if (ag.h0.t(45) + e2.f769i.f1055d < System.currentTimeMillis() + g0.f586a) {
                        u uVar = playerLayerOverlayView.j;
                        if (uVar == null) {
                            uVar = null;
                        }
                        if (uVar.f29197i != null && q.b(10, ((long) f3.f26604c.d()) * 1000) < System.currentTimeMillis() + g0.f586a && m1.p(null)) {
                            w wVar = vf.a.f35505a;
                            u uVar2 = playerLayerOverlayView.j;
                            if (uVar2 == null) {
                                uVar2 = null;
                            }
                            PlayerActivity playerActivity2 = uVar2.f29189a;
                            vf.b bVar2 = vf.a.f35507c;
                            if (bVar2 != null) {
                                n nVar2 = bVar2.f35510b;
                                String str = bVar2.f35509a;
                                String[] strArr = xa.b.f36800a;
                                ah.a.f(42949672960L, strArr);
                                if (System.currentTimeMillis() > (((long) ((SharedPreferences) nVar2.getValue()).getInt(str, 0)) * 60000) + (kotlin.jvm.internal.l.a(str, str) ? Double.valueOf(2.34E7d) : 1200000L).longValue()) {
                                    vf.a.f35508d.getClass();
                                    ah.a.f(60129542144L, strArr);
                                    ((SharedPreferences) nVar2.getValue()).edit().putInt(str, (int) (System.currentTimeMillis() / 60000)).apply();
                                    vf.a.f35505a.r(playerActivity2);
                                    r rVar = r.f5602a;
                                }
                            }
                        }
                    }
                }
            }
        }
        if (z10) {
            Semaphore semaphore = h0.f35876a;
            u uVar3 = playerActivity.f33401o;
            u uVar4 = uVar3 != null ? uVar3 : null;
            ah.a.f(13791139987456L, k.f36809a);
            a0 a0Var = a0.f29882a;
            if (a0.f()) {
                uVar4.f29207t = dc.u.f21755a;
                fg.c cVarM = uVar4.m(false);
                if (cVarM == null) {
                    return;
                }
                n nVar3 = g0.f588c;
                Integer num = 20;
                g0.c((long) (num.doubleValue() * 1000), new z0(13, uVar4, cVarM));
            }
        }
    }

    @SuppressLint({"RtlHardcoded"})
    public static int t(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode == 98) {
            return !str.equals("b") ? 17 : 81;
        }
        if (iHashCode == 108) {
            return !str.equals("l") ? 17 : 19;
        }
        if (iHashCode == 114) {
            return !str.equals(AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ) ? 17 : 21;
        }
        if (iHashCode == 116) {
            return !str.equals("t") ? 17 : 49;
        }
        if (iHashCode == 3146) {
            return !str.equals("bl") ? 17 : 83;
        }
        if (iHashCode == 3152) {
            return !str.equals("br") ? 17 : 85;
        }
        if (iHashCode != 3704) {
            return (iHashCode == 3710 && str.equals(cz.f14672a)) ? 53 : 17;
        }
        return !str.equals("tl") ? 17 : 51;
    }

    public final void A(int i10, ng.h hVar, ng.e eVar, Bread bread, int i11, long j, boolean z10) {
        n nVar = g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        b bVar = new b(eVar, this, i10, hVar, bread, i11, z10, j);
        if (kotlin.jvm.internal.l.a(Looper.getMainLooper(), Looper.myLooper())) {
            bVar.run();
        } else if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(bVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(bVar, jLongValue);
        }
    }

    public final void C(ng.e eVar, ng.h hVar, Bread bread, long j, boolean z10) {
        Bread bread2;
        if (hVar == null) {
            return;
        }
        int i10 = z10 ? 3 : 0;
        if (bread == null) {
            ng.c cVar = eVar.f29048f;
            String str = (cVar == null && cVar == null) ? null : cVar.f29019c;
            bread2 = new Bread(str, eVar.f29043a);
        } else {
            bread2 = bread;
        }
        B(this, 1, hVar, eVar, bread2, i10, j, false, 64);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void E(boolean z10) {
        ng.e eVar;
        ng.e eVar2;
        ng.e eVar3;
        fg.c cVar;
        String str;
        ChannelInfoQuickSwitchView channelInfoQuickSwitchView = this.u;
        if (channelInfoQuickSwitchView == null) {
            channelInfoQuickSwitchView = null;
        }
        channelInfoQuickSwitchView.a(false);
        ChannelInfoQuickSwitchView channelInfoQuickSwitchView2 = this.u;
        if (channelInfoQuickSwitchView2 == null) {
            channelInfoQuickSwitchView2 = null;
        }
        n nVar = channelInfoQuickSwitchView2.f33677d;
        n nVar2 = g0.f588c;
        channelInfoQuickSwitchView2.f33678e = System.currentTimeMillis() + g0.f586a;
        o<ng.e, Integer, List<ng.e>> oVarC = channelInfoQuickSwitchView2.c(z10);
        if (oVarC == null) {
            return;
        }
        ng.e eVar4 = (ng.e) oVarC.f5598a;
        int iIntValue = ((Number) oVarC.f5599b).intValue();
        List list = (List) oVarC.f5600c;
        channelInfoQuickSwitchView2.f33675b = iIntValue;
        if (list.size() <= 3) {
            eVar2 = null;
        } else {
            if (iIntValue > 1) {
                eVar = (ng.e) list.get(iIntValue - 2);
            } else {
                eVar = iIntValue == 1 ? (ng.e) list.get(list.size() - 1) : (ng.e) list.get(list.size() - 2);
            }
            eVar2 = eVar;
        }
        ng.e eVar5 = (ng.e) list.get(iIntValue > 0 ? iIntValue - 1 : list.size() - 1);
        ng.e eVar6 = (ng.e) list.get(iIntValue >= list.size() - 1 ? 0 : iIntValue + 1);
        if (list.size() <= 3) {
            eVar3 = null;
        } else {
            int size = list.size();
            int i10 = iIntValue + 2;
            if (i10 < 0 || i10 >= size) {
                eVar3 = iIntValue + 1 == list.size() ? (ng.e) list.get(1) : (ng.e) list.get(0);
            } else {
                eVar3 = (ng.e) list.get(i10);
            }
        }
        if (eVar2 == null) {
            ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33691f.f33679a.setVisibility(8);
        } else {
            ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33691f.f33679a.setVisibility(0);
            ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33691f.f33680b.c(eVar2);
            ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33691f.f33681c.setText(eVar2.displayName());
            TextView textView = ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33691f.f33682d;
            e2.f761a.getClass();
            textView.setText(ah.i0.u(e2.f765e, eVar2, false, 0L, 6).r());
        }
        ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33692g.f33679a.setVisibility(0);
        ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33692g.f33680b.c(eVar5);
        ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33692g.f33681c.setText(eVar5.displayName());
        TextView textView2 = ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33692g.f33682d;
        e2.f761a.getClass();
        ah.i0 i0Var = e2.f765e;
        textView2.setText(ah.i0.u(i0Var, eVar5, false, 0L, 6).r());
        ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33688c.setVisibility(0);
        ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33687b.c(eVar4);
        ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33689d.setText(eVar4.displayName());
        ng.h hVarU = ah.i0.u(i0Var, eVar4, false, 0L, 6);
        ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33690e.setText(hVarU.r());
        String strE = (g3.f26767w0.l(true) || (cVar = hVarU.f29073k) == null || (str = cVar.f22882p) == null) ? null : ag.h0.E(str);
        if (strE == null) {
            ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33686a.setImageDrawable(null);
            ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33686a.setVisibility(8);
        } else {
            ImageView imageView = ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33686a;
            y2.d dVarA = y2.a.a(imageView.getContext());
            h3.g.a aVar = new h3.g.a(imageView.getContext());
            aVar.f23766c = strE;
            aVar.d(imageView);
            aVar.b(true);
            aVar.f23769f = m3.b.a(dc.k.C(new k3.b[]{new lh.c()}));
            aVar.f23768e = new rh.d(channelInfoQuickSwitchView2);
            dVarA.a(aVar.a());
        }
        ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33693h.f33679a.setVisibility(0);
        ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33693h.f33680b.c(eVar6);
        ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33693h.f33681c.setText(eVar6.displayName());
        ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33693h.f33682d.setText(ah.i0.u(i0Var, eVar6, false, 0L, 6).r());
        if (eVar3 == null) {
            ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33694i.f33679a.setVisibility(8);
        } else {
            ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33694i.f33679a.setVisibility(0);
            ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33694i.f33680b.c(eVar3);
            ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33694i.f33681c.setText(eVar3.displayName());
            ((ChannelInfoQuickSwitchView.c) nVar.getValue()).f33694i.f33682d.setText(ah.i0.u(i0Var, eVar3, false, 0L, 6).r());
        }
        ChannelInfoQuickSwitchView.b bVar = channelInfoQuickSwitchView2.new b(eVar4);
        u uVar = channelInfoQuickSwitchView2.f33674a;
        ((lh.e) (uVar != null ? uVar : null).f29189a.f33403q.getValue()).postDelayed(bVar, g3.f26669e3.t(true));
        channelInfoQuickSwitchView2.f33676c = bVar;
        channelInfoQuickSwitchView2.setVisibility(0);
    }

    public final void F(long j) {
        u uVar = this.f33401o;
        if (uVar == null) {
            uVar = null;
        }
        i0.b bVar = uVar.f29211y;
        if (bVar == null) {
            return;
        }
        n nVar = g0.f588c;
        this.f33410y = System.currentTimeMillis() + g0.f586a;
        long jR = uc.j.r(j, 0L, bVar.f30023a);
        i0 i0Var = this.f33405s;
        if (i0Var == null) {
            i0Var = null;
        }
        i0Var.A(jR);
        PlayerLayerOverlayView playerLayerOverlayView = this.f33406t;
        (playerLayerOverlayView != null ? playerLayerOverlayView : null).getHudInfo().getClass();
        if (HudInfoView.h()) {
            return;
        }
        w(true);
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0060  */
    /* JADX WARN: Code duplicated, block: B:33:0x0076  */
    /* JADX WARN: Code duplicated, block: B:36:0x007b  */
    public final void G(final long j) {
        PlayerActivity playerActivity;
        i0 i0Var;
        n nVar = g0.f588c;
        this.f33410y = System.currentTimeMillis() + g0.f586a;
        u uVar = this.f33401o;
        final ng.h hVar = (uVar != null ? uVar : null).f29192d;
        if (hVar != null && j < 0) {
            e2.f(e2.f761a, new pc.a() { // from class: jg.g0
                @Override // pc.a
                public final Object invoke() {
                    ng.h hVar2;
                    int i10 = PlayerActivity.O;
                    e2.f761a.getClass();
                    ah.v0 v0Var = e2.f766f;
                    PlayerActivity playerActivity2 = this.f25679a;
                    nh.u uVar2 = playerActivity2.f33401o;
                    if (uVar2 == null) {
                        uVar2 = null;
                    }
                    ng.e eVar = uVar2.f29190b;
                    ng.h hVar3 = hVar;
                    long jU = hVar3.u();
                    long j10 = j;
                    v0Var.getClass();
                    fg.c cVarG = ah.v0.g(eVar, jU + j10, false);
                    if (cVarG == null) {
                        long jU2 = hVar3.u() + j10;
                        nh.u uVar3 = playerActivity2.f33401o;
                        if (uVar3 == null) {
                            uVar3 = null;
                        }
                        hVar2 = ah.v0.o(jU2, uVar3.f29190b);
                    } else {
                        hVar2 = new ng.h(cVarG);
                    }
                    nh.u uVar4 = playerActivity2.f33401o;
                    PlayerActivity.B(playerActivity2, 1, hVar2, (uVar4 != null ? uVar4 : null).f29190b, (uVar4 != null ? uVar4 : null).f29193e, 1, hVar2.p() - Math.abs(j10), false, 64);
                    return cc.r.f5602a;
                }
            });
            playerActivity = this;
        } else if (hVar == null) {
            playerActivity = this;
            if (hVar != null || j <= hVar.p()) {
                i0Var = playerActivity.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                i0Var.C(j);
            } else {
                e2.f(e2.f761a, new pc.a() { // from class: jg.h0
                    @Override // pc.a
                    public final Object invoke() {
                        ng.h hVar2;
                        int i10 = PlayerActivity.O;
                        e2.f761a.getClass();
                        ah.v0 v0Var = e2.f766f;
                        PlayerActivity playerActivity2 = this.f25686a;
                        nh.u uVar2 = playerActivity2.f33401o;
                        if (uVar2 == null) {
                            uVar2 = null;
                        }
                        ng.e eVar = uVar2.f29190b;
                        ng.h hVar3 = hVar;
                        long jV = hVar3.v() - ((long) 1000);
                        v0Var.getClass();
                        fg.c cVarG = ah.v0.g(eVar, jV, true);
                        if (cVarG == null) {
                            Semaphore semaphore = vh.h0.f35876a;
                            nh.u uVar3 = playerActivity2.f33401o;
                            if (uVar3 == null) {
                                uVar3 = null;
                            }
                            hVar2 = vh.h0.a(hVar3.v(), uVar3.f29190b);
                        } else {
                            hVar2 = new ng.h(cVarG);
                        }
                        nh.u uVar4 = playerActivity2.f33401o;
                        PlayerActivity.B(playerActivity2, 1, hVar2, (uVar4 != null ? uVar4 : null).f29190b, (uVar4 != null ? uVar4 : null).f29193e, 1, j - hVar3.p(), false, 64);
                        return cc.r.f5602a;
                    }
                });
            }
        } else {
            if (uVar == null) {
                uVar = null;
            }
            if (!uVar.e() || hVar.u() + j <= System.currentTimeMillis() + g0.f586a) {
                playerActivity = this;
                if (hVar != null) {
                    i0Var = playerActivity.f33405s;
                    if (i0Var == null) {
                        i0Var = null;
                    }
                    i0Var.C(j);
                } else {
                    i0Var = playerActivity.f33405s;
                    if (i0Var == null) {
                        i0Var = null;
                    }
                    i0Var.C(j);
                }
            } else {
                u uVar2 = this.f33401o;
                ng.e eVar = (uVar2 != null ? uVar2 : null).f29190b;
                if (uVar2 == null) {
                    uVar2 = null;
                }
                playerActivity = this;
                B(playerActivity, 0, hVar, eVar, uVar2.f29193e, 1, 0L, false, 96);
            }
        }
        PlayerLayerOverlayView playerLayerOverlayView = playerActivity.f33406t;
        (playerLayerOverlayView != null ? playerLayerOverlayView : null).getHudInfo().getClass();
        if (HudInfoView.h()) {
            return;
        }
        w(true);
    }

    public final void H(ng.f fVar) {
        this.G = fVar;
        PlayerLayerOverlayView playerLayerOverlayView = this.f33406t;
        if (playerLayerOverlayView == null) {
            playerLayerOverlayView = null;
        }
        playerLayerOverlayView.getHudInfo().setSeekingCurrently(fVar != null);
    }

    public final void I() {
        int i10 = Build.VERSION.SDK_INT;
        if (i10 < 26 || isInPictureInPictureMode() || !getPackageManager().hasSystemFeature("android.software.picture_in_picture")) {
            return;
        }
        try {
            i0 i0Var = this.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            int i11 = i0Var.f30002g;
            i0 i0Var2 = this.f33405s;
            if (i0Var2 == null) {
                i0Var2 = null;
            }
            int i12 = i0Var2.f30003h;
            PictureInPictureParams.Builder aspectRatio = new PictureInPictureParams.Builder().setAspectRatio((i11 <= 0 || i12 <= 0) ? new Rational(16, 9) : new Rational(i11, i12));
            u uVar = this.f33401o;
            if (uVar == null) {
                uVar = null;
            }
            if (uVar.g()) {
                List<RemoteAction> listR = r();
                if (!listR.isEmpty()) {
                    aspectRatio.setActions(listR);
                    if (!this.C) {
                        IntentFilter intentFilter = new IntentFilter();
                        intentFilter.addAction("ottnav.PIP_PREV_CHANNEL");
                        intentFilter.addAction("ottnav.PIP_NEXT_CHANNEL");
                        if (i10 >= 33) {
                            registerReceiver(this.B, intentFilter, 4);
                        } else {
                            registerReceiver(this.B, intentFilter);
                        }
                        this.C = true;
                    }
                }
            }
            PictureInPictureParams pictureInPictureParamsBuild = aspectRatio.build();
            if (i10 >= 31) {
                setPictureInPictureParams(pictureInPictureParamsBuild);
            }
            enterPictureInPictureMode(pictureInPictureParamsBuild);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity
    public final String k() {
        return (String) f1.f35869z.getValue();
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public final void onBackPressed() {
        u uVar = this.f33401o;
        if (uVar == null) {
            uVar = null;
        }
        if (uVar.f29205r) {
            boolean z10 = m1.f35931a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            m1.B(this, studio.scillarium.ottnavigator.b.a.a().getString(R.string.screen_is_locked), null);
            return;
        }
        PlayerHud playerHud = this.f33407v;
        if (playerHud == null) {
            playerHud = null;
        }
        if (playerHud.getShown()) {
            n nVar = g0.f588c;
            if (this.f33400n + ((long) (Integer.valueOf((int) g3.f26754t3.t(true)).doubleValue() * 1000)) >= System.currentTimeMillis() + g0.f586a) {
                this.f33400n = 0L;
                return;
            }
        }
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        if (studio.scillarium.ottnavigator.b.a.a().l() && g3.f26783z.l(true)) {
            n nVar2 = g0.f588c;
            if (this.N + ((long) 2000) < System.currentTimeMillis() + g0.f586a) {
                u uVar2 = this.f33401o;
                if (uVar2 == null) {
                    uVar2 = null;
                }
                if (uVar2.e()) {
                    boolean z11 = m1.f35931a;
                    m1.B(this, studio.scillarium.ottnavigator.b.a.a().getString(R.string.press_back_once_more_to_exit), null);
                    this.N = System.currentTimeMillis() + g0.f586a;
                    return;
                }
            }
        }
        boolean z12 = v0.a.f26938a;
        if (g3.f26717n1.l(true)) {
            n nVar3 = g0.f588c;
            if (this.M + ((long) 2000) < System.currentTimeMillis() + g0.f586a) {
                boolean z13 = m1.f35931a;
                m1.B(this, studio.scillarium.ottnavigator.b.a.a().getString(R.string.press_back_once_more_to_exit), null);
                this.M = System.currentTimeMillis() + g0.f586a;
                return;
            }
        }
        getOnBackPressedDispatcher().c();
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.activity.ComponentActivity, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (this.f33402p) {
            return;
        }
        try {
            if (configuration.screenWidthDp != 0) {
                i0 i0Var = this.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                boolean z10 = m1.f35931a;
                i0Var.f30000e = m1.m(configuration.screenWidthDp);
            }
            if (configuration.screenHeightDp != 0) {
                i0 i0Var2 = this.f33405s;
                if (i0Var2 == null) {
                    i0Var2 = null;
                }
                boolean z11 = m1.f35931a;
                i0Var2.f30001f = m1.m(configuration.screenHeightDp);
            }
            i0 i0Var3 = this.f33405s;
            (i0Var3 != null ? i0Var3 : null).a();
        } catch (Exception unused) {
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        int streamMaxVolume;
        ng.e eVarH;
        super.onCreate(bundle);
        e2 e2Var = e2.f761a;
        e2Var.getClass();
        ah.i0 i0Var = e2.f765e;
        ng.e eVarH2 = ah.i0.h(i0Var, getIntent().getStringExtra(LocalChannelInfo.KEY_CHANNEL));
        if (eVarH2 == null) {
            finish();
            return;
        }
        int i10 = 0;
        this.f33402p = false;
        u uVar = new u(this, eVarH2);
        this.f33401o = uVar;
        uVar.l(getIntent(), eVarH2);
        u uVar2 = this.f33401o;
        if (uVar2 == null) {
            uVar2 = null;
        }
        j.f30034c = new WeakReference<>(uVar2);
        u uVar3 = this.f33401o;
        if (uVar3 == null) {
            uVar3 = null;
        }
        this.H = new l(uVar3, this);
        n nVar = g0.f588c;
        long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
        this.f33399m = jCurrentTimeMillis;
        this.f33400n = jCurrentTimeMillis;
        setContentView(R.layout.player_screen);
        u uVar4 = this.f33401o;
        if (uVar4 == null) {
            uVar4 = null;
        }
        this.f33405s = i0.a.a(uVar4, null);
        PlayerHud playerHud = (PlayerHud) findViewById(R.id.video_player_hud);
        this.f33407v = playerHud;
        u uVar5 = this.f33401o;
        if (uVar5 == null) {
            uVar5 = null;
        }
        playerHud.b(uVar5, this);
        PlayerLayerOverlayView playerLayerOverlayView = (PlayerLayerOverlayView) findViewById(R.id.video_overlay_layer);
        this.f33406t = playerLayerOverlayView;
        u uVar6 = this.f33401o;
        if (uVar6 == null) {
            uVar6 = null;
        }
        View view = playerLayerOverlayView.f33772c;
        VerticalSeekBar verticalSeekBar = playerLayerOverlayView.f33771b;
        VerticalSeekBar verticalSeekBar2 = playerLayerOverlayView.f33770a;
        playerLayerOverlayView.j = uVar6;
        if (uVar6 == null) {
            uVar6 = null;
        }
        playerLayerOverlayView.f33778i = (AudioManager) uVar6.f29189a.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
        verticalSeekBar2.setMax(SnappyFramed.STREAM_IDENTIFIER_FLAG);
        Integer num = vh.k.f35911a;
        try {
            i10 = Settings.System.getInt(studio.scillarium.ottnavigator.b.f33462g.getContentResolver(), "screen_brightness");
        } catch (Exception unused) {
        }
        verticalSeekBar2.setProgress(i10);
        verticalSeekBar2.setListener(new c5.r(playerLayerOverlayView));
        if (playerLayerOverlayView.f33783o) {
            e2.f764d.getClass();
            verticalSeekBar.setProgress(p2.g());
            streamMaxVolume = 100;
        } else {
            e2.f(e2Var, new dh.g(playerLayerOverlayView, 11));
            AudioManager audioManager = playerLayerOverlayView.f33778i;
            if (audioManager == null) {
                audioManager = null;
            }
            streamMaxVolume = audioManager.getStreamMaxVolume(3);
        }
        verticalSeekBar.setMax(streamMaxVolume);
        verticalSeekBar.setListener(new androidx.mediarouter.media.r0(playerLayerOverlayView));
        int i11 = rh.k.f32219a;
        u uVar7 = playerLayerOverlayView.j;
        if (uVar7 == null) {
            uVar7 = null;
        }
        int i12 = 6;
        final GestureDetector gestureDetectorA = rh.k.a(uVar7.f29189a, new dh.i(playerLayerOverlayView, 9), new jg.f(playerLayerOverlayView, i12), new q1(playerLayerOverlayView, 7), null, new r4(playerLayerOverlayView, i12), new s4(playerLayerOverlayView, i12), 16);
        view.setOnTouchListener(new View.OnTouchListener() { // from class: rh.i
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view2, MotionEvent motionEvent) {
                int i13 = PlayerLayerOverlayView.u;
                gestureDetectorA.onTouchEvent(motionEvent);
                return true;
            }
        });
        view.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.e(playerLayerOverlayView, 2));
        ChannelInfoQuickSwitchView channelInfoQuickSwitchView = (ChannelInfoQuickSwitchView) findViewById(R.id.quick_switch_channel);
        this.u = channelInfoQuickSwitchView;
        u uVar8 = this.f33401o;
        if (uVar8 == null) {
            uVar8 = null;
        }
        channelInfoQuickSwitchView.f33674a = uVar8;
        ((ChannelInfoQuickSwitchView.c) channelInfoQuickSwitchView.f33677d.getValue()).f33687b.setBackground(null);
        if (((int) g3.f26669e3.t(true)) <= 100) {
            channelInfoQuickSwitchView.setAlpha(0.0f);
        }
        String stringExtra = getIntent().getStringExtra("channel2");
        if (stringExtra != null && (eVarH = ah.i0.h(i0Var, stringExtra)) != null) {
            ((v) this.A.getValue()).g(eVarH);
        }
        this.f33409x = (FrameLayout) findViewById(R.id.screen_top_layer);
        s(g3.f26737q4.y(true));
        this.f33408w = findViewById(R.id.effect_black);
        u uVar9 = this.f33401o;
        if (uVar9 == null) {
            uVar9 = null;
        }
        this.I = new f0(uVar9, this);
        lh.e eVar = (lh.e) this.f33403q.getValue();
        f0 f0Var = this.I;
        eVar.postDelayed(f0Var != null ? f0Var : null, 333L);
        ((lh.e) this.f33403q.getValue()).postDelayed(new nh.o(this), ag.h0.t(1));
        this.L = new m(this);
    }

    @Override // android.app.Activity
    public final boolean onGenericMotionEvent(MotionEvent motionEvent) {
        boolean zA;
        l lVar = this.H;
        if (lVar == null) {
            lVar = null;
        }
        lVar.getClass();
        PlayerLayerOverlayView.b bVar = PlayerLayerOverlayView.b.f33791a;
        if ((motionEvent.getSource() & 8194) == 0 || motionEvent.getAction() != 9) {
            zA = false;
        } else {
            float axisValue = motionEvent.getAxisValue(9);
            if (axisValue < 0.0f) {
                PlayerLayerOverlayView playerLayerOverlayView = lVar.f29141a.f33406t;
                if (playerLayerOverlayView == null) {
                    playerLayerOverlayView = null;
                }
                playerLayerOverlayView.a(bVar);
                i0 i0Var = lVar.f29142b.f29189a.f33405s;
                zA = vh.k.a(-1, i0Var != null ? i0Var : null);
            } else if (axisValue > 0.0f) {
                PlayerLayerOverlayView playerLayerOverlayView2 = lVar.f29141a.f33406t;
                if (playerLayerOverlayView2 == null) {
                    playerLayerOverlayView2 = null;
                }
                playerLayerOverlayView2.a(bVar);
                i0 i0Var2 = lVar.f29142b.f29189a.f33405s;
                zA = vh.k.a(1, i0Var2 != null ? i0Var2 : null);
            } else {
                zA = true;
            }
        }
        return zA || super.onGenericMotionEvent(motionEvent);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i10, KeyEvent keyEvent) {
        try {
            if (this.f33630g.isEmpty()) {
                l lVar = this.H;
                if (lVar == null) {
                    lVar = null;
                }
                if (lVar.b(i10, keyEvent)) {
                    return true;
                }
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
        return super.onKeyDown(i10, keyEvent);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public final boolean onKeyLongPress(int i10, KeyEvent keyEvent) {
        try {
            if (this.f33630g.isEmpty()) {
                l lVar = this.H;
                if (lVar == null) {
                    lVar = null;
                }
                if (lVar.d(i10)) {
                    return true;
                }
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
        return super.onKeyLongPress(i10, keyEvent);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public final boolean onKeyUp(int i10, KeyEvent keyEvent) {
        try {
            if (this.f33630g.isEmpty()) {
                l lVar = this.H;
                if (lVar == null) {
                    lVar = null;
                }
                if (lVar.c(i10, keyEvent)) {
                    return true;
                }
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
        return super.onKeyUp(i10, keyEvent);
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.activity.ComponentActivity, android.app.Activity
    public final void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (this.f33402p) {
            return;
        }
        u uVar = this.f33401o;
        if (uVar == null) {
            uVar = null;
        }
        if (uVar.l(intent, null)) {
            u uVar2 = this.f33401o;
            B(this, (uVar2 != null ? uVar2 : null).f29191c, (uVar2 != null ? uVar2 : null).f29192d, (uVar2 != null ? uVar2 : null).f29190b, (uVar2 != null ? uVar2 : null).f29193e, (uVar2 != null ? uVar2 : null).f29195g, 0L, false, 96);
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onPause() {
        tg.h hVar;
        super.onPause();
        ChannelInfoQuickSwitchView channelInfoQuickSwitchView = this.u;
        if (channelInfoQuickSwitchView == null) {
            channelInfoQuickSwitchView = null;
        }
        channelInfoQuickSwitchView.a(true);
        Integer num = vh.k.f35911a;
        int i10 = Build.VERSION.SDK_INT;
        boolean z10 = false;
        boolean zIsInMultiWindowMode = i10 >= 24 ? isInMultiWindowMode() : false;
        if (i10 >= 26 && isInPictureInPictureMode()) {
            z10 = true;
        }
        if (zIsInMultiWindowMode || z10) {
            return;
        }
        u uVar = this.f33401o;
        if (uVar == null) {
            uVar = null;
        }
        if (uVar.e()) {
            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
            u uVar2 = this.f33401o;
            ng.e eVar = (uVar2 != null ? uVar2 : null).f29190b;
            ng.h hVar2 = (uVar2 != null ? uVar2 : null).f29192d;
            if (uVar2 == null) {
                uVar2 = null;
            }
            long j = uVar2.f29194f;
            i0 i0Var = this.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            d1.c(eVar, hVar2, Long.valueOf(i0Var.f() + j));
        } else {
            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList2 = d1.f732a;
            u uVar3 = this.f33401o;
            if (uVar3 == null) {
                uVar3 = null;
            }
            d1.f(uVar3.f29190b);
        }
        ((lh.e) this.f33403q.getValue()).b(true);
        if (isFinishing()) {
            i0 i0Var2 = this.f33405s;
            (i0Var2 != null ? i0Var2 : null).x();
        } else {
            i0 i0Var3 = this.f33405s;
            (i0Var3 != null ? i0Var3 : null).t();
        }
        v vVar = (v) this.A.getValue();
        if (vVar.c() && (hVar = vVar.f27977e) != null) {
            hVar.e();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public final void onPictureInPictureModeChanged(boolean z10, Configuration configuration) {
        super.onPictureInPictureModeChanged(z10, configuration);
        if (z10) {
            i0 i0Var = this.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            boolean z11 = m1.f35931a;
            i0Var.f30000e = m1.m(configuration.screenWidthDp);
            i0 i0Var2 = this.f33405s;
            if (i0Var2 == null) {
                i0Var2 = null;
            }
            i0Var2.f30001f = m1.m(configuration.screenHeightDp);
        } else {
            boolean z12 = m1.f35931a;
            u uVar = this.f33401o;
            if (uVar == null) {
                uVar = null;
            }
            cc.j jVarV = m1.v(uVar.f29189a);
            i0 i0Var3 = this.f33405s;
            if (i0Var3 == null) {
                i0Var3 = null;
            }
            i0Var3.f30000e = ((Number) jVarV.f5588a).intValue();
            i0 i0Var4 = this.f33405s;
            if (i0Var4 == null) {
                i0Var4 = null;
            }
            i0Var4.f30001f = ((Number) jVarV.f5589b).intValue();
            if (this.C) {
                try {
                    unregisterReceiver(this.B);
                } catch (Exception unused) {
                }
                this.C = false;
            }
        }
        i0 i0Var5 = this.f33405s;
        (i0Var5 != null ? i0Var5 : null).a();
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onResume() {
        tg.h hVar;
        super.onResume();
        FrameLayout frameLayout = this.f33409x;
        if (frameLayout == null) {
            frameLayout = null;
        }
        Float f10 = lh.q.f27956c;
        if (f10 != null) {
            float fFloatValue = f10.floatValue();
            WindowManager.LayoutParams attributes = getWindow().getAttributes();
            attributes.screenBrightness = fFloatValue;
            getWindow().setAttributes(attributes);
        }
        Float f11 = lh.q.f27955b;
        if (f11 != null) {
            float fFloatValue2 = f11.floatValue();
            if (fFloatValue2 < 1.0f) {
                lh.q.b(this, frameLayout, fFloatValue2);
            }
        }
        Integer num = vh.k.f35911a;
        int i10 = Build.VERSION.SDK_INT;
        boolean zIsInMultiWindowMode = i10 >= 24 ? isInMultiWindowMode() : false;
        boolean z10 = i10 >= 26 && isInPictureInPictureMode();
        if (!zIsInMultiWindowMode && !z10) {
            i0 i0Var = this.f33405s;
            (i0Var != null ? i0Var : null).w(false);
            v vVar = (v) this.A.getValue();
            if (vVar.c() && (hVar = vVar.f27977e) != null) {
                hVar.f();
            }
        }
        w(true);
        ((lh.e) this.f33403q.getValue()).b(false);
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onStop() {
        tg.h hVar;
        ((lh.e) this.f33403q.getValue()).b(true);
        i0 i0Var = this.f33405s;
        if (i0Var == null) {
            i0Var = null;
        }
        i0Var.x();
        v vVar = (v) this.A.getValue();
        if (vVar.c() && (hVar = vVar.f27977e) != null) {
            hVar.d();
        }
        nh.e.d(this);
        e0 e0Var = this.f33404r;
        if (e0Var != null) {
            ((lh.e) this.f33403q.getValue()).removeCallbacks(e0Var);
            this.f33404r = null;
        }
        if (this.C) {
            try {
                unregisterReceiver(this.B);
            } catch (Exception unused) {
            }
            this.C = false;
        }
        super.onStop();
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public final void onUserLeaveHint() {
        super.onUserLeaveHint();
        if (Build.VERSION.SDK_INT >= 26) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l() && g3.M.l(true)) {
                n nVar = g0.f588c;
                Integer num = 1;
                if (studio.scillarium.ottnavigator.a.j + ((long) (num.doubleValue() * 1000)) < System.currentTimeMillis() + g0.f586a) {
                    I();
                }
            }
        }
    }

    public final List<RemoteAction> r() {
        PendingIntent broadcast = PendingIntent.getBroadcast(this, 1001, new Intent("ottnav.PIP_PREV_CHANNEL"), 67108864);
        PendingIntent broadcast2 = PendingIntent.getBroadcast(this, 1002, new Intent("ottnav.PIP_NEXT_CHANNEL"), 67108864);
        jg.f0.a();
        RemoteAction remoteActionA = jg.e0.a(Icon.createWithResource(this, android.R.drawable.ic_media_previous), getString(R.string.cfg_play_action_prev), getString(R.string.cfg_play_action_prev), broadcast);
        jg.f0.a();
        return Arrays.asList(remoteActionA, jg.e0.a(Icon.createWithResource(this, android.R.drawable.ic_media_next), getString(R.string.cfg_play_action_next), getString(R.string.cfg_play_action_next), broadcast2));
    }

    public final void s(String str) {
        n nVar = this.f33411z;
        if (str != null) {
            int iHashCode = str.hashCode();
            if (iHashCode != 3535235) {
                if (iHashCode != 98615419) {
                    if (iHashCode == 1926279930 && str.equals("scratch")) {
                        ImageView imageView = (ImageView) nVar.getValue();
                        Uri uriA = f1.a("scratch");
                        y2.d dVarA = y2.a.a(imageView.getContext());
                        h3.g.a aVar = new h3.g.a(imageView.getContext());
                        aVar.f23766c = uriA;
                        aVar.d(imageView);
                        aVar.b(true);
                        dVarA.a(aVar.a());
                        imageView.setVisibility(0);
                        return;
                    }
                } else if (str.equals("grain")) {
                    ImageView imageView2 = (ImageView) nVar.getValue();
                    Uri uriA2 = f1.a("grain");
                    y2.d dVarA2 = y2.a.a(imageView2.getContext());
                    h3.g.a aVar2 = new h3.g.a(imageView2.getContext());
                    aVar2.f23766c = uriA2;
                    aVar2.d(imageView2);
                    aVar2.b(true);
                    dVarA2.a(aVar2.a());
                    imageView2.setVisibility(0);
                    return;
                }
            } else if (str.equals("snow")) {
                ImageView imageView3 = (ImageView) nVar.getValue();
                Uri uriA3 = f1.a("snow");
                y2.d dVarA3 = y2.a.a(imageView3.getContext());
                h3.g.a aVar3 = new h3.g.a(imageView3.getContext());
                aVar3.f23766c = uriA3;
                aVar3.d(imageView3);
                aVar3.b(true);
                dVarA3.a(aVar3.a());
                imageView3.setVisibility(0);
                return;
            }
        }
        ((ImageView) nVar.getValue()).setVisibility(8);
    }

    public final void setViewEffectBlack$tv_release(View view) {
        this.f33408w = view;
    }

    public final i0 u() {
        i0 i0Var = this.f33405s;
        if (i0Var != null) {
            return i0Var;
        }
        return null;
    }

    public final PlayerLayerOverlayView v() {
        PlayerLayerOverlayView playerLayerOverlayView = this.f33406t;
        if (playerLayerOverlayView != null) {
            return playerLayerOverlayView;
        }
        return null;
    }

    public final void w(boolean z10) {
        n nVar = g0.f588c;
        long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
        this.f33399m = jCurrentTimeMillis;
        if (z10) {
            this.f33400n = jCurrentTimeMillis;
        }
        this.D = false;
        this.E = false;
        this.F = false;
    }

    public final boolean x() {
        return this.f33630g.isEmpty();
    }

    /* JADX WARN: Code duplicated, block: B:71:0x014d  */
    /* JADX WARN: Code duplicated, block: B:74:0x0163  */
    /* JADX WARN: Code duplicated, block: B:98:0x0172 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:99:? A[LOOP:0: B:72:0x015d->B:99:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    public final void y(String str, boolean z10) {
        ng.e eVar;
        String strD = str;
        u uVar = this.f33401o;
        Object obj = null;
        if (uVar == null) {
            uVar = null;
        }
        d0 d0Var = new d0(uVar);
        PlayerLayerOverlayView.b bVar = PlayerLayerOverlayView.b.f33795e;
        int i10 = d0Var.f29108b;
        n nVar = g0.f588c;
        boolean z11 = true;
        if (z10) {
            ng.h hVar = uVar.f29192d;
            int i11 = uVar.f29191c;
            if (i11 == 0) {
                d0.e(d0Var, null, 3);
                return;
            }
            if (i11 == 1 && hVar != null) {
                long j = uVar.f29194f;
                i0 i0Var = uVar.f29189a.f33405s;
                long jF = (i0Var != null ? i0Var : null).f() + j;
                if (hVar.v() >= System.currentTimeMillis() + g0.f586a && hVar.u() + jF < (System.currentTimeMillis() + g0.f586a) - 30000) {
                    d0.c(d0Var, hVar, jF);
                    return;
                } else if (hVar.v() >= System.currentTimeMillis() + g0.f586a) {
                    d0.e(d0Var, uVar.f29190b, 2);
                    return;
                } else {
                    Semaphore semaphore = h0.f35876a;
                    h0.m(uVar, uVar.f29189a);
                    return;
                }
            }
            return;
        }
        if (strD == null) {
            strD = null;
        } else if ((fh.m.f23010a != null || studio.scillarium.ottnavigator.a.f33453f) && xc.l.w(strD, "Unable to resolve host", false)) {
            strD = a9.a.d(xc.n.l0(xc.n.h0(strD, '\"')).toString(), xc.n.e0('\"', strD, strD));
        }
        if (strD != null) {
            boolean z12 = m1.f35931a;
            m1.B(uVar.f29189a, strD, null);
        }
        if (i10 == -1) {
            PlayerLayerOverlayView playerLayerOverlayView = uVar.f29189a.f33406t;
            (playerLayerOverlayView != null ? playerLayerOverlayView : null).a(bVar);
            d0Var.a(strD);
            return;
        }
        PlayerActivity playerActivity = uVar.f29189a;
        if (playerActivity.K + ((long) 60000) < System.currentTimeMillis() + g0.f586a) {
            playerActivity.J = 0;
        }
        playerActivity.K = System.currentTimeMillis() + g0.f586a;
        e2.f761a.getClass();
        ah.i0 i0Var2 = e2.f765e;
        nh.f.a aVarF = i0Var2.f828f.f29120a.f(uVar.f29190b.f29043a, new x1(9));
        if (aVarF.f29122b + 3600000 < System.currentTimeMillis() + g0.f586a) {
            aVarF.f29121a = 1;
        } else {
            aVarF.f29121a++;
        }
        aVarF.f29122b = System.currentTimeMillis() + g0.f586a;
        PlayerActivity playerActivity2 = uVar.f29189a;
        if (playerActivity2.J < i10) {
            d0Var.b(null);
            ng.e eVar2 = uVar.f29190b;
            n nVar2 = g0.f588c;
            g0.c(Integer.valueOf(uc.j.t(sc.d.f32657a, new uc.f(1, 3, 1)) * ((int) g3.f26659c3.t(true))).longValue(), new k1(1 == true ? 1 : 0, d0Var, eVar2));
            return;
        }
        if (uVar.e()) {
            d0.e(d0Var, null, 3);
            return;
        }
        if (i10 != 0) {
            if (i10 == -2) {
                ChannelInfoQuickSwitchView channelInfoQuickSwitchView = playerActivity2.u;
                ChannelInfoQuickSwitchView channelInfoQuickSwitchView2 = channelInfoQuickSwitchView != null ? channelInfoQuickSwitchView : null;
                channelInfoQuickSwitchView2.getClass();
                g0.d(new rh.c(channelInfoQuickSwitchView2, z11));
                return;
            }
            d0Var.b(0);
            PlayerLayerOverlayView playerLayerOverlayView2 = playerActivity2.f33406t;
            (playerLayerOverlayView2 != null ? playerLayerOverlayView2 : null).a(bVar);
            d0Var.a(strD);
            return;
        }
        cc.j<ng.e, Bread> jVar = uVar.f29197i;
        if (jVar == null) {
            for (Object obj2 : ah.i0.l(i0Var2, uVar.f29190b.f29048f, false, 62)) {
                if (!kotlin.jvm.internal.l.a((ng.e) obj2, uVar.f29190b)) {
                    obj = obj2;
                    break;
                }
            }
            eVar = (ng.e) obj;
        } else {
            if (kotlin.jvm.internal.l.a(jVar.f5588a, uVar.f29190b)) {
                jVar = null;
            }
            if (jVar == null || (eVar = (ng.e) jVar.f5588a) == null) {
                while (r0.hasNext()) {
                    if (!kotlin.jvm.internal.l.a((ng.e) obj2, uVar.f29190b)) {
                        obj = obj2;
                        break;
                    }
                }
                eVar = (ng.e) obj;
            }
        }
        if (eVar == null) {
            playerActivity2.finish();
        } else {
            d0Var.b(0);
            d0Var.d(eVar, Bread.b.a(eVar, uVar.f29193e));
        }
    }

    /* JADX WARN: Code duplicated, block: B:40:0x0077  */
    public final void z() {
        double d10;
        i0 i0Var = this.f33405s;
        if (i0Var == null) {
            i0Var = null;
        }
        i0Var.u(true);
        i0 i0Var2 = this.f33405s;
        if (i0Var2 == null) {
            i0Var2 = null;
        }
        i0Var2.getClass();
        if (!(i0Var2 instanceof rg.g)) {
            i0 i0Var3 = this.f33405s;
            if (i0Var3 == null) {
                i0Var3 = null;
            }
            u uVar = this.f33401o;
            if (uVar == null) {
                uVar = null;
            }
            if (uVar.e()) {
                u uVar2 = this.f33401o;
                if (uVar2 == null) {
                    uVar2 = null;
                }
                d10 = uVar2.f29201n;
            } else {
                d10 = 1.0d;
            }
            i0Var3.G(d10);
        }
        if (!g3.W1.l(true)) {
            n nVar = g0.f588c;
            Integer num = 3;
            if (this.f33410y + ((long) (num.doubleValue() * 1000)) >= System.currentTimeMillis() + g0.f586a) {
                PlayerLayerOverlayView playerLayerOverlayView = this.f33406t;
                (playerLayerOverlayView != null ? playerLayerOverlayView : null).getHudInfo().getClass();
                if (HudInfoView.h()) {
                    this.f33410y = 0L;
                } else {
                    this.f33400n = System.currentTimeMillis() + g0.f586a;
                }
            } else {
                this.f33400n = System.currentTimeMillis() + g0.f586a;
            }
        }
        View view = this.f33408w;
        if (view != null) {
            view.setVisibility(8);
        }
    }
}
