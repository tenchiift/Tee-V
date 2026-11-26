package studio.scillarium.ottnavigator.ui.views;

import ag.c0;
import ag.g0;
import ah.e2;
import ah.v0;
import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Paint;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.os.Handler;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.app.s;
import androidx.appcompat.widget.y;
import cc.j;
import cc.n;
import cc.r;
import com.huawei.hms.ads.jsb.constant.Constant;
import com.ramotion.fluidslider.FluidSlider;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;
import kg.f3;
import kg.g3;
import lh.b0;
import ng.e;
import ng.h;
import nh.u;
import og.a0;
import og.i0;
import og.m;
import pc.l;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.HudInfoView;
import studio.scillarium.ottnavigator.ui.views.HudInfoView.a;
import vh.j1;
import vh.m1;
import vh.p;

/* JADX INFO: loaded from: classes4.dex */
public final class HudInfoView extends FrameLayout {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final /* synthetic */ int f33703r = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextView f33704a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final View f33705b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final TextView f33706c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final TextView f33707d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LiveProgressView f33708e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final TextView f33709f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final View f33710g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f33711h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f33712i;
    public final FluidSlider j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ImageView f33713k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ImageView f33714l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f33715m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f33716n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public h f33717o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final AtomicInteger f33718p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public String f33719q;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ e f33721b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ long f33722c;

        public a(e eVar, long j) {
            this.f33721b = eVar;
            this.f33722c = j;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                HudInfoView hudInfoView = HudInfoView.this;
                e eVar = this.f33721b;
                long j = this.f33722c;
                int i10 = HudInfoView.f33703r;
                hudInfoView.e(eVar, j, false);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f33724b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f33725c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ e f33726d;

        public b(int i10, String str, e eVar) {
            this.f33724b = i10;
            this.f33725c = str;
            this.f33726d = eVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            HudInfoView hudInfoView = HudInfoView.this;
            try {
                if (hudInfoView.f33718p.get() != this.f33724b) {
                    return;
                }
                hudInfoView.f33713k.setVisibility(0);
                hudInfoView.f33714l.setVisibility(0);
                vh.e.e(hudInfoView.f33713k, hudInfoView.f33714l, Uri.parse(this.f33725c), null, new c(this.f33726d, hudInfoView), hudInfoView.new d(), 8);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class c implements l<Uri, r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ e f33727a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ HudInfoView f33728b;

        public c(e eVar, HudInfoView hudInfoView) {
            this.f33727a = eVar;
            this.f33728b = hudInfoView;
        }

        @Override // pc.l
        public final Object invoke(Object obj) {
            LinkedHashMap linkedHashMap = fh.l.f23005a;
            fh.l.f23005a.put(this.f33727a.f29043a, Boolean.FALSE);
            int i10 = HudInfoView.f33703r;
            this.f33728b.b();
            return r.f5602a;
        }
    }

    public static final class d implements l<Uri, r> {
        public d() {
        }

        @Override // pc.l
        public final Object invoke(Object obj) {
            HudInfoView.this.f33719q = ((Uri) obj).toString();
            return r.f5602a;
        }
    }

    public HudInfoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f33715m = true;
        View.inflate(context, R.layout.hud_info, this);
        TextView textView = (TextView) findViewById(R.id.hud_info_text_center);
        this.f33704a = textView;
        this.f33705b = findViewById(R.id.hud_info_bottom);
        this.f33706c = (TextView) findViewById(R.id.hud_info_text_bottom);
        this.f33707d = (TextView) findViewById(R.id.hud_info_text_part1_bottom);
        this.f33709f = (TextView) findViewById(R.id.hud_info_text_part2_bottom);
        LiveProgressView liveProgressView = (LiveProgressView) findViewById(R.id.short_hud_info_text_progress);
        this.f33708e = liveProgressView;
        boolean z10 = m1.f35931a;
        ColorDrawable colorDrawable = new ColorDrawable(m1.c(R.attr.fg_highlight, context));
        Paint paint = liveProgressView.f33742a;
        paint.setColor(colorDrawable.getColor());
        paint.setAlpha(127);
        liveProgressView.invalidate();
        this.f33710g = findViewById(R.id.hud_info_seek_block);
        this.f33711h = (TextView) findViewById(R.id.hud_info_seek_time);
        this.f33712i = (TextView) findViewById(R.id.hud_info_seek_title);
        this.j = (FluidSlider) findViewById(R.id.hud_info_seek_bar);
        this.f33713k = (ImageView) findViewById(R.id.hud_info_seek_preview1);
        this.f33714l = (ImageView) findViewById(R.id.hud_info_seek_preview2);
        if (!isInEditMode() && g3.f26665d4.l(true)) {
            textView.setBackgroundColor(0);
        }
        c();
        this.f33718p = new AtomicInteger(0);
    }

    public static boolean h() {
        n nVar = p.f35950a;
        return !p.i();
    }

    public final void a() {
        this.f33704a.setVisibility(8);
        this.f33705b.setVisibility(8);
        this.f33710g.setVisibility(8);
        this.j.setVisibility(8);
        if (this.f33716n) {
            return;
        }
        b();
    }

    public final void b() {
        ImageView imageView = this.f33713k;
        imageView.setVisibility(4);
        ImageView imageView2 = this.f33714l;
        imageView2.setVisibility(4);
        imageView.setAlpha(0.0f);
        imageView2.setAlpha(0.0f);
    }

    public final void c() {
        a();
        if (isInEditMode()) {
            return;
        }
        String strY = g3.P2.y(true);
        boolean zA = kotlin.jvm.internal.l.a(strY, Constant.MAP_KEY_TOP);
        View view = this.f33705b;
        if (zA) {
            this.f33715m = false;
            ((FrameLayout.LayoutParams) view.getLayoutParams()).gravity = 48;
        } else if (!kotlin.jvm.internal.l.a(strY, "btm")) {
            this.f33715m = true;
        } else {
            this.f33715m = false;
            ((FrameLayout.LayoutParams) view.getLayoutParams()).gravity = 80;
        }
    }

    public final void d(Integer num, String str) {
        a();
        if (this.f33715m) {
            if (num != null) {
                str = str + ": " + num + "%";
            }
            TextView textView = this.f33704a;
            textView.setText(str);
            textView.setVisibility(0);
            return;
        }
        View view = this.f33705b;
        LiveProgressView liveProgressView = this.f33708e;
        TextView textView2 = this.f33709f;
        TextView textView3 = this.f33707d;
        TextView textView4 = this.f33706c;
        if (num == null) {
            view.setVisibility(0);
            textView4.setText(str);
            textView4.setVisibility(0);
            textView3.setVisibility(8);
            textView2.setVisibility(8);
            liveProgressView.setVisibility(8);
            return;
        }
        view.setVisibility(0);
        textView4.setVisibility(8);
        textView3.setText(str);
        textView3.setVisibility(0);
        textView2.setText(String.valueOf(Math.max(0, Math.min(100, num.intValue()))));
        textView2.setVisibility(0);
        liveProgressView.a(num);
        liveProgressView.setVisibility(0);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x003e  */
    @SuppressLint({"SetTextI18n"})
    public final void e(final e eVar, final long j, boolean z10) {
        if (h()) {
            this.f33710g.setVisibility(0);
            this.j.setVisibility(0);
            if (z10 && f3.f26609e0.a()) {
                g(j, eVar);
            }
            h hVar = this.f33717o;
            if (hVar != null) {
                if (kotlin.jvm.internal.l.a(hVar.f29064a, eVar.f29043a)) {
                    long jU = hVar.u();
                    if (j > hVar.v() || jU > j) {
                        hVar = null;
                    }
                } else {
                    hVar = null;
                }
                if (hVar != null) {
                    this.f33711h.setText(s.f(j1.f(hVar.u(), j1.f35898a), " — ", j1.f(hVar.v(), j1.f35898a), "  ·  ", j1.e(j)));
                    this.f33712i.setText(hVar.r());
                    this.j.setPosition((j - hVar.u()) / hVar.p());
                    String strH = j1.h(j - hVar.u());
                    FluidSlider fluidSlider = this.j;
                    if (xc.l.w(strH, "0:", false)) {
                        strH = xc.n.c0(':', strH, strH);
                    }
                    fluidSlider.setBubbleText(strH);
                    return;
                }
            }
            this.f33711h.setText("");
            this.f33712i.setText("");
            this.j.setBubbleText("");
            g0.d(new pc.a() { // from class: rh.f
                @Override // pc.a
                public final Object invoke() {
                    int i10 = HudInfoView.f33703r;
                    e2.f761a.getClass();
                    e2.f766f.getClass();
                    long j10 = j;
                    ng.e eVar2 = eVar;
                    fg.c cVarF = v0.f(j10, eVar2);
                    ng.h hVarO = cVarF == null ? v0.o(j10, eVar2) : new ng.h(cVarF);
                    HudInfoView hudInfoView = this.f32206a;
                    hudInfoView.f33717o = hVarO;
                    cc.n nVar = g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    HudInfoView.a aVar = hudInfoView.new a(eVar2, j10);
                    if (jLongValue <= 0) {
                        ((Handler) g0.f588c.getValue()).post(aVar);
                    } else {
                        ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
                    }
                    return cc.r.f5602a;
                }
            });
        }
    }

    @SuppressLint({"SetTextI18n"})
    public final void f(u uVar, long j) {
        if (h()) {
            this.f33710g.setVisibility(0);
            this.j.setVisibility(0);
            i0.b bVar = uVar.f29211y;
            long j10 = bVar != null ? bVar.f30023a : 1L;
            n nVar = g0.f588c;
            long jCurrentTimeMillis = (System.currentTimeMillis() + g0.f586a) - j10;
            long j11 = jCurrentTimeMillis + j;
            if (f3.f26609e0.a()) {
                g(j11, uVar.f29190b);
            } else {
                b();
            }
            fg.c cVar = uVar.f29199l.f29133a;
            if (cVar != null) {
                this.f33711h.setText(s.f(j1.f(cVar.f22874g, j1.f35898a), " — ", j1.f(cVar.f22875h, j1.f35898a), "  ·  ", j1.e(j11)));
                this.f33712i.setText(cVar.e());
            } else {
                this.f33711h.setText(s.f(j1.f(jCurrentTimeMillis, j1.f35898a), " — ", j1.f(System.currentTimeMillis() + g0.f586a, j1.f35898a), "  ·  ", j1.e(j11)));
                this.f33712i.setText(uVar.f29190b.displayName());
            }
            this.j.setPosition(j / j10);
            String strE = j1.e(j11);
            FluidSlider fluidSlider = this.j;
            if (j < j10 * 0.98d) {
                strE = y.e("« ", strE);
            }
            fluidSlider.setBubbleText(strE);
        }
    }

    /* JADX WARN: Code duplicated, block: B:39:0x00ad  */
    /* JADX WARN: Multi-variable type inference failed */
    public final void g(long j, e eVar) {
        long j10;
        String scheme;
        String authority;
        String str;
        String strL;
        int size;
        LinkedHashMap linkedHashMap = fh.l.f23005a;
        int i10 = 0;
        String string = null;
        if (jg.d.f25667a) {
            int i11 = ((int) (j / 1000)) / 60;
            Iterable iterable = b0.f27903a;
            if (iterable instanceof Collection) {
                size = ((Collection) iterable).size();
            } else {
                Iterator it = iterable.iterator();
                while (((uc.e) it).f34761c) {
                    ((uc.e) it).next();
                    i10++;
                    if (i10 < 0) {
                        dc.l.M();
                        throw null;
                    }
                }
                size = i10;
            }
            string = ((Uri) b0.f27904b.invoke(Integer.valueOf(b0.f27903a.f34756a + (i11 % size)))).toString();
        } else {
            m mVarA = a0.a(eVar);
            if (mVarA == null || (strL = mVarA.l(j, eVar)) == null) {
                Object obj = fh.l.f23005a.get(eVar.f29043a);
                Boolean bool = Boolean.FALSE;
                if (!kotlin.jvm.internal.l.a(obj, bool)) {
                    n nVar = pg.p.f31064a;
                    String str2 = pg.p.f31068e;
                    j jVar = new j(null, null);
                    j jVar2 = new j(bool, null);
                    if (str2 == null) {
                        j10 = 1000;
                    } else {
                        Uri uri = Uri.parse(str2);
                        if (uri.getQueryParameter("token") == null || (scheme = uri.getScheme()) == null || (authority = uri.getAuthority()) == null || (str = (String) dc.s.e0(0, uri.getPathSegments())) == null) {
                            j10 = 1000;
                        } else {
                            String str3 = (String) dc.s.e0(1, uri.getPathSegments());
                            String str4 = (String) dc.s.e0(2, uri.getPathSegments());
                            if (str3 == null) {
                                j10 = 1000;
                            } else {
                                if (xc.l.w(str3, "dvr-", false)) {
                                    j10 = 1000;
                                } else {
                                    j10 = 1000;
                                    if (xc.l.w(str3, "archive-", false) || (xc.l.w(str3, "tracks-", false) && str4 != null && (xc.l.w(str4, "dvr-", false) || xc.l.w(str4, "archive-", false)))) {
                                    }
                                }
                                Boolean bool2 = Boolean.TRUE;
                                Set<String> queryParameterNames = uri.getQueryParameterNames();
                                int iC = dc.a0.c(dc.m.O(queryParameterNames));
                                if (iC < 16) {
                                    iC = 16;
                                }
                                LinkedHashMap linkedHashMap2 = new LinkedHashMap(iC);
                                for (Object obj2 : queryParameterNames) {
                                    String queryParameter = uri.getQueryParameter((String) obj2);
                                    if (queryParameter == null) {
                                        queryParameter = "";
                                    }
                                    linkedHashMap2.put(obj2, queryParameter);
                                }
                                jVar = new j(bool2, new fh.l.a(scheme, authority, str, linkedHashMap2));
                            }
                            jVar = jVar2;
                        }
                    }
                    Boolean bool3 = (Boolean) jVar.f5588a;
                    fh.l.a aVar = (fh.l.a) jVar.f5589b;
                    if (bool3 != null) {
                        Boolean bool4 = Boolean.FALSE;
                        if (bool3.equals(bool4)) {
                            LinkedHashMap linkedHashMap3 = fh.l.f23005a;
                            if (linkedHashMap3.get(eVar.f29043a) != null) {
                                linkedHashMap3.put(eVar.f29043a, bool4);
                            }
                        } else if (aVar != null) {
                            c0 c0VarA = c0.a.a(6, aVar.f23006a + "://" + aVar.f23007b, null);
                            c0.c(c0VarA, aVar.f23008c);
                            c0.c(c0VarA, ((int) ((j + ((long) 1500)) / j10)) + ".jpg");
                            for (Map.Entry entry : aVar.f23009d.entrySet()) {
                                c0VarA.a((String) entry.getValue(), (String) entry.getKey());
                            }
                            string = c0VarA.f570a.toString();
                        }
                    }
                }
            } else {
                string = strL;
            }
        }
        if (string == null) {
            b();
            return;
        }
        if (string.equals(this.f33719q)) {
            return;
        }
        int iIncrementAndGet = this.f33718p.incrementAndGet();
        n nVar2 = g0.f588c;
        Integer num = 100;
        long jLongValue = num.longValue();
        b bVar = new b(iIncrementAndGet, string, eVar);
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(bVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(bVar, jLongValue);
        }
    }

    public final boolean getSeekingCurrently() {
        return this.f33716n;
    }

    public final void setSeekingCurrently(boolean z10) {
        this.f33716n = z10;
    }
}
