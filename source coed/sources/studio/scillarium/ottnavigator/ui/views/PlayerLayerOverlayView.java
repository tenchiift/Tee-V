package studio.scillarium.ottnavigator.ui.views;

import ag.g0;
import ah.e2;
import ah.f0;
import ah.p2;
import ah.v2;
import android.annotation.SuppressLint;
import android.content.Context;
import android.media.AudioManager;
import android.os.Handler;
import android.util.AttributeSet;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.TextView;
import cc.j;
import cc.n;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.lang.ref.WeakReference;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import kg.g3;
import kotlin.jvm.internal.l;
import ng.e;
import ng.f;
import ng.g;
import ng.h;
import nh.u;
import og.i0;
import rh.m;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar;
import vh.j1;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class PlayerLayerOverlayView extends FrameLayout {
    public static final /* synthetic */ int u = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final VerticalSeekBar f33770a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final VerticalSeekBar f33771b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final View f33772c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final TextView f33773d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f33774e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final View f33775f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final View f33776g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HudInfoView f33777h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public AudioManager f33778i;
    public u j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f33779k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public b f33780l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f33781m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f33782n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f33783o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f33784p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final n f33785q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final n f33786r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final AtomicInteger f33787s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final AtomicInteger f33788t;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f33789a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f33790b;
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f33791a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f33792b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f33793c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final b f33794d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final b f33795e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final /* synthetic */ b[] f33796f;

        static {
            b bVar = new b("Volume", 0);
            f33791a = bVar;
            b bVar2 = new b("Brightness", 1);
            f33792b = bVar2;
            b bVar3 = new b("State", 2);
            f33793c = bVar3;
            b bVar4 = new b("Seeking", 3);
            f33794d = bVar4;
            b bVar5 = new b("Error", 4);
            f33795e = bVar5;
            f33796f = new b[]{bVar, bVar2, bVar3, bVar4, bVar5};
        }

        public b() {
            throw null;
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) f33796f.clone();
        }
    }

    public static final /* synthetic */ class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f33797a;

        static {
            int[] iArr = new int[i0.c.values().length];
            try {
                iArr[0] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[3] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[1] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[2] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            int[] iArr2 = new int[b.values().length];
            try {
                iArr2[0] = 1;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr2[1] = 2;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr2[3] = 3;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr2[2] = 4;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr2[4] = 5;
            } catch (NoSuchFieldError unused9) {
            }
            f33797a = iArr2;
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33798a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ AtomicInteger f33799b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ int f33800c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ VerticalSeekBar f33801d;

        public d(WeakReference weakReference, AtomicInteger atomicInteger, int i10, VerticalSeekBar verticalSeekBar) {
            this.f33798a = weakReference;
            this.f33799b = atomicInteger;
            this.f33800c = i10;
            this.f33801d = verticalSeekBar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            View view;
            VerticalSeekBar verticalSeekBar = this.f33801d;
            try {
                WeakReference weakReference = this.f33798a;
                if ((weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) && this.f33799b.get() == this.f33800c) {
                    verticalSeekBar.setAlpha(0.0f);
                    verticalSeekBar.setVisibility(8);
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public PlayerLayerOverlayView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f33781m = g3.X1.l(true);
        this.f33782n = g3.V1.l(true);
        this.f33783o = g3.f26746s1.l(true);
        this.f33784p = g3.Z0.l(true);
        this.f33785q = new n(new f0(this, 15));
        this.f33786r = new n(new v2(this, 9));
        this.f33787s = new AtomicInteger(1);
        this.f33788t = new AtomicInteger(1);
        View.inflate(context, R.layout.player_layer_overlay_view, this);
        VerticalSeekBar verticalSeekBar = (VerticalSeekBar) findViewById(R.id.seek_bar_brightness);
        this.f33770a = verticalSeekBar;
        verticalSeekBar.setVisibility(8);
        VerticalSeekBar verticalSeekBar2 = (VerticalSeekBar) findViewById(R.id.seek_bar_volume);
        this.f33771b = verticalSeekBar2;
        verticalSeekBar2.setVisibility(8);
        this.f33772c = findViewById(R.id.click_catcher);
        TextView textView = (TextView) findViewById(R.id.current_time_overlay);
        this.f33773d = textView;
        g3 g3Var = g3.f26736q3;
        g3Var.getClass();
        g3.f26686i.getClass();
        j jVar = (j) ((Map) g3.f26726p.getValue()).get(g3Var.y(true));
        m.b(textView, jVar != null ? ((Number) jVar.f5588a).intValue() : 0);
        this.f33777h = (HudInfoView) findViewById(R.id.hud_info);
        StackedIconView stackedIconView = (StackedIconView) findViewById(R.id.indicators_player_screen);
        boolean z10 = m1.f35931a;
        stackedIconView.setItemSizePx(m1.m(32));
        stackedIconView.setItemPaddingPx(m1.m(2));
        this.f33774e = StackedIconView.a(stackedIconView, "arch", 729, null, null, 24);
        this.f33775f = StackedIconView.a(stackedIconView, fv.f15055z, 997, null, null, 24);
        this.f33776g = StackedIconView.a(stackedIconView, "lock", 831, null, null, 24);
        if (l.a(g3Var.y(true), "tl")) {
            ((FrameLayout.LayoutParams) stackedIconView.getLayoutParams()).gravity = 8388661;
        }
    }

    public static void b(VerticalSeekBar verticalSeekBar, AtomicInteger atomicInteger) {
        int iIncrementAndGet = atomicInteger.incrementAndGet();
        n nVar = g0.f588c;
        Integer num = 2;
        long jDoubleValue = (long) (num.doubleValue() * 1000);
        d dVar = new d(verticalSeekBar != null ? new WeakReference(verticalSeekBar) : null, atomicInteger, iIncrementAndGet, verticalSeekBar);
        if (jDoubleValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(dVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(dVar, jDoubleValue);
        }
    }

    public final void a(b bVar) {
        if (bVar == null && this.f33780l != null) {
            this.f33777h.a();
        }
        this.f33780l = bVar;
        if (bVar == null) {
            return;
        }
        n nVar = g0.f588c;
        this.f33779k = System.currentTimeMillis() + g0.f586a;
        int iOrdinal = bVar.ordinal();
        if (iOrdinal == 0) {
            c();
            return;
        }
        if (iOrdinal != 3) {
            if (iOrdinal != 4) {
                return;
            }
            c();
            return;
        }
        u uVar = this.j;
        if (uVar == null) {
            uVar = null;
        }
        if (!uVar.h()) {
            u uVar2 = this.j;
            if (uVar2 == null) {
                uVar2 = null;
            }
            long jA = g.a(uVar2.f29189a.G);
            u uVar3 = this.j;
            if (uVar3 == null) {
                uVar3 = null;
            }
            i0 i0Var = uVar3.f29189a.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            long jF = i0Var.f();
            u uVar4 = this.j;
            long j = (uVar4 == null ? null : uVar4).f29194f + jF + jA;
            HudInfoView hudInfoView = this.f33777h;
            e eVar = (uVar4 == null ? null : uVar4).f29190b;
            if (uVar4 == null) {
                uVar4 = null;
            }
            h hVar = uVar4.f29192d;
            hudInfoView.e(eVar, (hVar != null ? hVar.u() : System.currentTimeMillis() + g0.f586a) + j, true);
            u uVar5 = this.j;
            if (uVar5 == null) {
                uVar5 = null;
            }
            PlayerHud playerHud = uVar5.f29189a.f33407v;
            (playerHud != null ? playerHud : null).g(j);
            return;
        }
        u uVar6 = this.j;
        if (uVar6 == null) {
            uVar6 = null;
        }
        long jA2 = g.a(uVar6.f29189a.G);
        u uVar7 = this.j;
        if (uVar7 == null) {
            uVar7 = null;
        }
        i0 i0Var2 = uVar7.f29189a.f33405s;
        if (i0Var2 == null) {
            i0Var2 = null;
        }
        long jH = i0Var2.h();
        u uVar8 = this.j;
        if (uVar8 == null) {
            uVar8 = null;
        }
        i0.b bVar2 = uVar8.f29211y;
        long jR = uc.j.r(jH + jA2, 0L, bVar2 != null ? bVar2.f30023a : 1L);
        HudInfoView hudInfoView2 = this.f33777h;
        u uVar9 = this.j;
        if (uVar9 == null) {
            uVar9 = null;
        }
        hudInfoView2.f(uVar9, jR);
        u uVar10 = this.j;
        if (uVar10 == null) {
            uVar10 = null;
        }
        PlayerHud playerHud2 = uVar10.f29189a.f33407v;
        (playerHud2 != null ? playerHud2 : null).g(jR);
    }

    /* JADX WARN: Code duplicated, block: B:119:0x0192  */
    /* JADX WARN: Code duplicated, block: B:158:0x0239  */
    /* JADX WARN: Multi-variable type inference failed */
    @SuppressLint({"SetTextI18n"})
    public final void c() {
        j jVar;
        long jCurrentTimeMillis;
        this.f33777h.a();
        b bVar = this.f33780l;
        int i10 = bVar == null ? -1 : c.f33797a[bVar.ordinal()];
        if (i10 == 1) {
            if (this.f33783o) {
                e2.f761a.getClass();
                e2.f764d.getClass();
                jVar = new j(Integer.valueOf(p2.g()), 100);
            } else {
                AudioManager audioManager = this.f33778i;
                if (audioManager == null) {
                    audioManager = null;
                }
                Integer numValueOf = Integer.valueOf(audioManager.getStreamVolume(3));
                AudioManager audioManager2 = this.f33778i;
                if (audioManager2 == null) {
                    audioManager2 = null;
                }
                jVar = new j(numValueOf, Integer.valueOf(audioManager2.getStreamMaxVolume(3)));
            }
            int iIntValue = ((Number) jVar.f5588a).intValue();
            int iIntValue2 = ((Number) jVar.f5589b).intValue();
            HudInfoView hudInfoView = this.f33777h;
            u uVar = this.j;
            hudInfoView.d(Integer.valueOf(a4.b.l((((double) iIntValue) * 100.0d) / ((double) iIntValue2))), (uVar != null ? uVar : null).f29189a.getString(R.string.hud_short_volume));
            return;
        }
        if (i10 == 2) {
            u uVar2 = this.j;
            if (uVar2 == null) {
                uVar2 = null;
            }
            WindowManager.LayoutParams attributes = uVar2.f29189a.getWindow().getAttributes();
            HudInfoView hudInfoView2 = this.f33777h;
            u uVar3 = this.j;
            hudInfoView2.d(Integer.valueOf(a4.b.m(attributes.screenBrightness * 100)), (uVar3 != null ? uVar3 : null).f29189a.getString(R.string.hud_short_bright));
            return;
        }
        if (i10 != 3) {
            if (i10 != 4) {
                if (i10 != 5) {
                    return;
                }
                HudInfoView hudInfoView3 = this.f33777h;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                hudInfoView3.d(null, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred));
                return;
            }
            u uVar4 = this.j;
            if (uVar4 == null) {
                uVar4 = null;
            }
            i0 i0Var = uVar4.f29189a.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            int iOrdinal = i0Var.m().ordinal();
            if (iOrdinal != 0) {
                if (iOrdinal != 1) {
                    if (iOrdinal == 2) {
                        u uVar5 = this.j;
                        if (uVar5 == null) {
                            uVar5 = null;
                        }
                        uVar5.f29204q = null;
                        return;
                    }
                    if (iOrdinal != 3) {
                        throw new cc.h();
                    }
                    if (this.f33781m) {
                        return;
                    }
                    HudInfoView hudInfoView4 = this.f33777h;
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    hudInfoView4.d(null, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_state_no_media_ended));
                    return;
                }
                u uVar6 = this.j;
                if (uVar6 == null) {
                    uVar6 = null;
                }
                i0 i0Var2 = uVar6.f29189a.f33405s;
                if (i0Var2 == null) {
                    i0Var2 = null;
                }
                int iE = i0Var2.e();
                if (!this.f33782n) {
                    HudInfoView hudInfoView5 = this.f33777h;
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    hudInfoView5.d(Integer.valueOf(iE), studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_state_buffering));
                }
                u uVar7 = this.j;
                a aVar = (uVar7 == null ? null : uVar7).f29204q;
                if (aVar == null) {
                    u uVar8 = uVar7 != null ? uVar7 : null;
                    n nVar = g0.f588c;
                    long jCurrentTimeMillis2 = System.currentTimeMillis() + g0.f586a;
                    a aVar2 = new a();
                    aVar2.f33789a = jCurrentTimeMillis2;
                    aVar2.f33790b = iE;
                    uVar8.f29204q = aVar2;
                    return;
                }
                if (aVar.f33790b != iE) {
                    n nVar2 = g0.f588c;
                    aVar.f33789a = System.currentTimeMillis() + g0.f586a;
                    aVar.f33790b = iE;
                    return;
                }
                int iT = (int) g3.f26664d3.t(true);
                if (iT > 0) {
                    n nVar3 = g0.f588c;
                    if ((((long) iT) * 1000) + aVar.f33789a < System.currentTimeMillis() + g0.f586a) {
                        u uVar9 = this.j;
                        (uVar9 == null ? null : uVar9).f29204q = null;
                        (uVar9 != null ? uVar9 : null).f29189a.y("buffering > " + iT + " seconds", false);
                        return;
                    }
                    return;
                }
                return;
            }
            return;
        }
        u uVar10 = this.j;
        (uVar10 == null ? null : uVar10).f29204q = null;
        if (uVar10 == null) {
            uVar10 = null;
        }
        if (uVar10.h()) {
            u uVar11 = this.j;
            if (uVar11 == null) {
                uVar11 = null;
            }
            f fVar = uVar11.f29189a.G;
            long jA = fVar != null ? g.a(fVar) : 0L;
            u uVar12 = this.j;
            if (uVar12 == null) {
                uVar12 = null;
            }
            i0 i0Var3 = uVar12.f29189a.f33405s;
            if (i0Var3 == null) {
                i0Var3 = null;
            }
            long jH = i0Var3.h();
            u uVar13 = this.j;
            if (uVar13 == null) {
                uVar13 = null;
            }
            i0.b bVar5 = uVar13.f29211y;
            long j = bVar5 != null ? bVar5.f30023a : 1L;
            long jR = uc.j.r(jH + jA, 0L, j);
            g3 g3Var = g3.f26778y0;
            if (((int) g3Var.t(true)) >= 0) {
                if (((int) g3Var.t(true)) <= 0) {
                    this.f33777h.getClass();
                    if (HudInfoView.h()) {
                        HudInfoView hudInfoView6 = this.f33777h;
                        studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                        hudInfoView6.d(null, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hud_short_seeking));
                    }
                }
                n nVar4 = g0.f588c;
                long jCurrentTimeMillis3 = ((System.currentTimeMillis() + g0.f586a) - j) + jR;
                HudInfoView hudInfoView7 = this.f33777h;
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                hudInfoView7.d(null, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hud_short_seeking) + ": " + j1.e(jCurrentTimeMillis3));
            } else {
                HudInfoView hudInfoView8 = this.f33777h;
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                hudInfoView8.d(null, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hud_short_seeking));
            }
            HudInfoView hudInfoView9 = this.f33777h;
            u uVar14 = this.j;
            if (uVar14 == null) {
                uVar14 = null;
            }
            hudInfoView9.f(uVar14, jR);
            u uVar15 = this.j;
            if (uVar15 == null) {
                uVar15 = null;
            }
            PlayerHud playerHud = uVar15.f29189a.f33407v;
            (playerHud != null ? playerHud : null).g(jR);
            return;
        }
        u uVar16 = this.j;
        if ((uVar16 == null ? null : uVar16).f29202o) {
            return;
        }
        if (uVar16 == null) {
            uVar16 = null;
        }
        long jA2 = g.a(uVar16.f29189a.G);
        u uVar17 = this.j;
        if (uVar17 == null) {
            uVar17 = null;
        }
        i0 i0Var4 = uVar17.f29189a.f33405s;
        if (i0Var4 == null) {
            i0Var4 = null;
        }
        long jF = i0Var4.f();
        u uVar18 = this.j;
        if (uVar18 == null) {
            uVar18 = null;
        }
        long j10 = uVar18.f29194f + jF + jA2;
        g3 g3Var2 = g3.f26778y0;
        if (((int) g3Var2.t(true)) >= 0) {
            if (((int) g3Var2.t(true)) <= 0) {
                this.f33777h.getClass();
                if (HudInfoView.h()) {
                    HudInfoView hudInfoView10 = this.f33777h;
                    studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                    hudInfoView10.d(null, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hud_short_seeking));
                }
            }
            HudInfoView hudInfoView11 = this.f33777h;
            studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.hud_short_seeking);
            char c10 = j10 >= 0 ? '+' : '-';
            String strH = j1.h(Math.abs(j10));
            char c11 = jA2 > 0 ? '+' : '-';
            hudInfoView11.d(null, string + ": " + c10 + strH + "; " + c11 + j1.h(Math.abs(jA2)));
        } else {
            HudInfoView hudInfoView12 = this.f33777h;
            studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
            hudInfoView12.d(null, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hud_short_seeking));
        }
        HudInfoView hudInfoView13 = this.f33777h;
        u uVar19 = this.j;
        e eVar = (uVar19 == null ? null : uVar19).f29190b;
        if (uVar19 == null) {
            uVar19 = null;
        }
        h hVar = uVar19.f29192d;
        if (hVar != null) {
            jCurrentTimeMillis = hVar.u();
        } else {
            n nVar5 = g0.f588c;
            jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
        }
        hudInfoView13.e(eVar, jCurrentTimeMillis + j10, false);
        u uVar20 = this.j;
        if (uVar20 == null) {
            uVar20 = null;
        }
        PlayerHud playerHud2 = uVar20.f29189a.f33407v;
        (playerHud2 != null ? playerHud2 : null).g(j10);
    }

    public final TextView getCurrent_time_overlay() {
        return this.f33773d;
    }

    public final HudInfoView getHudInfo() {
        return this.f33777h;
    }

    public final long getHudRequestedAt() {
        return this.f33779k;
    }

    public final b getHudType() {
        return this.f33780l;
    }

    public final View getMarkerInPause$tv_release() {
        return this.f33775f;
    }

    public final View getMarkerLocked$tv_release() {
        return this.f33776g;
    }

    public final VerticalSeekBar getSeek_bar_brightness() {
        return this.f33770a;
    }

    public final VerticalSeekBar getSeek_bar_volume() {
        return this.f33771b;
    }

    public final boolean getShowArchiveMarker() {
        return this.f33784p;
    }

    public final void setShowArchiveMarker(boolean z10) {
        this.f33784p = z10;
    }
}
