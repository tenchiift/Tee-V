package studio.scillarium.ottnavigator;

import ag.d0;
import ag.g0;
import ah.a3;
import ah.b1;
import ah.b5;
import ah.c1;
import ah.d1;
import ah.d5;
import ah.e2;
import ah.f0;
import ah.k5;
import ah.l5;
import ah.m0;
import ah.m2;
import ah.p1;
import ah.p2;
import ah.q0;
import ah.r1;
import ah.r2;
import ah.s;
import ah.u1;
import ah.v;
import ah.w;
import ah.y0;
import android.content.Intent;
import android.media.AudioManager;
import android.os.Build;
import android.os.Handler;
import android.provider.Settings;
import android.text.Layout;
import android.view.SurfaceView;
import android.view.View;
import android.view.WindowManager;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import c5.n1;
import c5.q1;
import cc.j;
import cc.n;
import cc.r;
import com.applovin.impl.v8;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.ui.SubtitleView;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import com.huawei.openalliance.ad.ppskit.constant.fr;
import com.ramotion.fluidslider.FluidSlider;
import com.unity3d.services.core.device.MimeTypes;
import com.unity3d.services.core.di.ServiceProvider;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.Semaphore;
import java.util.concurrent.atomic.AtomicInteger;
import kg.e3;
import kg.g3;
import kotlin.jvm.internal.l;
import lh.q;
import og.b0;
import org.iq80.snappy.SnappyFramed;
import pg.p;
import rh.m;
import sh.f2;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.VodPlayActivity;
import studio.scillarium.ottnavigator.f.RunnableC0351f;
import studio.scillarium.ottnavigator.f.g;
import studio.scillarium.ottnavigator.ui.CastProxy;
import studio.scillarium.ottnavigator.ui.views.StackedIconView;
import studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar;
import vh.j1;
import vh.m1;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class f {
    public long A;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final VodPlayActivity f33538a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public d f33539b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public a f33540c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public lh.e f33541d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public n1 f33542e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public pg.d f33543f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f33544g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f33545h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ng.f f33546i;
    public nh.e.a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f33547k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f33548l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f33549m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f33550n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f33551o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f33552p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final n f33553q = new n(new l5(this, 4));

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final n f33554r = new n(new c1(this, 3));

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f33555s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f33556t;
    public b u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f33557v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f33558w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final i f33559x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public j<String, Integer> f33560y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public Integer f33561z;

    public final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f33562a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f33563b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f33564c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f33565d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f33566e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public jh.j f33567f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public xg.b f33568g;

        public a(f fVar) {
            jh.j jVar;
            String stringExtra;
            VodPlayActivity vodPlayActivity = fVar.f33538a;
            Intent intent = vodPlayActivity.getIntent();
            jh.j jVar2 = null;
            this.f33562a = intent != null ? intent.getStringExtra("vod_title") : null;
            Intent intent2 = vodPlayActivity.getIntent();
            this.f33563b = intent2 != null ? intent2.getStringExtra("vod_url") : null;
            Intent intent3 = vodPlayActivity.getIntent();
            this.f33564c = intent3 != null ? intent3.getStringExtra("vod_ua") : null;
            Intent intent4 = vodPlayActivity.getIntent();
            this.f33565d = intent4 != null ? intent4.getStringExtra("vod_ref") : null;
            Intent intent5 = vodPlayActivity.getIntent();
            final String str = (intent5 == null || (stringExtra = intent5.getStringExtra("vod_name")) == null) ? "" : stringExtra;
            Intent intent6 = vodPlayActivity.getIntent();
            final Integer numValueOf = intent6 != null ? Integer.valueOf(intent6.getIntExtra("vod_season", 0)) : null;
            Intent intent7 = vodPlayActivity.getIntent();
            final Integer numValueOf2 = intent7 != null ? Integer.valueOf(intent7.getIntExtra("vod_ep", 0)) : null;
            Intent intent8 = vodPlayActivity.getIntent();
            final Integer numValueOf3 = intent8 != null ? Integer.valueOf(intent8.getIntExtra("vod_part", 0)) : null;
            Intent intent9 = vodPlayActivity.getIntent();
            final String stringExtra2 = intent9 != null ? intent9.getStringExtra("vod_ep_name") : null;
            e2 e2Var = e2.f761a;
            e2Var.getClass();
            WeakReference<jh.j> weakReference = e2.f768h.f747h;
            if (weakReference != null && (jVar = weakReference.get()) != null) {
                int i10 = jVar.f25967c.j;
                if (numValueOf != null && i10 == numValueOf.intValue()) {
                    int i11 = jVar.f25967c.f22877k;
                    if (numValueOf2 != null && i11 == numValueOf2.intValue() && l.a(jVar.f25967c.f22868a, str) && l.a(jVar.f25967c.f22878l, stringExtra2)) {
                        int i12 = jVar.f25967c.f22879m;
                        if (numValueOf3 != null && i12 == numValueOf3.intValue()) {
                            jVar2 = jVar;
                        }
                    }
                }
            }
            this.f33567f = jVar2;
            if (jVar2 == null) {
                e2.f(e2Var, new pc.a() { // from class: jg.m1
                    @Override // pc.a
                    public final Object invoke() {
                        cc.n nVar = ag.g0.f588c;
                        e2.f761a.getClass();
                        d5.q(e2.f768h, true, new n1(this.f25725a, str, numValueOf, numValueOf2, stringExtra2, numValueOf3));
                        return cc.r.f5602a;
                    }
                });
            }
        }
    }

    public final class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            f fVar = f.this;
            try {
                a aVar = fVar.f33540c;
                if (aVar == null) {
                    aVar = null;
                }
                xg.b bVar = aVar.f33568g;
                if (bVar == null) {
                    fVar.u = null;
                    return;
                }
                ArrayList arrayListA = bVar.a(fVar.c());
                if (arrayListA == null || arrayListA.isEmpty()) {
                    d dVar = fVar.f33539b;
                    if (dVar == null) {
                        dVar = null;
                    }
                    dVar.f33574c.setCues(new ArrayList());
                } else {
                    ArrayList arrayList = new ArrayList();
                    int size = arrayListA.size();
                    int i10 = 0;
                    while (i10 < size) {
                        Object obj = arrayListA.get(i10);
                        i10++;
                        xg.e eVar = (xg.e) obj;
                        r6.a.C0327a c0327a = new r6.a.C0327a();
                        c0327a.f32063a = eVar.f36899a;
                        Integer num = eVar.f36903e;
                        if (num != null) {
                            c0327a.f32067e = num.intValue();
                            c0327a.f32068f = 1;
                        } else {
                            c0327a.f32067e = eVar.f36900b;
                            c0327a.f32068f = 0;
                        }
                        c0327a.f32070h = eVar.f36901c;
                        int i11 = eVar.f36902d;
                        if (i11 == 8388611) {
                            c0327a.f32071i = 0;
                            c0327a.f32065c = Layout.Alignment.ALIGN_NORMAL;
                        } else if (i11 != 8388613) {
                            c0327a.f32071i = 1;
                            c0327a.f32065c = Layout.Alignment.ALIGN_CENTER;
                        } else {
                            c0327a.f32071i = 2;
                            c0327a.f32065c = Layout.Alignment.ALIGN_OPPOSITE;
                        }
                        arrayList.add(c0327a.a());
                    }
                    d dVar2 = fVar.f33539b;
                    if (dVar2 == null) {
                        dVar2 = null;
                    }
                    dVar2.f33574c.setCues(arrayList);
                }
                lh.e eVar2 = fVar.f33541d;
                if (eVar2 == null) {
                    eVar2 = null;
                }
                eVar2.postDelayed(this, 333L);
            } catch (Exception e10) {
                g0.b(e10, null);
                lh.e eVar3 = fVar.f33541d;
                (eVar3 != null ? eVar3 : null).postDelayed(this, 333L);
            }
        }
    }

    public final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f33570a;

        public c() {
        }

        /* JADX WARN: Code duplicated, block: B:51:0x00b1 A[Catch: Exception -> 0x002c, TryCatch #0 {Exception -> 0x002c, blocks: (B:3:0x0003, B:5:0x0009, B:9:0x000f, B:13:0x001e, B:16:0x002f, B:20:0x0037, B:22:0x003f, B:24:0x0053, B:28:0x005b, B:30:0x0063, B:34:0x006b, B:35:0x0072, B:37:0x0079, B:39:0x0080, B:41:0x0086, B:43:0x008c, B:45:0x00a1, B:48:0x00a7, B:50:0x00af, B:52:0x00b5, B:56:0x00bd, B:58:0x00c1, B:63:0x00cd, B:93:0x017e, B:95:0x0184, B:66:0x00dc, B:68:0x00e2, B:70:0x00e6, B:72:0x00ff, B:74:0x0103, B:77:0x010e, B:86:0x0124, B:88:0x012e, B:92:0x0173, B:84:0x011d, B:51:0x00b1, B:96:0x01a1, B:98:0x01a7, B:101:0x01b5, B:103:0x01cd, B:105:0x01d5, B:109:0x01dd, B:111:0x01e5, B:115:0x01ed, B:117:0x01f7, B:119:0x0214, B:118:0x0205, B:120:0x0217, B:124:0x021f, B:126:0x0223, B:128:0x0227, B:131:0x0233, B:132:0x0237, B:134:0x023b, B:137:0x0240, B:141:0x024b, B:99:0x01ac), top: B:150:0x0003 }] */
        @Override // java.lang.Runnable
        public final void run() {
            String strF;
            n1 n1Var;
            double d10;
            String strD;
            Integer numValueOf;
            Format format;
            try {
                f fVar = f.this;
                if (!fVar.f33545h) {
                    d dVar = fVar.f33539b;
                    if (dVar == null) {
                        dVar = null;
                    }
                    FluidSlider fluidSlider = dVar.f33577f;
                    float fC = fVar.c();
                    a aVar = f.this.f33540c;
                    if (aVar == null) {
                        aVar = null;
                    }
                    fluidSlider.setPosition(fC / Math.max(1L, aVar.f33566e));
                }
                d dVar2 = f.this.f33539b;
                if (dVar2 == null) {
                    dVar2 = null;
                }
                if (dVar2.f33575d.getVisibility() == 0) {
                    n nVar = g0.f588c;
                    if (f.this.f33544g + ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT < System.currentTimeMillis() + g0.f586a) {
                        d dVar3 = f.this.f33539b;
                        if (dVar3 == null) {
                            dVar3 = null;
                        }
                        if (dVar3.f33578g.getVisibility() != 0) {
                            d dVar4 = f.this.f33539b;
                            if (dVar4 == null) {
                                dVar4 = null;
                            }
                            dVar4.f33575d.setVisibility(8);
                        }
                    }
                }
                n1 n1Var2 = f.this.f33542e;
                if (n1Var2 != null && n1Var2.k() == 3 && (n1Var = f.this.f33542e) != null && n1Var.B()) {
                    this.f33570a++;
                    f fVar2 = f.this;
                    List<Integer> list = nh.e.f29112a;
                    VodPlayActivity vodPlayActivity = fVar2.f33538a;
                    nh.e.a aVar2 = fVar2.j;
                    int i10 = fVar2.f33551o;
                    int i11 = fVar2.f33552p;
                    n1 n1Var3 = fVar2.f33542e;
                    Format format2 = n1Var3 != null ? n1Var3.f5164s : null;
                    if (format2 != null) {
                        float f10 = format2.f9432s;
                        if (f10 > 1.0f) {
                            d10 = f10;
                        } else {
                            n nVar2 = p.f31064a;
                            d10 = p.f31066c;
                        }
                    } else {
                        n nVar3 = p.f31064a;
                        d10 = p.f31066c;
                    }
                    a aVar3 = f.this.f33540c;
                    if (aVar3 == null) {
                        aVar3 = null;
                    }
                    jh.j jVar = aVar3.f33567f;
                    if (jVar == null || (strD = jVar.d()) == null) {
                        strD = "";
                    }
                    fVar2.j = nh.e.c(vodPlayActivity, aVar2, i10, i11, d10, strD);
                    int i12 = this.f33570a;
                    int i13 = 2;
                    if (i12 % 60 == 0 || i12 == 1) {
                        f fVar3 = f.this;
                        n1 n1Var4 = fVar3.f33542e;
                        Format format3 = n1Var4 != null ? n1Var4.f5164s : null;
                        j jVar2 = new j(Integer.valueOf(fVar3.f33547k), Integer.valueOf(f.this.f33548l));
                        n1 n1Var5 = f.this.f33542e;
                        Integer numValueOf2 = (n1Var5 == null || (format = n1Var5.f5165t) == null) ? null : Integer.valueOf(format.f9437y);
                        if (format3 != null) {
                            int i14 = format3.f9422h;
                            numValueOf = Integer.valueOf(i14);
                            if (i14 <= 0) {
                                numValueOf = null;
                            }
                            if (numValueOf == null) {
                                n nVar4 = p.f31064a;
                                numValueOf = p.f31067d;
                            }
                        } else {
                            n nVar5 = p.f31064a;
                            numValueOf = p.f31067d;
                        }
                        Integer num = numValueOf;
                        Double dValueOf = format3 != null ? Double.valueOf(format3.f9432s) : null;
                        f fVar4 = f.this;
                        int size = pg.e.b(fVar4.f33542e, fVar4.f33543f, 2).size();
                        f fVar5 = f.this;
                        int size2 = pg.e.b(fVar5.f33542e, fVar5.f33543f, 1).size();
                        f fVar6 = f.this;
                        qg.a aVar4 = new qg.a(jVar2, num, dValueOf, numValueOf2, Integer.valueOf(size2), Integer.valueOf(size), Integer.valueOf(pg.e.b(fVar6.f33542e, fVar6.f33543f, 3).size()), 896);
                        f fVar7 = f.this;
                        d dVar5 = fVar7.f33539b;
                        if (dVar5 == null) {
                            dVar5 = null;
                        }
                        dVar5.j.setText(aVar4.a(fVar7.f33538a));
                    }
                    if (this.f33570a % 60 == 0) {
                        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                        d1.b(new jg.f(f.this, i13));
                        b0.a(ah.a.f(207962316472320L, k.f36809a), new Object[0]);
                    }
                }
                Integer num2 = f.this.f33561z;
                int iIntValue = num2 != null ? num2.intValue() : (int) g3.f26688i1.t(true);
                if (iIntValue > 0) {
                    n nVar6 = g0.f588c;
                    if ((((long) iIntValue) * 60000) + f.this.A < System.currentTimeMillis() + g0.f586a) {
                        f.this.f33538a.finish();
                        return;
                    }
                }
                d dVar6 = f.this.f33539b;
                if (dVar6 == null) {
                    dVar6 = null;
                }
                if (dVar6.f33579h.getVisibility() == 0) {
                    d dVar7 = f.this.f33539b;
                    if (dVar7 == null) {
                        dVar7 = null;
                    }
                    TextView textView = dVar7.f33579h;
                    if (g3.f26742r3.l(true)) {
                        n nVar7 = g0.f588c;
                        strF = j1.e(System.currentTimeMillis() + g0.f586a);
                    } else {
                        n nVar8 = g0.f588c;
                        strF = j1.f(System.currentTimeMillis() + g0.f586a, j1.f35898a);
                    }
                    textView.setText(strF);
                }
                f fVar8 = f.this;
                a aVar5 = fVar8.f33540c;
                if (aVar5 == null) {
                    aVar5 = null;
                }
                if (aVar5.f33568g == null) {
                    b bVar = fVar8.u;
                    if (bVar != null) {
                        lh.e eVar = fVar8.f33541d;
                        if (eVar == null) {
                            eVar = null;
                        }
                        eVar.removeCallbacks(bVar);
                        fVar8.u = null;
                        d dVar8 = fVar8.f33539b;
                        if (dVar8 == null) {
                            dVar8 = null;
                        }
                        dVar8.f33574c.setCues(new ArrayList());
                    }
                } else if (fVar8.u == null) {
                    b bVar2 = fVar8.new b();
                    fVar8.u = bVar2;
                    lh.e eVar2 = fVar8.f33541d;
                    if (eVar2 == null) {
                        eVar2 = null;
                    }
                    eVar2.post(bVar2);
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
            lh.e eVar3 = f.this.f33541d;
            (eVar3 != null ? eVar3 : null).postDelayed(this, 1000L);
        }
    }

    public final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final FrameLayout f33572a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final SurfaceView f33573b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final SubtitleView f33574c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final View f33575d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final TextView f33576e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final FluidSlider f33577f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final RecyclerView f33578g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final TextView f33579h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final FrameLayout f33580i;
        public final TextView j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final VerticalSeekBar f33581k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final VerticalSeekBar f33582l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final View f33583m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final boolean f33584n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public final AtomicInteger f33585o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public final AtomicInteger f33586p;

        public static final /* synthetic */ class a extends kotlin.jvm.internal.k implements pc.l<e3, Boolean> {
            @Override // pc.l
            public final Object invoke(Object obj) {
                return Boolean.valueOf(((f) this.receiver).d((e3) obj));
            }
        }

        public static final class b implements Animation.AnimationListener {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ AtomicInteger f33588a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ int f33589b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ VerticalSeekBar f33590c;

            public b(AtomicInteger atomicInteger, int i10, VerticalSeekBar verticalSeekBar) {
                this.f33588a = atomicInteger;
                this.f33589b = i10;
                this.f33590c = verticalSeekBar;
            }

            @Override // android.view.animation.Animation.AnimationListener
            public final void onAnimationEnd(Animation animation) {
                if (this.f33588a.get() == this.f33589b) {
                    this.f33590c.setAlpha(0.0f);
                }
            }

            @Override // android.view.animation.Animation.AnimationListener
            public final void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public final void onAnimationStart(Animation animation) {
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        public d() {
            int i10;
            int streamMaxVolume;
            VodPlayActivity vodPlayActivity = f.this.f33538a;
            FrameLayout frameLayout = (FrameLayout) vodPlayActivity.findViewById(R.id.vod_play_holder);
            this.f33572a = frameLayout;
            this.f33573b = (SurfaceView) vodPlayActivity.findViewById(R.id.vod_play_surface);
            SubtitleView subtitleView = (SubtitleView) vodPlayActivity.findViewById(R.id.vod_play_subtitles);
            this.f33574c = subtitleView;
            this.f33575d = vodPlayActivity.findViewById(R.id.vod_play_hud_layer);
            TextView textView = (TextView) vodPlayActivity.findViewById(R.id.vod_play_title);
            this.f33576e = textView;
            FluidSlider fluidSlider = (FluidSlider) vodPlayActivity.findViewById(R.id.vod_play_seek_bar);
            this.f33577f = fluidSlider;
            this.f33578g = (RecyclerView) vodPlayActivity.findViewById(R.id.vod_play_menu);
            CastProxy castProxy = (CastProxy) vodPlayActivity.findViewById(R.id.btn_send_chrome_cast);
            TextView textView2 = (TextView) vodPlayActivity.findViewById(R.id.current_time_overlay);
            this.f33579h = textView2;
            this.f33580i = (FrameLayout) vodPlayActivity.findViewById(R.id.screen_top_layer);
            TextView textView3 = (TextView) vodPlayActivity.findViewById(R.id.stream_quality_text);
            this.j = textView3;
            VerticalSeekBar verticalSeekBar = (VerticalSeekBar) vodPlayActivity.findViewById(R.id.seek_bar_brightness);
            this.f33581k = verticalSeekBar;
            VerticalSeekBar verticalSeekBar2 = (VerticalSeekBar) vodPlayActivity.findViewById(R.id.seek_bar_volume);
            this.f33582l = verticalSeekBar2;
            StackedIconView stackedIconView = new StackedIconView(vodPlayActivity, null, 6);
            boolean z10 = m1.f35931a;
            stackedIconView.setItemSizePx(m1.m(32));
            stackedIconView.setItemPaddingPx(m1.m(2));
            stackedIconView.setAlpha(0.6f);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
            layoutParams.gravity = 8388659;
            frameLayout.addView(stackedIconView, layoutParams);
            int i11 = 2;
            this.f33583m = StackedIconView.a(stackedIconView, "lock", 831, null, null, 24);
            int i12 = 1;
            boolean zL = g3.f26746s1.l(true);
            this.f33584n = zL;
            this.f33585o = new AtomicInteger(1);
            this.f33586p = new AtomicInteger(1);
            a aVar = f.this.f33540c;
            textView.setText((aVar == null ? null : aVar).f33562a);
            textView3.setText("");
            verticalSeekBar.setAlpha(0.0f);
            verticalSeekBar.setMax(SnappyFramed.STREAM_IDENTIFIER_FLAG);
            Integer num = vh.k.f35911a;
            try {
                i10 = Settings.System.getInt(studio.scillarium.ottnavigator.b.f33462g.getContentResolver(), "screen_brightness");
            } catch (Exception unused) {
                i10 = 0;
            }
            verticalSeekBar.setProgress(i10);
            verticalSeekBar.setListener(new VerticalSeekBar.a() { // from class: jg.o1
                @Override // studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar.a
                public final void onProgress(int i13) {
                    int iMax = Math.max(20, Math.min(i13, SnappyFramed.STREAM_IDENTIFIER_FLAG));
                    studio.scillarium.ottnavigator.f.d dVar = this.f25745a;
                    studio.scillarium.ottnavigator.f.d.a(dVar.f33581k, dVar.f33586p);
                    VodPlayActivity vodPlayActivity2 = fVar.f33538a;
                    WindowManager.LayoutParams attributes = vodPlayActivity2.getWindow().getAttributes();
                    float f10 = iMax / SnappyFramed.STREAM_IDENTIFIER_FLAG;
                    attributes.screenBrightness = f10;
                    lh.q.f27956c = Float.valueOf(f10);
                    vodPlayActivity2.getWindow().setAttributes(attributes);
                }
            });
            verticalSeekBar.setAlpha(0.0f);
            int i13 = 3;
            if (zL) {
                e2.f761a.getClass();
                e2.f764d.getClass();
                verticalSeekBar2.setProgress(p2.g());
                streamMaxVolume = 100;
            } else {
                AudioManager audioManager = (AudioManager) vodPlayActivity.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
                e2.f(e2.f761a, new b1(i12, audioManager, this));
                streamMaxVolume = audioManager.getStreamMaxVolume(3);
            }
            verticalSeekBar2.setMax(streamMaxVolume);
            verticalSeekBar2.setListener(new VerticalSeekBar.a() { // from class: jg.p1
                @Override // studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar.a
                public final void onProgress(int i14) {
                    studio.scillarium.ottnavigator.f.d dVar = this.f25752a;
                    boolean z11 = dVar.f33584n;
                    studio.scillarium.ottnavigator.f fVar = fVar;
                    if (z11) {
                        int iMax = Math.max(0, Math.min(100, i14));
                        e2.f761a.getClass();
                        p2 p2Var = e2.f764d;
                        Integer numValueOf = Integer.valueOf(iMax);
                        p2Var.getClass();
                        cg.k.l(am.f13885be, numValueOf.toString());
                        c5.n1 n1Var = fVar.f33542e;
                        if (n1Var != null) {
                            n1Var.g0(iMax / 100.0f);
                        }
                    } else {
                        try {
                            AudioManager audioManager2 = (AudioManager) fVar.f33538a.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
                            audioManager2.setStreamVolume(3, Math.max(0, Math.min(i14, audioManager2.getStreamMaxVolume(3))), 0);
                        } catch (SecurityException unused2) {
                        }
                    }
                    studio.scillarium.ottnavigator.f.d.a(dVar.f33582l, dVar.f33585o);
                }
            });
            fluidSlider.setFocusable(false);
            fluidSlider.setPositionListener(new hh.p(i11, f.this, this));
            fluidSlider.setBeginTrackingListener(new gh.k(f.this, i11));
            fluidSlider.setEndTrackingListener(new v(i13, f.this, this));
            int i14 = rh.k.f32219a;
            vodPlayActivity.findViewById(R.id.click_catcher).setOnTouchListener(new com.unity3d.ads.adplayer.a(rh.k.a(vodPlayActivity, new eg.a(f.this, i11), new a(1, f.this, f.class, "processAction", "processAction(Lstudio/scillarium/ottnavigator/config/PlayAction;)Z", 0), new u1(f.this, i13), new y0(f.this, 4), null, null, 96), 1));
            g3 g3Var = g3.f26736q3;
            g3Var.getClass();
            g3.f26686i.getClass();
            j jVar = (j) ((Map) g3.f26726p.getValue()).get(g3Var.y(true));
            int iIntValue = jVar != null ? ((Number) jVar.f5588a).intValue() : 0;
            m.b(textView2, iIntValue);
            if ((iIntValue == 0 ? null : Integer.valueOf(iIntValue)) != null) {
                textView2.setVisibility(0);
            }
            n nVar = vh.p.f35950a;
            if (!vh.p.k() && m1.p(null)) {
                og.j.b(vodPlayActivity, castProxy);
            } else if (castProxy != null) {
                castProxy.setVisibility(8);
            }
            sg.a.a(vodPlayActivity, subtitleView);
        }

        public static void a(VerticalSeekBar verticalSeekBar, AtomicInteger atomicInteger) {
            int iIncrementAndGet = atomicInteger.incrementAndGet();
            verticalSeekBar.clearAnimation();
            verticalSeekBar.setAlpha(1.0f);
            AlphaAnimation alphaAnimation = new AlphaAnimation(1.0f, 0.0f);
            alphaAnimation.setDuration(1000L);
            alphaAnimation.setAnimationListener(new b(atomicInteger, iIncrementAndGet, verticalSeekBar));
            verticalSeekBar.startAnimation(alphaAnimation);
        }
    }

    public static final class e implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f33592b;

        public e(int i10) {
            this.f33592b = i10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                n1 n1Var = f.this.f33542e;
                if (n1Var != null) {
                    n1Var.s(((long) (this.f33592b - 1)) * 1000);
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    /* JADX INFO: renamed from: studio.scillarium.ottnavigator.f$f, reason: collision with other inner class name */
    public static final class RunnableC0351f implements Runnable {
        public RunnableC0351f() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                f.this.f33538a.finish();
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class g implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ jh.j f33595b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f33596c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ boolean f33597d;

        public g(jh.j jVar, String str, boolean z10) {
            this.f33595b = jVar;
            this.f33596c = str;
            this.f33597d = z10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            f fVar = f.this;
            try {
                a aVar = fVar.f33540c;
                if (aVar == null) {
                    aVar = null;
                }
                jh.j jVar = this.f33595b;
                String str = this.f33596c;
                aVar.getClass();
                aVar.f33562a = jVar.f25967c.e();
                aVar.f33563b = str;
                aVar.f33566e = 0L;
                aVar.f33567f = jVar;
                aVar.f33568g = null;
                d dVar = fVar.f33539b;
                if (dVar == null) {
                    dVar = null;
                }
                TextView textView = dVar.f33576e;
                a aVar2 = f.this.f33540c;
                if (aVar2 == null) {
                    aVar2 = null;
                }
                textView.setText(aVar2.f33562a);
                dVar.j.setText("");
                fVar.j(this.f33597d);
                fVar.g(false);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public f(VodPlayActivity vodPlayActivity) {
        this.f33538a = vodPlayActivity;
        g3.a aVar = g3.f26686i;
        String strY = g3.f26679g3.y(true);
        aVar.getClass();
        this.f33555s = g3.a.l(strY);
        this.f33559x = new i(vodPlayActivity, this);
        n nVar = g0.f588c;
        this.A = System.currentTimeMillis() + g0.f586a;
    }

    public static void e(f fVar) {
        int iC;
        a aVar = fVar.f33540c;
        if (aVar == null) {
            aVar = null;
        }
        jh.j jVar = aVar.f33567f;
        if (jVar != null && (iC = (int) (fVar.c() / 1000)) >= 30) {
            k5.d(jVar, null, null, Integer.valueOf(iC), 6);
        }
    }

    public final boolean a(int i10) {
        try {
            if (!g3.f26746s1.l(true)) {
                AudioManager audioManager = (AudioManager) this.f33538a.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
                if (audioManager.isVolumeFixed()) {
                    return false;
                }
                audioManager.adjustStreamVolume(3, i10, 0);
                return true;
            }
            e2.f761a.getClass();
            e2.f764d.getClass();
            int iG = p2.g();
            int iMax = Math.max(0, Math.min(100, i10 > 0 ? iG + 2 : iG - 2));
            cg.k.l(am.f13885be, Integer.valueOf(iMax).toString());
            n1 n1Var = this.f33542e;
            if (n1Var != null) {
                n1Var.g0(iMax / 100.0f);
            }
            return true;
        } catch (SecurityException unused) {
        }
    }

    public final void b() {
        int i10 = this.f33547k;
        int i11 = this.f33548l;
        int i12 = this.f33551o;
        int i13 = this.f33552p;
        double d10 = ((double) (this.f33549m * i12)) / ((double) (this.f33550n * i13));
        double dDoubleValue = ((Number) this.f33553q.getValue()).doubleValue();
        double dDoubleValue2 = ((Number) this.f33554r.getValue()).doubleValue();
        int i14 = this.f33555s;
        d dVar = this.f33539b;
        SurfaceView surfaceView = (dVar != null ? dVar : null).f33573b;
        if (dVar == null) {
            dVar = null;
        }
        m.a(i10, i11, i12, i13, d10, dDoubleValue, dDoubleValue2, i14, null, surfaceView, dVar.f33572a);
    }

    public final long c() {
        n1 n1Var = this.f33542e;
        long currentPosition = n1Var != null ? n1Var.getCurrentPosition() : 0L;
        n1 n1Var2 = this.f33542e;
        q1 q1VarT = n1Var2 != null ? n1Var2.t() : null;
        if (q1VarT == null || q1VarT.p() || q1VarT.h() != 1) {
            return currentPosition;
        }
        q1.b bVar = new q1.b();
        n1 n1Var3 = this.f33542e;
        long jC = c5.f.c(q1VarT.f(n1Var3 != null ? n1Var3.F() : 0, bVar, false).f5218e);
        return jC != 0 ? currentPosition - jC : currentPosition;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0, types: [pc.a] */
    /* JADX WARN: Type inference failed for: r4v2 */
    public final boolean d(e3 e3Var) {
        String strC;
        String strC2;
        final int i10 = 0;
        if (e3Var != e3.f26561h) {
            boolean z10 = e3Var.f26593c;
            VodPlayActivity vodPlayActivity = this.f33538a;
            boolean z11 = true;
            d dVar = 0;
            if (z10) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                    e2.f761a.getClass();
                    if (!e2.f763c) {
                        boolean z12 = m1.f35931a;
                        m1.B(vodPlayActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium), null);
                        return true;
                    }
                }
                return true;
            }
            if (this.f33557v && e3Var != e3.W) {
                boolean z13 = m1.f35931a;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                m1.B(vodPlayActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.screen_is_locked), null);
                return true;
            }
            n nVar = g0.f588c;
            this.A = System.currentTimeMillis() + g0.f586a;
            int iOrdinal = e3Var.ordinal();
            int i11 = 6;
            if (iOrdinal == 6) {
                uc.f fVar = new uc.f(1, 8, 1);
                int i12 = this.f33555s + 1;
                this.f33555s = (1 > i12 || i12 > fVar.f34757b) ? 1 : i12;
                b();
                r rVar = r.f5602a;
            } else if (iOrdinal != 7) {
                int i13 = 4;
                int i14 = 3;
                int i15 = 2;
                if (iOrdinal == 31) {
                    g(false);
                    d dVar2 = this.f33539b;
                    i.g gVar = new i.g(vodPlayActivity, (dVar2 != null ? dVar2 : null).f33578g);
                    if (dVar2 == null) {
                        dVar2 = null;
                    }
                    mh.p<i.d> pVar = new mh.p(dVar2.f33578g, gVar, null, null, null, null, null, 0, 0, 1916);
                    gVar.f33623b = pVar;
                    final i iVar = this.f33559x;
                    iVar.getClass();
                    final int i16 = 1;
                    final int i17 = 1;
                    List listAsList = Arrays.asList(new i.f(new f0(iVar, i11), new bg.c(i13), new pc.a() { // from class: jg.r1
                        @Override // pc.a
                        public final Object invoke() {
                            switch (i16) {
                                case 0:
                                    studio.scillarium.ottnavigator.f.a aVar = iVar.f33616b.f33540c;
                                    if (aVar == null) {
                                        aVar = null;
                                    }
                                    jh.j jVar = aVar.f33567f;
                                    return Boolean.valueOf((jVar != null ? jVar.f25967c : null) != null);
                                default:
                                    c5.n1 n1Var = iVar.f33616b.f33542e;
                                    return Boolean.valueOf((n1Var == null || n1Var.B()) ? false : true);
                            }
                        }
                    }, null, new pc.a() { // from class: jg.s1
                        @Override // pc.a
                        public final Object invoke() {
                            switch (i16) {
                                case 0:
                                    studio.scillarium.ottnavigator.i iVar2 = iVar;
                                    studio.scillarium.ottnavigator.f.a aVar = iVar2.f33616b.f33540c;
                                    jh.j jVar = (aVar != null ? aVar : null).f33567f;
                                    if (aVar == null) {
                                        aVar = null;
                                    }
                                    jh.j jVar2 = aVar.f33567f;
                                    new sh.n(jVar, jVar2 != null ? jVar2.f25967c : null, false).m(iVar2.f33615a);
                                    break;
                                default:
                                    c5.n1 n1Var = iVar.f33616b.f33542e;
                                    if (n1Var != null) {
                                        n1Var.m(!n1Var.B());
                                    }
                                    break;
                            }
                            return cc.r.f5602a;
                        }
                    }, 18), new i.c(new q0(i11), new a3(i11), null, null, new ah.q1(iVar, i16), 26), new i.C0353i(new s(i11), new r1(i11), null, null, new m2(iVar, i13), 26), new i.j(new eg.a(iVar, i14), new d0(i11), new fh.e(i14), null, new pc.a() { // from class: jg.u1
                        @Override // pc.a
                        public final Object invoke() {
                            int i18 = i17;
                            studio.scillarium.ottnavigator.i iVar2 = iVar;
                            switch (i18) {
                                case 0:
                                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                                    sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_playback_parameters_title), (pc.a) null, 6);
                                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_playback_parameters_speed), null, null, false, true, null, 1220, null, null, null, null, false, null, null, false, new l5(iVar2, 5), 65454);
                                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hud_short_bright), null, null, false, true, null, 222, null, null, null, null, false, null, null, false, new ah.a1(iVar2, 5), 65454);
                                    Semaphore semaphore = vh.h0.f35876a;
                                    vh.h0.e(hVar, iVar2.f33615a, new r2(iVar2, 3), new ah.c1(iVar2, 4));
                                    if (xg.d.b()) {
                                        studio.scillarium.ottnavigator.f.a aVar = iVar2.f33616b.f33540c;
                                        if (aVar == null) {
                                            aVar = null;
                                        }
                                        if (aVar.f33567f != null) {
                                            sh.h.d(hVar, "OpenSubtitles", null, null, false, true, null, 473, null, null, null, null, false, null, null, false, new ah.d0(iVar2, 4), 65454);
                                        }
                                    }
                                    hVar.g(iVar2.f33615a);
                                    break;
                                default:
                                    studio.scillarium.ottnavigator.f fVar2 = iVar2.f33616b;
                                    int i19 = fVar2.f33555s + 1;
                                    fVar2.f33555s = i19 <= 8 ? i19 : 1;
                                    fVar2.b();
                                    break;
                            }
                            return cc.r.f5602a;
                        }
                    }, 18), new i.e(new w(4), new d0(5), null, null, new pc.a() { // from class: jg.u1
                        @Override // pc.a
                        public final Object invoke() {
                            int i18 = i10;
                            studio.scillarium.ottnavigator.i iVar2 = iVar;
                            switch (i18) {
                                case 0:
                                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                                    sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_playback_parameters_title), (pc.a) null, 6);
                                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_playback_parameters_speed), null, null, false, true, null, 1220, null, null, null, null, false, null, null, false, new l5(iVar2, 5), 65454);
                                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hud_short_bright), null, null, false, true, null, 222, null, null, null, null, false, null, null, false, new ah.a1(iVar2, 5), 65454);
                                    Semaphore semaphore = vh.h0.f35876a;
                                    vh.h0.e(hVar, iVar2.f33615a, new r2(iVar2, 3), new ah.c1(iVar2, 4));
                                    if (xg.d.b()) {
                                        studio.scillarium.ottnavigator.f.a aVar = iVar2.f33616b.f33540c;
                                        if (aVar == null) {
                                            aVar = null;
                                        }
                                        if (aVar.f33567f != null) {
                                            sh.h.d(hVar, "OpenSubtitles", null, null, false, true, null, 473, null, null, null, null, false, null, null, false, new ah.d0(iVar2, 4), 65454);
                                        }
                                    }
                                    hVar.g(iVar2.f33615a);
                                    break;
                                default:
                                    studio.scillarium.ottnavigator.f fVar2 = iVar2.f33616b;
                                    int i19 = fVar2.f33555s + 1;
                                    fVar2.f33555s = i19 <= 8 ? i19 : 1;
                                    fVar2.b();
                                    break;
                            }
                            return cc.r.f5602a;
                        }
                    }, 26), new i.a(new bg.b(4), new bg.c(i14), null, new pc.a() { // from class: jg.r1
                        @Override // pc.a
                        public final Object invoke() {
                            switch (i10) {
                                case 0:
                                    studio.scillarium.ottnavigator.f.a aVar = iVar.f33616b.f33540c;
                                    if (aVar == null) {
                                        aVar = null;
                                    }
                                    jh.j jVar = aVar.f33567f;
                                    return Boolean.valueOf((jVar != null ? jVar.f25967c : null) != null);
                                default:
                                    c5.n1 n1Var = iVar.f33616b.f33542e;
                                    return Boolean.valueOf((n1Var == null || n1Var.B()) ? false : true);
                            }
                        }
                    }, new pc.a() { // from class: jg.s1
                        @Override // pc.a
                        public final Object invoke() {
                            switch (i10) {
                                case 0:
                                    studio.scillarium.ottnavigator.i iVar2 = iVar;
                                    studio.scillarium.ottnavigator.f.a aVar = iVar2.f33616b.f33540c;
                                    jh.j jVar = (aVar != null ? aVar : null).f33567f;
                                    if (aVar == null) {
                                        aVar = null;
                                    }
                                    jh.j jVar2 = aVar.f33567f;
                                    new sh.n(jVar, jVar2 != null ? jVar2.f25967c : null, false).m(iVar2.f33615a);
                                    break;
                                default:
                                    c5.n1 n1Var = iVar.f33616b.f33542e;
                                    if (n1Var != null) {
                                        n1Var.m(!n1Var.B());
                                    }
                                    break;
                            }
                            return cc.r.f5602a;
                        }
                    }, 10), new i.h(new ah.l(5), new m0(8), null, new dh.i(iVar, i14), new p1(iVar, i15), 10), new i.b(new ag.d(7), new ah.l(4), null, null, new dh.h(iVar, i14), 26));
                    ArrayList arrayList = new ArrayList();
                    for (Object obj : listAsList) {
                        if (((Boolean) ((i.d) obj).f33620d.invoke()).booleanValue()) {
                            arrayList.add(obj);
                        }
                    }
                    pVar.i(arrayList);
                    d dVar3 = this.f33539b;
                    if (dVar3 == null) {
                        dVar3 = null;
                    }
                    dVar3.f33578g.setVisibility(0);
                    pVar.f(null, null);
                    d dVar4 = this.f33539b;
                    (dVar4 != null ? dVar4 : 0).f33578g.requestFocus();
                    r rVar2 = r.f5602a;
                } else if (iOrdinal == 35) {
                    n1 n1Var = this.f33542e;
                    if (n1Var != null) {
                        n1Var.m(!n1Var.B());
                        r rVar3 = r.f5602a;
                    }
                } else if (iOrdinal == 41) {
                    boolean z14 = this.f33557v;
                    this.f33557v = !z14;
                    if (!z14) {
                        boolean z15 = m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                        m1.B(vodPlayActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.screen_is_locked), null);
                    }
                    d dVar5 = this.f33539b;
                    (dVar5 != null ? dVar5 : null).f33583m.setVisibility(this.f33557v ? 0 : 8);
                    r rVar4 = r.f5602a;
                } else if (iOrdinal == 48) {
                    a aVar = this.f33540c;
                    jh.j jVar = (aVar != null ? aVar : null).f33567f;
                    if (jVar != null) {
                        new sh.n(jVar, jVar.f25967c, kg.a.f26503k).m(vodPlayActivity);
                        r rVar5 = r.f5602a;
                    }
                } else if (iOrdinal == 55) {
                    f2.b(14, vodPlayActivity, null);
                    r rVar6 = r.f5602a;
                } else if (iOrdinal != 58) {
                    switch (iOrdinal) {
                        case 13:
                            i(2);
                            r rVar7 = r.f5602a;
                            break;
                        case 14:
                            i(1);
                            r rVar8 = r.f5602a;
                            break;
                        case 15:
                            i(3);
                            r rVar9 = r.f5602a;
                            break;
                        case 16:
                            boolean z16 = this.f33558w;
                            this.f33558w = !z16;
                            d dVar6 = this.f33539b;
                            (dVar6 != null ? dVar6 : null).f33574c.setVisibility(z16 ? 0 : 8);
                            r rVar10 = r.f5602a;
                            break;
                        case 17:
                            n1 n1Var2 = this.f33542e;
                            Format format = n1Var2 != null ? n1Var2.f5164s : null;
                            Format format2 = n1Var2 != null ? n1Var2.f5165t : null;
                            String str = format != null ? "Video: " + format.f9425l + ", " + format.f9430q + "×" + format.f9431r + ", " + format.f9432s + " fps" : null;
                            if (format2 != null) {
                                String str2 = format2.f9425l;
                                int i18 = format2.f9437y;
                                int i19 = format2.f9438z;
                                StringBuilder sb2 = new StringBuilder("Audio: ");
                                sb2.append(str2);
                                sb2.append(", ");
                                sb2.append(i18);
                                sb2.append("ch, ");
                                strC = a0.g.c(sb2, i19, "Hz");
                            } else {
                                strC = null;
                            }
                            ArrayList arrayListV = dc.k.v(new String[]{str, strC});
                            if (!arrayListV.isEmpty()) {
                                boolean z17 = m1.f35931a;
                                m1.B(vodPlayActivity, dc.s.h0(arrayListV, "\n", null, null, null, 62), null);
                            }
                            r rVar11 = r.f5602a;
                            break;
                        default:
                            switch (iOrdinal) {
                                case 20:
                                    new sh.b0().b(vodPlayActivity, new gh.h(this, i15));
                                    r rVar12 = r.f5602a;
                                    break;
                                case 21:
                                    this.f33546i = ng.f.a.a(this.f33546i, -1);
                                    l();
                                    g(true);
                                    f();
                                    r rVar13 = r.f5602a;
                                    break;
                                case 22:
                                    this.f33546i = ng.f.a.a(this.f33546i, 1);
                                    l();
                                    g(true);
                                    f();
                                    r rVar14 = r.f5602a;
                                    break;
                                case 23:
                                    if (a(-1)) {
                                        r rVar15 = r.f5602a;
                                    }
                                    break;
                                case 24:
                                    if (a(1)) {
                                        r rVar16 = r.f5602a;
                                    }
                                    break;
                                case 25:
                                    d dVar7 = this.f33539b;
                                    if (dVar7 == null) {
                                        dVar7 = null;
                                    }
                                    dVar7.f33582l.setAlpha(1.0f);
                                    d dVar8 = this.f33539b;
                                    if (dVar8 == null) {
                                        dVar8 = null;
                                    }
                                    dVar8.f33582l.setVisibility(0);
                                    d dVar9 = this.f33539b;
                                    (dVar9 != null ? dVar9 : null).f33582l.requestFocus();
                                    break;
                                case 26:
                                    try {
                                        int i20 = 100;
                                        if (g3.f26746s1.l(true)) {
                                            e2.f761a.getClass();
                                            e2.f764d.getClass();
                                            if (p2.g() != 0) {
                                                i20 = 0;
                                            }
                                            cg.k.l(am.f13885be, Integer.valueOf(i20).toString());
                                            n1 n1Var3 = this.f33542e;
                                            if (n1Var3 != null) {
                                                n1Var3.g0(i20 / 100.0f);
                                            }
                                        } else {
                                            AudioManager audioManager = (AudioManager) vodPlayActivity.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
                                            if (audioManager.isVolumeFixed()) {
                                                break;
                                            } else if (Build.VERSION.SDK_INT >= 23) {
                                                if (!audioManager.isStreamMute(3)) {
                                                    i20 = -100;
                                                }
                                                audioManager.adjustStreamVolume(3, i20, 0);
                                            } else {
                                                audioManager.setStreamVolume(3, audioManager.getStreamVolume(3) == 0 ? audioManager.getStreamMaxVolume(3) : 0, 0);
                                            }
                                        }
                                        r rVar17 = r.f5602a;
                                    } catch (SecurityException unused) {
                                    }
                                    break;
                                default:
                                    switch (iOrdinal) {
                                        case 37:
                                            g(false);
                                            r rVar18 = r.f5602a;
                                            break;
                                        case 38:
                                            d dVar10 = this.f33539b;
                                            if (dVar10 == null) {
                                                dVar10 = null;
                                            }
                                            dVar10.f33581k.setAlpha(1.0f);
                                            d dVar11 = this.f33539b;
                                            if (dVar11 == null) {
                                                dVar11 = null;
                                            }
                                            dVar11.f33581k.setVisibility(0);
                                            d dVar12 = this.f33539b;
                                            (dVar12 != null ? dVar12 : null).f33581k.requestFocus();
                                            break;
                                        case 39:
                                            new sh.r2(vodPlayActivity, null, null, null, 118);
                                            break;
                                        default:
                                            switch (iOrdinal) {
                                                case 44:
                                                    d dVar13 = this.f33539b;
                                                    if (dVar13 == null) {
                                                        dVar13 = null;
                                                    }
                                                    q.d(vodPlayActivity, dVar13.f33580i, null);
                                                    r rVar19 = r.f5602a;
                                                    break;
                                                case 45:
                                                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                                                    sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.sleep_timer), (pc.a) dVar, i11);
                                                    for (Integer num : Arrays.asList(null, 10, 15, 20, 30, 45, 60, 90, 120, 150, 180, 210, Integer.valueOf(ct.f14579i), 270, 300, -1)) {
                                                        if (num == null) {
                                                            int iT = (int) g3.f26688i1.t(z11);
                                                            if (iT == -1) {
                                                                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                                                                strC2 = v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.never), ")");
                                                            } else {
                                                                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                                                                strC2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default) + " (" + iT + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.minutes) + ")";
                                                            }
                                                        } else if (num.intValue() == -1) {
                                                            studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                                                            strC2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.never);
                                                        } else {
                                                            int iIntValue = num.intValue() / 60;
                                                            studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                                                            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours);
                                                            int iIntValue2 = num.intValue() % 60;
                                                            String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.minutes);
                                                            StringBuilder sb3 = new StringBuilder();
                                                            sb3.append(iIntValue);
                                                            sb3.append(" ");
                                                            sb3.append(string);
                                                            sb3.append(", ");
                                                            sb3.append(iIntValue2);
                                                            strC2 = a0.a.c(sb3, " ", string2);
                                                        }
                                                        sh.h.d(hVar, strC2, null, null, false, false, null, null, null, null, null, Boolean.valueOf(l.a(this.f33561z, num)), false, null, null, false, new ag.a(2, this, num), 64510);
                                                        z11 = true;
                                                    }
                                                    hVar.g(vodPlayActivity);
                                                    r rVar20 = r.f5602a;
                                                    break;
                                                case 46:
                                                    vodPlayActivity.finish();
                                                    r rVar21 = r.f5602a;
                                                    break;
                                            }
                                            break;
                                    }
                                    break;
                            }
                            break;
                    }
                } else {
                    h();
                    r rVar22 = r.f5602a;
                }
            } else if (Build.VERSION.SDK_INT >= 26) {
                vodPlayActivity.p();
            } else {
                boolean z18 = m1.f35931a;
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                m1.B(vodPlayActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.err_need_newer_android), null);
                r rVar23 = r.f5602a;
            }
            if (e3Var.f26595e) {
                g(true);
                return true;
            }
            return true;
        }
        return false;
    }

    public final void f() {
        lh.e eVar = this.f33541d;
        if (eVar == null) {
            eVar = null;
        }
        eVar.postDelayed(new ab.d(this, 5), 1000L);
    }

    public final void g(boolean z10) {
        n nVar = g0.f588c;
        this.f33544g = System.currentTimeMillis() + g0.f586a;
        if (z10) {
            d dVar = this.f33539b;
            if (dVar == null) {
                dVar = null;
            }
            if (dVar.f33575d.getVisibility() == 0) {
                return;
            }
        }
        d dVar2 = this.f33539b;
        (dVar2 != null ? dVar2 : null).f33575d.setVisibility(0);
    }

    public final void h() {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_playback_parameters_speed), (pc.a) null, 6);
        for (int i10 = 0; i10 < 10; i10++) {
            final double d10 = kg.a3.f26516a[i10];
            sh.h.d(hVar, kg.a3.f26517b[i10], null, null, false, false, null, null, null, null, null, null, false, null, null, false, new pc.a() { // from class: jg.l1
                @Override // pc.a
                public final Object invoke() {
                    c5.n1 n1Var = this.f25720a.f33542e;
                    if (n1Var != null) {
                        n1Var.setPlaybackParameters(new c5.f1((float) d10));
                    }
                    return cc.r.f5602a;
                }
            }, 65534);
        }
        hVar.g(this.f33538a);
    }

    public final void i(int i10) {
        b0.k("player", "track");
        pg.d dVar = this.f33543f;
        if (dVar != null) {
            pg.e.d dVar2 = new pg.e.d(dVar, i10);
            if (dVar2.b()) {
                dVar2.a(this.f33538a, new ch.b(3));
            }
        }
    }

    public final void j(boolean z10) {
        String strA;
        String strA2;
        a aVar = this.f33540c;
        if (aVar == null) {
            aVar = null;
        }
        this.f33560y = new j(aVar.f33563b, 0);
        a aVar2 = this.f33540c;
        if (aVar2 == null) {
            aVar2 = null;
        }
        jh.j jVar = aVar2.f33567f;
        if (jVar != null) {
            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
            k5.c(null, null, jVar, 3);
            Iterator<d1.a> it = d1.f732a.iterator();
            while (it.hasNext()) {
                e2.f(e2.f761a, new c1(it.next(), jVar));
            }
            a aVar3 = this.f33540c;
            if (aVar3 == null) {
                aVar3 = null;
            }
            og.j.c(jVar, aVar3.f33563b, true);
        }
        n1 n1Var = this.f33542e;
        if (n1Var != null) {
            n nVar = p.f31064a;
            a aVar4 = this.f33540c;
            String str = (aVar4 != null ? aVar4 : null).f33563b;
            if (aVar4 == null) {
                aVar4 = null;
            }
            jh.j jVar2 = aVar4.f33567f;
            if (jVar2 == null || (strA = jVar2.a(fr.f15004a)) == null) {
                a aVar5 = this.f33540c;
                if (aVar5 == null) {
                    aVar5 = null;
                }
                strA = aVar5.f33564c;
            }
            String str2 = strA;
            a aVar6 = this.f33540c;
            if (aVar6 == null) {
                aVar6 = null;
            }
            jh.j jVar3 = aVar6.f33567f;
            if (jVar3 == null || (strA2 = jVar3.a("ref")) == null) {
                a aVar7 = this.f33540c;
                if (aVar7 == null) {
                    aVar7 = null;
                }
                strA2 = aVar7.f33565d;
            }
            String str3 = strA2;
            a aVar8 = this.f33540c;
            if (aVar8 == null) {
                aVar8 = null;
            }
            n1Var.a0(p.a(this.f33538a, str, aw.f3do, null, str2, str3, aVar8.f33567f, null, 136));
        }
        n1 n1Var2 = this.f33542e;
        if (n1Var2 != null) {
            n1Var2.j();
        }
        n1 n1Var3 = this.f33542e;
        if (n1Var3 != null) {
            n1Var3.m(true);
        }
        if (z10) {
            a aVar9 = this.f33540c;
            jh.j jVar4 = (aVar9 != null ? aVar9 : null).f33567f;
            if (jVar4 != null) {
                e2.f(e2.f761a, new b5(2, jVar4, this));
            }
        }
    }

    public final void k(final jh.j jVar, boolean z10, final boolean z11) {
        if (!z10) {
            e(this);
        }
        a aVar = this.f33540c;
        if (aVar == null) {
            aVar = null;
        }
        if (!l.a(aVar.f33567f, jVar)) {
            b0.a("vod_auto_next", new Object[0]);
        }
        e2.f(e2.f761a, new pc.a() { // from class: jg.k1
            @Override // pc.a
            public final Object invoke() {
                Integer num = -1;
                e2.f761a.getClass();
                e2.f768h.getClass();
                jh.j jVar2 = jVar;
                String strW = d5.w(jVar2);
                studio.scillarium.ottnavigator.f fVar = this;
                if (strW == null) {
                    cc.n nVar = ag.g0.f588c;
                    long jLongValue = num.longValue();
                    studio.scillarium.ottnavigator.f.RunnableC0351f runnableC0351f = fVar.new RunnableC0351f();
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(runnableC0351f);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(runnableC0351f, jLongValue);
                    }
                    return cc.r.f5602a;
                }
                cc.n nVar2 = ag.g0.f588c;
                long jLongValue2 = num.longValue();
                studio.scillarium.ottnavigator.f.g gVar = fVar.new g(jVar2, strW, z11);
                if (jLongValue2 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(gVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(gVar, jLongValue2);
                }
                return cc.r.f5602a;
            }
        });
    }

    public final void l() {
        this.f33545h = true;
        ng.f fVar = this.f33546i;
        if (fVar != null) {
            d dVar = this.f33539b;
            if (dVar == null) {
                dVar = null;
            }
            FluidSlider fluidSlider = dVar.f33577f;
            float fA = ng.g.a(fVar) + c();
            a aVar = this.f33540c;
            fluidSlider.setPosition(fA / Math.max(1L, (aVar != null ? aVar : null).f33566e));
        }
    }
}
