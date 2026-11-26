package studio.scillarium.ottnavigator;

import ag.d0;
import ag.e0;
import ag.g0;
import ah.a3;
import ah.b3;
import ah.c0;
import ah.d1;
import ah.d5;
import ah.e2;
import ah.e4;
import ah.f0;
import ah.i4;
import ah.k4;
import ah.m0;
import ah.m2;
import ah.p1;
import ah.p2;
import ah.q0;
import ah.q2;
import ah.q5;
import ah.r1;
import ah.r4;
import ah.s;
import ah.s3;
import ah.u3;
import ah.v1;
import ah.v4;
import ah.w;
import ah.x0;
import ah.x1;
import ah.x3;
import ah.z;
import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.view.Display;
import android.view.DisplayCutout;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.GridLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.recyclerview.widget.RecyclerView;
import cc.n;
import cc.r;
import cg.y;
import com.applovin.sdk.AppLovinEventTypes;
import com.huawei.openalliance.ad.ppskit.am;
import fh.o;
import java.lang.ref.WeakReference;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.EnumMap;
import java.util.EnumSet;
import java.util.Iterator;
import java.util.List;
import java.util.WeakHashMap;
import java.util.concurrent.ConcurrentSkipListSet;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.Semaphore;
import jg.n0;
import jg.q;
import jg.u;
import jg.v;
import kg.f3;
import kg.g3;
import kg.v0;
import kg.x2;
import kg.z0;
import og.a0;
import og.b0;
import oh.d4;
import oh.j1;
import oh.l1;
import pc.p;
import sh.g4;
import sh.h2;
import sh.r2;
import sh.x;
import studio.scillarium.icon.IconView;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import studio.scillarium.ottnavigator.ui.views.StackedIconView;
import t0.i0;
import t0.l0;
import t0.p0;
import vh.f1;
import vh.h0;
import vh.m1;
import wc.m;

/* JADX INFO: loaded from: classes4.dex */
public final class c extends lh.b {

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public static long f33470n0;
    public static cc.j<Long, ? extends p<? super Activity, ? super c, r>> o0;
    public String V;
    public cc.j<Long, Long> W;
    public String X;
    public boolean Y;
    public lh.e Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public v f33471a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public WeakReference<l1> f33472b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public WeakReference<androidx.fragment.app.c> f33473c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public boolean f33474d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public yg.e f33475e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public d f33476f0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public mh.p<b> f33479i0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final n f33477g0 = new n(new f0(this, 5));

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final n f33478h0 = new n(new m2(this, 2));

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final EnumMap<b, pc.l<Activity, r>> f33480j0 = new EnumMap<>(b.class);

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final n f33481k0 = new n(new u3(this, 4));

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final n f33482l0 = new n(new fh.e(1));

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final String f33483m0 = "extern";

    public static final class a implements mh.b<C0349c, b> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final c f33484a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f33485b;

        public a(c cVar, Integer num) {
            int iIntValue;
            this.f33484a = cVar;
            if (num != null) {
                iIntValue = num.intValue();
            } else {
                cc.j<Long, ? extends p<? super Activity, ? super c, r>> jVar = c.o0;
                iIntValue = ((Boolean) cVar.f33481k0.getValue()).booleanValue() ? R.layout.menu_button_small_vertical : R.layout.menu_button_small;
            }
            this.f33485b = iIntValue;
        }

        @Override // mh.b
        public final void a(RecyclerView.d0 d0Var, Object obj) {
            final C0349c c0349c = (C0349c) d0Var;
            final b bVar = (b) obj;
            pc.a<Object> aVar = bVar.f33498a;
            pc.a<String> aVar2 = bVar.f33499b;
            Object objInvoke = aVar.invoke();
            if (objInvoke instanceof Integer) {
                boolean z10 = m1.f35931a;
                m1.w(c0349c.f33501b, ((Number) objInvoke).intValue());
            } else if (objInvoke instanceof gg.a) {
                c0349c.f33501b.m470setIcongaSuzFI((gg.a) objInvoke);
            }
            TextView textView = c0349c.f33502c;
            if (textView != null) {
                textView.setText((CharSequence) aVar2.invoke());
            } else {
                int i10 = Build.VERSION.SDK_INT;
                if (i10 >= 26) {
                    View view = c0349c.itemView;
                    CharSequence charSequence = (CharSequence) aVar2.invoke();
                    WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                    if (i10 >= 26) {
                        i0.g.c(view, charSequence);
                    }
                }
            }
            c0349c.itemView.setOnClickListener(new View.OnClickListener() { // from class: jg.x
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    FragmentActivity fragmentActivityD;
                    studio.scillarium.ottnavigator.c.a aVar3 = this.f25802a;
                    studio.scillarium.ottnavigator.c cVar = aVar3.f33484a;
                    j1.t tVarN = cVar.n();
                    tVarN.b();
                    if (!tVarN.f25487d.f2990d.a(androidx.lifecycle.k.b.f2960e) || (fragmentActivityD = cVar.d()) == null || fragmentActivityD.isFinishing()) {
                        return;
                    }
                    y yVar = new y(c0349c, aVar3, bVar, fragmentActivityD, 0);
                    cc.n nVar = x3.f1092a;
                    if (x3.a()) {
                        yVar.invoke();
                    } else {
                        x3.d(fragmentActivityD, 2, false, new ah.f0(new i4(yVar, 3), 2));
                    }
                }
            });
        }

        @Override // mh.b
        public final int b() {
            return this.f33485b;
        }

        @Override // mh.b
        public final RecyclerView.d0 c(View view) {
            yg.c.f37210d.getClass();
            if (yg.c.a.a().f37217b) {
                view.setBackground(cc.f.d(R.drawable.ripple_effect, this.f33484a.K()));
            }
            return new C0349c(view);
        }

        @Override // mh.b
        public final /* bridge */ /* synthetic */ void d(RecyclerView.d0 d0Var) {
        }
    }

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'd' uses external variables
    	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class b {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final b f33486d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final b f33487e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final b f33488f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static final b f33489g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final b f33490h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public static final b f33491i;
        public static final b j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public static final b f33492k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public static final b f33493l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public static final b f33494m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public static final b f33495n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public static final b f33496o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public static final /* synthetic */ b[] f33497p;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final pc.a<Object> f33498a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final pc.a<String> f33499b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f33500c;

        static {
            int i10 = 4;
            int i11 = 1;
            b bVar = new b("Search", 0, new r1(i10), new dh.c(i11));
            f33486d = bVar;
            int i12 = 5;
            b bVar2 = new b("Live", 1, new q0(i12), new a3(i12));
            f33487e = bVar2;
            int i13 = 2;
            b bVar3 = new b("TvGuide", 2, new s(i12), new fh.e(i13));
            f33488f = bVar3;
            int i14 = 3;
            b bVar4 = new b("Archive", 3, new w(3), new d0(i10));
            f33489g = bVar4;
            b bVar5 = new b("Movies", 4, new e0(i12), new z(i14));
            f33490h = bVar5;
            int i15 = 6;
            b bVar6 = new b("Series", 5, new q2(6), new x1(i10));
            f33491i = bVar6;
            b bVar7 = new b("VOD", 6, new s3(5), new ah.e(i15));
            j = bVar7;
            b bVar8 = new b("Radio", 7, new y(i14), new bg.b(i14));
            f33492k = bVar8;
            b bVar9 = new b("Custom", 8, new bg.c(i13), new dh.c(i13));
            f33493l = bVar9;
            b bVar10 = new b("QuickSwitch", 9, new bg.b(i13), new bg.c(i11));
            f33494m = bVar10;
            b bVar11 = new b("Settings", 10, new gh.j(i13), new ag.d(i15));
            f33495n = bVar11;
            b bVar12 = new b("Exit", 11, new ah.l(3), new m0(7));
            f33496o = bVar12;
            f33497p = new b[]{bVar, bVar2, bVar3, bVar4, bVar5, bVar6, bVar7, bVar8, bVar9, bVar10, bVar11, bVar12};
        }

        public b() {
            throw null;
        }

        public b(String str, int i10, pc.a aVar, pc.a aVar2) {
            super(str, i10);
            this.f33498a = aVar;
            this.f33499b = aVar2;
            this.f33500c = true;
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) f33497p.clone();
        }
    }

    /* JADX INFO: renamed from: studio.scillarium.ottnavigator.c$c, reason: collision with other inner class name */
    public static final class C0349c extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final IconView f33501b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f33502c;

        public C0349c(View view) {
            super(view);
            this.f33501b = (IconView) view.findViewById(R.id.menu_button_icon);
            this.f33502c = (TextView) view.findViewById(R.id.menu_button_title);
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final View f33503a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final TextView f33504b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final View f33505c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f33506d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final View f33507e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final Button f33508f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final TextView f33509g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final TextView f33510h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final TextView f33511i;
        public final TextView j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final TextView f33512k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final GridLayout f33513l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final LinearLayout f33514m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final View f33515n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public final ImageView f33516o;

        /* JADX WARN: Code duplicated, block: B:7:0x009a  */
        public d(ViewGroup viewGroup, FragmentActivity fragmentActivity) {
            View viewO;
            this.f33503a = viewGroup.findViewById(R.id.launcher);
            this.f33504b = (TextView) viewGroup.findViewById(R.id.launcher_prov_status);
            this.f33505c = viewGroup.findViewById(R.id.date_time_layout);
            this.f33506d = (TextView) viewGroup.findViewById(R.id.launcher_time_bottom_row);
            this.f33507e = viewGroup.findViewById(R.id.waiting_for_feature);
            this.f33508f = (Button) viewGroup.findViewById(R.id.waiting_for_feature_button);
            this.f33509g = (TextView) viewGroup.findViewById(R.id.waiting_for_feature_title);
            this.f33510h = (TextView) viewGroup.findViewById(R.id.waiting_for_feature_text);
            this.f33511i = (TextView) viewGroup.findViewById(R.id.current_time);
            this.j = (TextView) viewGroup.findViewById(R.id.home_time);
            this.f33512k = (TextView) viewGroup.findViewById(R.id.home_date);
            this.f33513l = (GridLayout) viewGroup.findViewById(R.id.home_grid);
            this.f33514m = (LinearLayout) viewGroup.findViewById(R.id.home_btm_grid);
            if (studio.scillarium.ottnavigator.a.f33453f) {
                ag.w wVar = vf.a.f35505a;
                viewO = vf.a.f35505a.o((ViewGroup) viewGroup.findViewById(R.id.main_screen_banner), fragmentActivity);
            } else {
                n nVar = vh.p.f35950a;
                if (vh.p.k()) {
                    viewO = null;
                } else {
                    ag.w wVar2 = vf.a.f35505a;
                    viewO = vf.a.f35505a.o((ViewGroup) viewGroup.findViewById(R.id.main_screen_banner), fragmentActivity);
                }
            }
            this.f33515n = viewO;
            this.f33516o = (ImageView) viewGroup.findViewById(R.id.app_wallpaper);
        }
    }

    public static final class e implements d1.a {

        public static final class a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ c f33518a;

            public a(c cVar) {
                this.f33518a = cVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                try {
                    this.f33518a.h0();
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
            }
        }

        public static final class b implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ x f33519a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ c f33520b;

            public b(x xVar, c cVar) {
                this.f33519a = xVar;
                this.f33520b = cVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                c cVar = this.f33520b;
                try {
                    this.f33519a.b();
                    c.k0(cVar, false, false, 3);
                    d dVar = cVar.f33476f0;
                    if (dVar == null) {
                        dVar = null;
                    }
                    cVar.U(dVar.f33516o);
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
            }
        }

        /* JADX INFO: renamed from: studio.scillarium.ottnavigator.c$e$c, reason: collision with other inner class name */
        public static final class RunnableC0350c implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ c f33521a;

            public RunnableC0350c(c cVar) {
                this.f33521a = cVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                try {
                    ((LauncherButtons) this.f33521a.f33477g0.getValue()).b();
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
            }
        }

        public e() {
        }

        @Override // ah.d1.a
        public final void a() {
        }

        @Override // ah.d1.a
        public final void b(Activity activity) {
        }

        @Override // ah.d1.a
        public final void c() {
        }

        @Override // ah.d1.a
        public final void d() {
        }

        @Override // ah.d1.a
        public final void e() {
            n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            c cVar = c.this;
            a aVar = new a(cVar);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(aVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
            }
            Integer num2 = 1;
            g0.c((long) (num2.doubleValue() * 1000), new dh.h(cVar, 1));
        }

        @Override // ah.d1.a
        public final void f() {
        }

        @Override // ah.d1.a
        public final void g() {
            c cVar = c.this;
            Integer num = 1;
            x xVar = new x(cVar.d(), num.longValue());
            n nVar = g0.f588c;
            long jDoubleValue = (long) (num.doubleValue() * 1000);
            b bVar = new b(xVar, cVar);
            if (jDoubleValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(bVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(bVar, jDoubleValue);
            }
        }

        @Override // ah.d1.a
        public final void h() {
            n nVar = g0.f588c;
            Integer num = 1;
            g0.c((long) (num.doubleValue() * 1000), new u(c.this, 1));
        }

        @Override // ah.d1.a
        public final void i() {
            n nVar = g0.f588c;
            Integer num = 1;
            g0.c((long) (num.doubleValue() * 1000), new jg.s(c.this, 1));
        }

        @Override // ah.d1.a
        public final void j() {
            n nVar = g0.f588c;
            Integer num = 1;
            g0.c((long) (num.doubleValue() * 1000), new p1(c.this, 1));
        }

        @Override // ah.d1.a
        public final void k(ng.h hVar) {
        }

        @Override // ah.d1.a
        public final void l(String str, String str2) {
        }

        @Override // ah.d1.a
        public final void m() {
            c cVar = c.this;
            if (cVar.f33477g0.k()) {
                n nVar = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                RunnableC0350c runnableC0350c = new RunnableC0350c(cVar);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(runnableC0350c);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(runnableC0350c, jLongValue);
                }
            }
        }

        @Override // ah.d1.a
        public final void n(BaseTopLevelActivity baseTopLevelActivity) {
        }

        @Override // ah.d1.a
        public final void o() {
            n nVar = g0.f588c;
            Integer num = 1;
            g0.c((long) (num.doubleValue() * 1000), new ch.f(c.this, 2));
        }

        @Override // ah.d1.a
        public final void p() {
        }
    }

    public static final class f implements Runnable {
        public f() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            c cVar = c.this;
            cVar.h0();
            lh.e eVar = cVar.Z;
            if (eVar == null) {
                eVar = null;
            }
            Integer num = 10;
            eVar.postDelayed(this, (long) (num.doubleValue() * 1000));
        }
    }

    public static final class g implements Runnable {
        public g() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public final void run() {
            String str;
            c cVar = c.this;
            FragmentActivity fragmentActivityD = cVar.d();
            if (fragmentActivityD == null || fragmentActivityD.isFinishing()) {
                return;
            }
            if (cVar.Y) {
                e2.f761a.getClass();
                cc.j<q5.a, ng.e> jVarG = e2.f767g.g();
                if (jVarG != null) {
                    q5.a aVar = (q5.a) jVarG.f5588a;
                    ng.e eVar = (ng.e) jVarG.f5589b;
                    e2.f769i.getClass();
                    ng.c cVar2 = v1.h(eVar) ? (ng.c) ng.b.f29012a.getValue() : eVar.f29048f;
                    if (aVar.f986b) {
                        Semaphore semaphore = h0.f35876a;
                        h0.f(fragmentActivityD, eVar, aVar, new hh.p(1, fragmentActivityD, cVar2));
                    } else {
                        if (cVar2 != null) {
                            str = cVar2.f29019c;
                        } else {
                            ng.c cVar3 = eVar.f29048f;
                            str = cVar3 != null ? cVar3.f29019c : null;
                        }
                        nh.u.a.a(fragmentActivityD, 0, eVar, null, new Bread(str, eVar.f29043a), 0L, null, false, false, 0, 992);
                    }
                }
            }
            lh.e eVar2 = cVar.Z;
            (eVar2 != null ? eVar2 : null).postDelayed(this, 60000L);
        }
    }

    public static final class h implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33524a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ c f33525b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ List f33526c;

        public h(WeakReference weakReference, c cVar, List list) {
            this.f33524a = weakReference;
            this.f33525b = cVar;
            this.f33526c = list;
        }

        @Override // java.lang.Runnable
        public final void run() {
            androidx.lifecycle.r rVar;
            androidx.lifecycle.k lifecycle;
            androidx.lifecycle.k.b bVarB;
            try {
                WeakReference weakReference = this.f33524a;
                if (weakReference != null && ((rVar = (androidx.lifecycle.r) weakReference.get()) == null || (lifecycle = rVar.getLifecycle()) == null || (bVarB = lifecycle.b()) == null || !bVarB.a(androidx.lifecycle.k.b.f2960e))) {
                    return;
                }
                c.T(this.f33525b, this.f33526c);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class i implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ x f33527a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ List f33528b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ c f33529c;

        public i(x xVar, List list, c cVar) {
            this.f33527a = xVar;
            this.f33528b = list;
            this.f33529c = cVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            List list = this.f33528b;
            try {
                this.f33527a.b();
                boolean zIsEmpty = list.isEmpty();
                c cVar = this.f33529c;
                if (!zIsEmpty) {
                    new h2(list).m(cVar.K());
                    return;
                }
                boolean z10 = m1.f35931a;
                FragmentActivity fragmentActivityK = cVar.K();
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                m1.B(fragmentActivityK, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred), null);
                e2.f761a.getClass();
                e2.f765e.f829g = false;
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class j implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ j1 f33530a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ArrayList f33531b;

        public j(j1 j1Var, ArrayList arrayList) {
            this.f33530a = j1Var;
            this.f33531b = arrayList;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f33530a.a(this.f33531b);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class k implements androidx.lifecycle.y, kotlin.jvm.internal.h {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ pc.l f33532a;

        public k(pc.l lVar) {
            this.f33532a = lVar;
        }

        @Override // androidx.lifecycle.y
        public final /* synthetic */ void a(Object obj) {
            this.f33532a.invoke(obj);
        }

        public final boolean equals(Object obj) {
            if ((obj instanceof androidx.lifecycle.y) && (obj instanceof kotlin.jvm.internal.h)) {
                return kotlin.jvm.internal.l.a(getFunctionDelegate(), ((kotlin.jvm.internal.h) obj).getFunctionDelegate());
            }
            return false;
        }

        @Override // kotlin.jvm.internal.h
        public final cc.a<?> getFunctionDelegate() {
            return this.f33532a;
        }

        public final int hashCode() {
            return getFunctionDelegate().hashCode();
        }
    }

    public static final class l implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ q f33533a;

        public l(q qVar) {
            this.f33533a = qVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f33533a.invoke();
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    static {
        n nVar = g0.f588c;
        f33470n0 = System.currentTimeMillis() + g0.f586a;
    }

    public static final void T(final c cVar, List list) {
        d dVar = cVar.f33476f0;
        if (dVar == null) {
            dVar = null;
        }
        for (View view : wc.q.F(wc.q.B(new l0(dVar.f33513l), new c0(cVar, 1)))) {
            d dVar2 = cVar.f33476f0;
            if (dVar2 == null) {
                dVar2 = null;
            }
            dVar2.f33513l.removeView(view);
        }
        PackageManager packageManager = cVar.K().getPackageManager();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            String str = (String) it.next();
            try {
                ApplicationInfo applicationInfo = packageManager.getApplicationInfo(str, 0);
                Drawable drawableLoadIcon = applicationInfo.loadIcon(packageManager);
                if (drawableLoadIcon != null || (drawableLoadIcon = applicationInfo.loadBanner(packageManager)) != null) {
                    FragmentActivity fragmentActivityK = cVar.K();
                    d dVar3 = cVar.f33476f0;
                    if (dVar3 == null) {
                        dVar3 = null;
                    }
                    LauncherButtons.LauncherView launcherView = new LauncherButtons.LauncherView(fragmentActivityK, dVar3.f33513l, R.layout.launcher_item);
                    launcherView.setTag(cVar.f33483m0);
                    launcherView.getTitle().setText(applicationInfo.loadLabel(packageManager).toString());
                    launcherView.getImage().setImageDrawable(drawableLoadIcon);
                    launcherView.getIcon().setVisibility(8);
                    launcherView.getHolder().setOnClickListener(new jg.n(packageManager, str, cVar, 0));
                    launcherView.getHolder().setOnLongClickListener(new View.OnLongClickListener() { // from class: jg.o
                        @Override // android.view.View.OnLongClickListener
                        public final boolean onLongClick(View view2) {
                            cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                            cc.n nVar = x3.f1092a;
                            studio.scillarium.ottnavigator.c cVar2 = this.f25742a;
                            x3.f(cVar2.K(), new gh.k(cVar2, 1));
                            return true;
                        }
                    });
                    launcherView.getHolder().setOnKeyListener(new jg.p(cVar, 0));
                }
            } catch (Exception unused) {
            }
        }
    }

    public static void V(c cVar) {
        d dVar = cVar.f33476f0;
        if (dVar == null) {
            dVar = null;
        }
        cVar.U(dVar.f33516o);
    }

    public static void b0(c cVar, int i10) {
        lh.b d4Var;
        boolean z10 = (i10 & 1) == 0;
        boolean z11 = (i10 & 2) == 0;
        cVar.getClass();
        if (z10) {
            d4Var = new oh.p1();
            Bundle bundle = new Bundle();
            bundle.putBoolean("is_series", false);
            d4Var.O(bundle);
        } else if (z11) {
            d4Var = new oh.p1();
            Bundle bundle2 = new Bundle();
            bundle2.putBoolean("is_series", true);
            d4Var.O(bundle2);
        } else {
            d4Var = new d4();
        }
        cVar.l0("vod", d4Var, false, new jd.a());
    }

    public static void d0(c cVar) {
        cVar.W();
        k0(cVar, false, false, 7);
        b0.k("menu", AppLovinEventTypes.USER_EXECUTED_SEARCH);
        new r2(cVar.K(), null, null, null, 120);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void k0(c cVar, boolean z10, boolean z11, int i10) {
        LauncherButtons.LauncherView launcherView;
        int i11 = 1;
        if ((i10 & 1) != 0) {
            z10 = true;
        }
        if ((i10 & 2) != 0) {
            z11 = false;
        }
        boolean z12 = (i10 & 4) == 0;
        n nVar = cVar.f33477g0;
        Object obj = null;
        if (cVar.q()) {
            jg.e eVar = new jg.e();
            try {
                FragmentManager fragmentManagerI = cVar.i();
                fragmentManagerI.getClass();
                androidx.fragment.app.a aVar = new androidx.fragment.app.a(fragmentManagerI);
                aVar.d(R.id.content, eVar);
                aVar.f(true);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
            cVar.n0(eVar);
        }
        if (!z10) {
            d dVar = cVar.f33476f0;
            if (dVar == null) {
                dVar = null;
            }
            dVar.f33503a.setVisibility(8);
            d dVar2 = cVar.f33476f0;
            if (dVar2 == null) {
                dVar2 = null;
            }
            dVar2.f33504b.setVisibility(8);
            d dVar3 = cVar.f33476f0;
            if (dVar3 == null) {
                dVar3 = null;
            }
            TextView textView = dVar3.f33511i;
            if (textView != null) {
                textView.setVisibility(0);
            }
            cVar.n0(null);
            return;
        }
        int iD = f3.u.d();
        if (iD == 0 || iD == 1) {
            mh.p<b> pVar = cVar.f33479i0;
            if (pVar == null) {
                pVar = null;
            }
            pVar.f28489k.setVisibility(8);
        }
        if (z12) {
            ((LauncherButtons) nVar.getValue()).a();
            if (v0.a.f26950n) {
                studio.scillarium.ottnavigator.a.f33451d.e(cVar.n(), new k(new jg.i(cVar, i11)));
            }
            ((LauncherButtons) nVar.getValue()).c();
        }
        cVar.f33473c0 = null;
        d dVar4 = cVar.f33476f0;
        if (dVar4 == null) {
            dVar4 = null;
        }
        dVar4.f33507e.setVisibility(8);
        d dVar5 = cVar.f33476f0;
        if (dVar5 == null) {
            dVar5 = null;
        }
        dVar5.f33503a.setVisibility(0);
        d dVar6 = cVar.f33476f0;
        if (dVar6 == null) {
            dVar6 = null;
        }
        dVar6.f33504b.setVisibility(0);
        cVar.m0(false, false);
        d dVar7 = cVar.f33476f0;
        if (dVar7 == null) {
            dVar7 = null;
        }
        TextView textView2 = dVar7.f33511i;
        if (textView2 != null) {
            textView2.setVisibility(4);
        }
        if (iD == 0) {
            d dVar8 = cVar.f33476f0;
            if (dVar8 == null) {
                dVar8 = null;
            }
            View view = dVar8.f33505c;
            if (view != null) {
                view.setVisibility(8);
            }
            d dVar9 = cVar.f33476f0;
            if (dVar9 == null) {
                dVar9 = null;
            }
            TextView textView3 = dVar9.f33506d;
            if (textView3 != null) {
                textView3.setVisibility(0);
            }
        } else {
            d dVar10 = cVar.f33476f0;
            if (dVar10 == null) {
                dVar10 = null;
            }
            View view2 = dVar10.f33505c;
            if (view2 != null) {
                view2.setVisibility(0);
            }
            d dVar11 = cVar.f33476f0;
            if (dVar11 == null) {
                dVar11 = null;
            }
            TextView textView4 = dVar11.f33506d;
            if (textView4 != null) {
                textView4.setVisibility(8);
            }
        }
        if (z11) {
            a0 a0Var = a0.f29882a;
            if (a0.e()) {
                d dVar12 = cVar.f33476f0;
                (dVar12 != null ? dVar12 : null).f33513l.requestFocus();
                return;
            }
            LauncherButtons launcherButtons = (LauncherButtons) nVar.getValue();
            launcherButtons.getClass();
            ah.a.f(111574660415488L, xa.k.f36809a);
            for (Object obj2 : (Iterable) launcherButtons.f33647e) {
                cc.j jVar = (cc.j) obj2;
                if (LauncherButtons.m.class.isAssignableFrom(jVar.f5589b.getClass()) && ((View) jVar.f5588a).getVisibility() == 0) {
                    obj = obj2;
                    break;
                }
            }
            cc.j jVar2 = (cc.j) obj;
            if (jVar2 == null || (launcherView = (LauncherButtons.LauncherView) jVar2.f5588a) == null) {
                return;
            }
            launcherView.requestFocus();
        }
    }

    @Override // lh.b, androidx.fragment.app.c
    public final void C() {
        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
        d1.f732a.remove((d1.a) this.f33478h0.getValue());
        yg.e eVar = this.f33475e0;
        d dVar = null;
        if (eVar != null) {
            FragmentActivity fragmentActivityD = d();
            if (fragmentActivityD != null) {
                eVar.c(fragmentActivityD);
            }
            this.f33475e0 = null;
        }
        super.C();
        this.Y = false;
        lh.e eVar2 = this.Z;
        if (eVar2 == null) {
            eVar2 = null;
        }
        eVar2.b(true);
        try {
            ag.w wVar = vf.a.f35505a;
            d dVar2 = this.f33476f0;
            if (dVar2 != null) {
                dVar = dVar2;
            }
            View view = dVar.f33515n;
            K();
            vf.a.f35505a.j();
        } catch (Exception unused) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:100:0x01e0  */
    /* JADX WARN: Code duplicated, block: B:102:0x01fc  */
    /* JADX WARN: Code duplicated, block: B:105:0x0201  */
    /* JADX WARN: Code duplicated, block: B:107:0x020e  */
    /* JADX WARN: Code duplicated, block: B:131:0x02e0  */
    /* JADX WARN: Code duplicated, block: B:132:0x02eb  */
    /* JADX WARN: Code duplicated, block: B:134:0x02f9  */
    /* JADX WARN: Code duplicated, block: B:65:0x012d  */
    /* JADX WARN: Code duplicated, block: B:67:0x013a  */
    /* JADX WARN: Code duplicated, block: B:70:0x0149  */
    /* JADX WARN: Code duplicated, block: B:93:0x01bb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:94:0x01bd  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // lh.b, androidx.fragment.app.c
    public final void D() {
        lh.e eVar;
        lh.e eVar2;
        String strJ;
        p pVar;
        ConcurrentSkipListSet<Integer> concurrentSkipListSet;
        super.D();
        yg.e eVar3 = new yg.e(this);
        eVar3.b(d());
        this.f33475e0 = eVar3;
        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
        d1.a((d1.a) this.f33478h0.getValue());
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList2 = b3.f659a;
        if (b3.a() && this.f33477g0.k()) {
            ((LauncherButtons) this.f33477g0.getValue()).b();
        }
        o0();
        int i10 = 1;
        this.Y = true;
        lh.e eVar4 = this.Z;
        if (eVar4 == null) {
            eVar4 = null;
        }
        eVar4.b(false);
        boolean z10 = this.f33474d0;
        if (z10) {
            this.f33474d0 = false;
            k0(this, false, true, 5);
            boolean z11 = kg.a.f26494a;
            eVar = this.Z;
            if (eVar == null) {
                eVar = null;
            }
            l1 l1Var = new l1(eVar, this);
            this.f33472b0 = new WeakReference<>(l1Var);
            eVar2 = this.Z;
            if (eVar2 == null) {
                eVar2 = null;
            }
            eVar2.postDelayed(l1Var, 100L);
        } else {
            androidx.fragment.app.c cVarD = i().D(R.id.content);
            if (cVarD == null || (cVarD instanceof jg.e)) {
                d dVar = this.f33476f0;
                if (dVar == null) {
                    dVar = null;
                }
                if (dVar.f33503a.getVisibility() != 0) {
                    this.f33474d0 = false;
                    k0(this, false, true, 5);
                    boolean z12 = kg.a.f26494a;
                    eVar = this.Z;
                    if (eVar == null) {
                        eVar = null;
                    }
                    l1 l1Var2 = new l1(eVar, this);
                    this.f33472b0 = new WeakReference<>(l1Var2);
                    eVar2 = this.Z;
                    if (eVar2 == null) {
                        eVar2 = null;
                    }
                    eVar2.postDelayed(l1Var2, 100L);
                }
            }
            CopyOnWriteArrayList<String> copyOnWriteArrayList3 = x2.f26973a;
            x2.b(K());
            androidx.fragment.app.c cVarD2 = i().D(R.id.content);
            boolean z13 = (cVarD2 == null || (cVarD2 instanceof jg.e)) ? false : true;
            FragmentActivity fragmentActivityD = d();
            BaseTopLevelActivity baseTopLevelActivity = fragmentActivityD instanceof BaseTopLevelActivity ? (BaseTopLevelActivity) fragmentActivityD : null;
            boolean z14 = (baseTopLevelActivity == null || (concurrentSkipListSet = baseTopLevelActivity.f33630g) == null || !(concurrentSkipListSet.isEmpty() ^ true)) ? false : true;
            if (!z13 && !z14) {
                k0(this, false, false, 5);
            }
            if (lh.b0.f27905c && f3.C.d() == -99) {
                int iD = f3.E.d();
                Integer numValueOf = Integer.valueOf(iD);
                if (iD <= 0) {
                    numValueOf = null;
                }
                if (numValueOf != null) {
                    int iIntValue = numValueOf.intValue();
                    n nVar = g0.f588c;
                    if (ag.h0.s(Integer.valueOf(iIntValue)) + f33470n0 < System.currentTimeMillis() + g0.f586a) {
                        f33470n0 = System.currentTimeMillis() + g0.f586a;
                        d dVar2 = this.f33476f0;
                        if (dVar2 == null) {
                            dVar2 = null;
                        }
                        ImageView imageView = dVar2.f33516o;
                        Integer num = -1;
                        long jLongValue = num.longValue();
                        jg.b0 b0Var = new jg.b0(imageView != null ? new WeakReference(imageView) : null, this);
                        if (jLongValue <= 0) {
                            ((Handler) g0.f588c.getValue()).post(b0Var);
                        } else {
                            ((Handler) g0.f588c.getValue()).postDelayed(b0Var, jLongValue);
                        }
                    }
                }
            }
            boolean z15 = kg.a.f26494a;
        }
        try {
            ag.w wVar = vf.a.f35505a;
            d dVar3 = this.f33476f0;
            if (dVar3 == null) {
                dVar3 = null;
            }
            View view = dVar3.f33515n;
            FragmentActivity fragmentActivityK = K();
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.b().f21852a) {
                vf.a.f35508d.getClass();
                vf.a.f35505a.k(view, fragmentActivityK, true);
                r rVar = r.f5602a;
            } else {
                vf.a.f35505a.k(view, fragmentActivityK, false);
            }
        } catch (Exception unused) {
        }
        cc.j<Long, ? extends p<? super Activity, ? super c, r>> jVar = o0;
        int i11 = 2;
        if (jVar != null) {
            n nVar2 = g0.f588c;
            Integer num2 = 2;
            if (((Number) jVar.f5588a).longValue() + ((long) (num2.doubleValue() * 1000)) < System.currentTimeMillis() + g0.f586a) {
                jVar = null;
            }
            if (jVar != null) {
                cc.j<Long, ? extends p<? super Activity, ? super c, r>> jVar2 = o0;
                if (jVar2 != null && (pVar = (p) jVar2.f5589b) != null) {
                    pVar.invoke(K(), this);
                }
                o0 = null;
            } else {
                if (z10) {
                    if (!studio.scillarium.ottnavigator.a.f33453f && this.f33471a0 == null) {
                        n nVar3 = g0.f588c;
                        if (androidx.appcompat.app.q.b(7, ((long) f3.f26604c.d()) * 1000) < System.currentTimeMillis() + g0.f586a) {
                            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                            strJ = studio.scillarium.ottnavigator.b.a.a().j();
                            if (wc.q.z(m.y("pm", "hwi"), strJ)) {
                                lh.e eVar5 = this.Z;
                                (eVar5 != null ? eVar5 : null).postDelayed(new studio.scillarium.ottnavigator.d(this, strJ), 2000L);
                            }
                        }
                    }
                } else if ((jg.a.f25653b & 8) != 8 && !studio.scillarium.ottnavigator.a.f33453f) {
                    boolean z16 = kg.a.f26494a;
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.b().f21857f && !studio.scillarium.ottnavigator.b.a.a().l()) {
                        n nVar4 = g0.f588c;
                        if (androidx.appcompat.app.q.b(5, ((long) f3.f26604c.d()) * 1000) < System.currentTimeMillis() + g0.f586a) {
                            e2.f761a.getClass();
                            if (androidx.appcompat.app.q.b(50, p2.h(e2.f764d, am.f13883bc)) < System.currentTimeMillis() + g0.f586a) {
                                cg.k.l(am.f13883bc, Long.valueOf(System.currentTimeMillis() + g0.f586a).toString());
                                z0 z0Var = (z0) v0.f26936c.invoke();
                                if (z0Var != null) {
                                    z0 z0Var2 = ((Boolean) z0Var.f26998m.invoke(new kg.k(K()))).booleanValue() ? z0Var : null;
                                    if (z0Var2 != null) {
                                        Integer num3 = 10;
                                        sh.h.a.a(K(), studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_suggest_premium), null, null, new ag.a0((long) (num3.doubleValue() * 1000)), null, new x0(i10, z0Var2, this), 44);
                                    }
                                }
                            }
                        }
                    }
                }
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getClass();
                if (og.h.f29942d != null && og.h.f29944f != null) {
                    if (z10) {
                        new og.h(K(), 6);
                    } else if (kotlin.jvm.internal.l.a(f3.f26602b.c(), "on")) {
                        g0.d(new o(i11, ag.h0.s(23), new jg.k(this, i10)));
                    }
                }
            }
        } else {
            if (z10) {
                if (!studio.scillarium.ottnavigator.a.f33453f) {
                    n nVar5 = g0.f588c;
                    if (androidx.appcompat.app.q.b(7, ((long) f3.f26604c.d()) * 1000) < System.currentTimeMillis() + g0.f586a) {
                        studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                        strJ = studio.scillarium.ottnavigator.b.a.a().j();
                        if (wc.q.z(m.y("pm", "hwi"), strJ)) {
                            lh.e eVar6 = this.Z;
                            (eVar6 != null ? eVar6 : null).postDelayed(new studio.scillarium.ottnavigator.d(this, strJ), 2000L);
                        }
                    }
                }
            } else if ((jg.a.f25653b & 8) != 8) {
            }
            studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
            studio.scillarium.ottnavigator.b.a.a().getClass();
            if (og.h.f29942d != null) {
                if (z10) {
                    new og.h(K(), 6);
                } else if (kotlin.jvm.internal.l.a(f3.f26602b.c(), "on")) {
                    g0.d(new o(i11, ag.h0.s(23), new jg.k(this, i10)));
                }
            }
        }
        h0();
    }

    @Override // androidx.fragment.app.c
    public final void H(View view) {
        if (Build.VERSION.SDK_INT >= 29) {
            X();
        }
    }

    @Override // lh.b
    public final String P() {
        return (String) f1.f35868y.getValue();
    }

    @Override // lh.b
    public final int R() {
        return ((Boolean) this.f33481k0.getValue()).booleanValue() ? R.layout.main_screen_vertical : R.layout.main_screen;
    }

    public final void U(ImageView imageView) {
        if (imageView == null) {
            return;
        }
        String strC = f3.D.c();
        uc.f fVar = lh.b0.f27903a;
        Uri uriC = lh.b0.c(f3.C.d());
        if (strC != null && !xc.n.J(strC)) {
            imageView.setVisibility(0);
            Uri uri = Uri.parse(strC);
            y2.d dVarA = y2.a.a(imageView.getContext());
            h3.g.a aVar = new h3.g.a(imageView.getContext());
            aVar.f23766c = uri;
            aVar.d(imageView);
            aVar.b(true);
            if (xc.n.z(strC, '?')) {
                aVar.f23783v = 4;
                aVar.f23784w = 4;
            }
            dVarA.a(aVar.a());
            return;
        }
        if (uriC != null) {
            imageView.setVisibility(0);
            y2.d dVarA2 = y2.a.a(imageView.getContext());
            h3.g.a aVar2 = new h3.g.a(imageView.getContext());
            aVar2.f23766c = uriC;
            aVar2.d(imageView);
            aVar2.b(true);
            dVarA2.a(aVar2.a());
            return;
        }
        if (studio.scillarium.ottnavigator.a.f33453f) {
            n nVar = vh.p.f35950a;
            if (vh.p.i()) {
                boolean z10 = MainActivity.f33393p;
                if (MainActivity.a.a()) {
                    imageView.setImageDrawable(cc.f.d(R.drawable.back, K()));
                    imageView.setVisibility(0);
                    return;
                }
            }
        }
        imageView.setVisibility(8);
    }

    public final void W() {
        v vVar = this.f33471a0;
        if (vVar != null) {
            lh.e eVar = this.Z;
            if (eVar == null) {
                eVar = null;
            }
            eVar.a(vVar);
            this.f33471a0 = null;
        }
        WeakReference<l1> weakReference = this.f33472b0;
        if (weakReference != null) {
            lh.e eVar2 = this.Z;
            if (eVar2 == null) {
                eVar2 = null;
            }
            eVar2.a(weakReference.get());
            this.f33472b0 = null;
        }
    }

    public final void X() {
        View view;
        Display displayJ;
        DisplayCutout cutout;
        View viewFindViewById;
        if (Build.VERSION.SDK_INT < 29 || (view = this.G) == null) {
            return;
        }
        boolean z10 = m1.f35931a;
        int iM = m1.m(8);
        FragmentActivity fragmentActivityD = d();
        if (fragmentActivityD == null || (displayJ = m1.j(fragmentActivityD)) == null || (cutout = displayJ.getCutout()) == null) {
            return;
        }
        int safeInsetLeft = cutout.getSafeInsetLeft() > iM ? cutout.getSafeInsetLeft() - iM : 0;
        int safeInsetTop = cutout.getSafeInsetTop() > iM ? cutout.getSafeInsetTop() - iM : 0;
        int safeInsetRight = cutout.getSafeInsetRight() > iM ? cutout.getSafeInsetRight() - iM : 0;
        int safeInsetBottom = cutout.getSafeInsetBottom() > iM ? cutout.getSafeInsetBottom() - iM : 0;
        if (safeInsetLeft + safeInsetTop + safeInsetRight + safeInsetBottom <= 0 || (viewFindViewById = view.findViewById(R.id.content_holder_insets)) == null) {
            return;
        }
        viewFindViewById.setPadding(safeInsetLeft, safeInsetTop, safeInsetRight, safeInsetBottom);
    }

    public final boolean Y() {
        boolean z10 = kg.a.f26494a;
        d dVar = this.f33476f0;
        if (dVar == null) {
            dVar = null;
        }
        if (dVar.f33507e.getVisibility() == 0) {
            W();
            k0(this, false, true, 5);
            return true;
        }
        d dVar2 = this.f33476f0;
        if ((dVar2 != null ? dVar2 : null).f33503a.getVisibility() != 8) {
            return false;
        }
        k0(this, false, true, 5);
        return true;
    }

    public final void Z() {
        l0("archive", new jg.c(), true, new androidx.lifecycle.s());
    }

    public final void a0() {
        l0("live", new jg.j1(), true, new androidx.lifecycle.s());
    }

    public final void c0() {
        W();
        k0(this, false, false, 7);
        b0.k("menu", "radio");
        g0.d(new ag.h(1, new x(K()), this));
    }

    public final void e0(Activity activity) {
        W();
        WeakReference<androidx.fragment.app.c> weakReference = this.f33473c0;
        if (!((weakReference != null ? weakReference.get() : null) instanceof j1)) {
            k0(this, false, false, 7);
        }
        b0.k("menu", "settings");
        v0.g(activity, false);
    }

    public final void f0(ng.c cVar, ng.e eVar) {
        final FragmentActivity fragmentActivityK = K();
        k0(this, false, false, 7);
        new g4(cVar, eVar, new jg.l(fragmentActivityK, 0), new pc.q() { // from class: jg.m
            @Override // pc.q
            public final Object invoke(Object obj, Object obj2, Object obj3) {
                String str;
                ng.h hVar = (ng.h) obj;
                ng.e eVar2 = (ng.e) obj2;
                ng.c cVar2 = (ng.c) obj3;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                if (cVar2 != null) {
                    str = cVar2.f29019c;
                } else {
                    ng.c cVar3 = eVar2.f29048f;
                    str = cVar3 != null ? cVar3.f29019c : null;
                }
                nh.u.a.a(fragmentActivityK, 1, eVar2, hVar, new Bread(str, eVar2.f29043a), 0L, null, false, false, 0, 992);
                return cc.r.f5602a;
            }
        }, 96).m(fragmentActivityK);
    }

    public final void g0() {
        if (g3.f26685h4.l(true)) {
            f0(null, null);
        } else {
            a0();
        }
    }

    /* JADX WARN: Code duplicated, block: B:120:0x01e1  */
    /* JADX WARN: Code duplicated, block: B:123:0x01e9  */
    /* JADX WARN: Code duplicated, block: B:124:0x01f0  */
    /* JADX WARN: Code duplicated, block: B:127:0x01f5  */
    /* JADX WARN: Code duplicated, block: B:129:0x01fa  */
    /* JADX WARN: Code duplicated, block: B:131:0x0210  */
    /* JADX WARN: Code duplicated, block: B:132:0x021c  */
    /* JADX WARN: Code duplicated, block: B:25:0x0068  */
    public final void h0() {
        boolean zL;
        boolean zL2;
        boolean zL3;
        mh.p<b> pVar;
        WeakReference<androidx.fragment.app.c> weakReference;
        androidx.fragment.app.c cVar;
        j1 j1Var;
        long jLongValue;
        j jVar;
        boolean zL4;
        int iT = (int) g3.f26778y0.t(true);
        EnumSet enumSetNoneOf = EnumSet.noneOf(b.class);
        Boolean bool = ah.p0.f956a;
        if (bool != null) {
            zL = bool.booleanValue();
        } else {
            zL = g3.f26666e0.l(true);
            ah.p0.f956a = Boolean.valueOf(zL);
        }
        if (!zL && iT >= 0 && v0.a.f26953q) {
            enumSetNoneOf.add(b.f33486d);
        }
        a0 a0Var = a0.f29882a;
        if (a0.e()) {
            List<a0.a> list = a0.f29884c;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator<T> it = list.iterator();
                while (true) {
                    if (it.hasNext()) {
                        if (!((a0.a) it.next()).c()) {
                            if (g3.A1.l(true)) {
                                enumSetNoneOf.add(b.f33487e);
                            }
                        }
                    }
                }
            }
        } else if (g3.A1.l(true)) {
            enumSetNoneOf.add(b.f33487e);
        }
        int i10 = 0;
        if (((jg.a.f25653b & 2) == 2) && g3.f26670e4.l(true) && f3.f26626n0.a()) {
            Boolean bool2 = ah.p0.f956a;
            if (bool2 != null) {
                zL4 = bool2.booleanValue();
            } else {
                zL4 = g3.f26666e0.l(true);
                ah.p0.f956a = Boolean.valueOf(zL4);
            }
            if (!zL4) {
                enumSetNoneOf.add(b.f33488f);
            }
        }
        Boolean bool3 = ah.p0.f956a;
        if (bool3 != null) {
            zL2 = bool3.booleanValue();
        } else {
            zL2 = g3.f26666e0.l(true);
            ah.p0.f956a = Boolean.valueOf(zL2);
        }
        if (!zL2 && g3.B1.l(true) && f3.f26626n0.a()) {
            a0 a0Var2 = a0.f29882a;
            if (a0.f()) {
                if ((jg.a.f25653b & 2) == 2) {
                    enumSetNoneOf.add(b.f33489g);
                }
            }
        }
        Boolean bool4 = ah.p0.f956a;
        if (bool4 != null) {
            zL3 = bool4.booleanValue();
        } else {
            zL3 = g3.f26666e0.l(true);
            ah.p0.f956a = Boolean.valueOf(zL3);
        }
        if (!zL3 && g3.H1.l(true)) {
            if ((jg.a.f25653b & 128) == 128) {
                if (kg.a.j && g3.I1.l(true)) {
                    e2.f761a.getClass();
                    d5 d5Var = e2.f768h;
                    if (d5Var.u()) {
                        enumSetNoneOf.add(b.f33490h);
                    }
                    if (d5Var.v()) {
                        enumSetNoneOf.add(b.f33491i);
                    }
                }
                enumSetNoneOf.add(b.j);
            }
        }
        if (g3.F1.l(true)) {
            e2.f761a.getClass();
            if (e2.f765e.f829g) {
                enumSetNoneOf.add(b.f33492k);
            }
        }
        boolean z10 = MainActivity.f33393p;
        if (!studio.scillarium.ottnavigator.a.f33453f) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l()) {
                a0 a0Var3 = a0.f29882a;
                if (a0.h() && g3.S2.l(true) && iT >= 0) {
                    enumSetNoneOf.add(b.f33494m);
                }
            }
        }
        enumSetNoneOf.add(b.f33495n);
        boolean z11 = v0.a.f26938a;
        if (!g3.f26717n1.l(true) && iT >= 0) {
            boolean z12 = kg.a.f26494a;
            enumSetNoneOf.add(b.f33496o);
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : enumSetNoneOf) {
            if (((b) obj).f33500c) {
                arrayList.add(obj);
            }
        }
        mh.p<b> pVar2 = this.f33479i0;
        if (pVar2 == null) {
            pVar2 = null;
        }
        pVar2.getClass();
        int size = arrayList.size();
        List<T> list2 = pVar2.f28487h;
        if (size != list2.size()) {
            pVar = this.f33479i0;
            if (pVar == null) {
                pVar = null;
            }
            pVar.d(arrayList);
            weakReference = this.f33473c0;
            if (weakReference != null) {
                cVar = weakReference.get();
            } else {
                cVar = null;
            }
            j1Var = cVar instanceof j1 ? (j1) cVar : null;
            if (j1Var != null) {
                n nVar = g0.f588c;
                Integer num = -1;
                jLongValue = num.longValue();
                jVar = new j(j1Var, arrayList);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(jVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(jVar, jLongValue);
                }
            }
        } else {
            int size2 = arrayList.size();
            while (true) {
                if (i10 < size2) {
                    Object obj2 = arrayList.get(i10);
                    i10++;
                    if (!list2.contains(obj2)) {
                        break;
                    }
                }
            }
            pVar = this.f33479i0;
            if (pVar == null) {
                pVar = null;
            }
            pVar.d(arrayList);
            weakReference = this.f33473c0;
            if (weakReference != null) {
                cVar = weakReference.get();
            } else {
                cVar = null;
            }
            if (cVar instanceof j1) {
            }
            if (j1Var != null) {
                n nVar2 = g0.f588c;
                Integer num2 = -1;
                jLongValue = num2.longValue();
                jVar = new j(j1Var, arrayList);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(jVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(jVar, jLongValue);
                }
            }
        }
        ((LauncherButtons) this.f33477g0.getValue()).c();
    }

    /* JADX WARN: Code duplicated, block: B:78:0x012d  */
    /* JADX WARN: Code duplicated, block: B:80:0x0131  */
    /* JADX WARN: Code duplicated, block: B:83:0x0140  */
    /* JADX WARN: Code duplicated, block: B:86:0x0149  */
    /* JADX WARN: Code duplicated, block: B:89:0x015e  */
    /* JADX WARN: Code duplicated, block: B:92:0x0168  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v15, types: [T, sh.x] */
    /* JADX WARN: Type inference failed for: r3v20, types: [java.lang.Runnable, jg.v] */
    @SuppressLint({"SetTextI18n"})
    public final void i0(final lh.b bVar, final boolean z10, final n0 n0Var, x xVar) {
        d dVar;
        String strB;
        d dVar2;
        d dVar3;
        W();
        d dVar4 = this.f33476f0;
        if (dVar4 == null) {
            dVar4 = null;
        }
        dVar4.f33507e.setVisibility(0);
        final kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
        a0Var.f27018a = xVar;
        if (z10) {
            d dVar5 = this.f33476f0;
            if (dVar5 == null) {
                dVar5 = null;
            }
            dVar5.f33509g.setText(R.string.err_need_provider);
            d dVar6 = this.f33476f0;
            if (dVar6 == null) {
                dVar6 = null;
            }
            dVar6.f33510h.setText(R.string.err_need_provider_text);
            e2.f761a.getClass();
            if (e2.f762b) {
                d dVar7 = this.f33476f0;
                if (dVar7 == null) {
                    dVar7 = null;
                }
                dVar7.f33508f.setVisibility(8);
            } else {
                d dVar8 = this.f33476f0;
                if (dVar8 == null) {
                    dVar8 = null;
                }
                dVar8.f33508f.setVisibility(0);
                d dVar9 = this.f33476f0;
                if (dVar9 == null) {
                    dVar9 = null;
                }
                dVar9.f33508f.setText(R.string.menu_error_require_provider_button);
            }
        } else if ((jg.a.f25653b & 1) == 1) {
            d dVar10 = this.f33476f0;
            if (dVar10 == null) {
                dVar10 = null;
            }
            TextView textView = dVar10.f33509g;
            String strB2 = n0Var.b();
            if (strB2 == null) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                strB2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.loading_data);
            }
            textView.setText(strB2.concat("…"));
            d dVar11 = this.f33476f0;
            if (dVar11 == null) {
                dVar11 = null;
            }
            dVar11.f33510h.setText("");
            d dVar12 = this.f33476f0;
            if (dVar12 == null) {
                dVar12 = null;
            }
            dVar12.f33508f.setVisibility(8);
        } else if ((jg.a.f25653b & 2) != 2 && (jg.a.f25653b & 256) == 256) {
            a0 a0Var2 = a0.f29882a;
            if (a0.e()) {
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_error_require_live_but_no_playlist_title);
                Iterator<a0.a> it = a0.f29884c.iterator();
                while (it.hasNext()) {
                    og.m mVar = it.next().j;
                    if (mVar == null) {
                        mVar = null;
                    }
                    String strY = mVar.y();
                    if (strY != null) {
                        string = a9.b.c(string, " ", strY);
                    }
                }
                d dVar13 = this.f33476f0;
                if (dVar13 == null) {
                    dVar13 = null;
                }
                dVar13.f33509g.setText(string);
                d dVar14 = this.f33476f0;
                if (dVar14 == null) {
                    dVar14 = null;
                }
                dVar14.f33510h.setText(R.string.menu_error_require_live_but_no_playlist_text);
                e2.f761a.getClass();
                if (e2.f762b) {
                    d dVar15 = this.f33476f0;
                    if (dVar15 == null) {
                        dVar15 = null;
                    }
                    dVar15.f33508f.setVisibility(8);
                } else {
                    d dVar16 = this.f33476f0;
                    if (dVar16 == null) {
                        dVar16 = null;
                    }
                    dVar16.f33508f.setVisibility(0);
                    d dVar17 = this.f33476f0;
                    if (dVar17 == null) {
                        dVar17 = null;
                    }
                    dVar17.f33508f.setText(R.string.menu_error_require_provider_button);
                }
            } else {
                if (a0Var.f27018a == 0) {
                    a0Var.f27018a = new x(K());
                }
                dVar = this.f33476f0;
                if (dVar == null) {
                    dVar = null;
                }
                TextView textView2 = dVar.f33509g;
                strB = n0Var.b();
                if (strB == null) {
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    strB = studio.scillarium.ottnavigator.b.a.a().getString(R.string.loading_data);
                }
                textView2.setText(strB.concat("…"));
                dVar2 = this.f33476f0;
                if (dVar2 == null) {
                    dVar2 = null;
                }
                dVar2.f33510h.setText("");
                dVar3 = this.f33476f0;
                if (dVar3 == null) {
                    dVar3 = null;
                }
                dVar3.f33508f.setVisibility(8);
            }
        } else {
            if (a0Var.f27018a == 0) {
                a0Var.f27018a = new x(K());
            }
            dVar = this.f33476f0;
            if (dVar == null) {
                dVar = null;
            }
            TextView textView3 = dVar.f33509g;
            strB = n0Var.b();
            if (strB == null) {
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                strB = studio.scillarium.ottnavigator.b.a.a().getString(R.string.loading_data);
            }
            textView3.setText(strB.concat("…"));
            dVar2 = this.f33476f0;
            if (dVar2 == null) {
                dVar2 = null;
            }
            dVar2.f33510h.setText("");
            dVar3 = this.f33476f0;
            if (dVar3 == null) {
                dVar3 = null;
            }
            dVar3.f33508f.setVisibility(8);
        }
        ?? r10 = new Runnable() { // from class: jg.v
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.lang.Runnable
            public final void run() {
                og.m mVar2;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                boolean z11 = z10;
                studio.scillarium.ottnavigator.c cVar = this;
                lh.b bVar6 = bVar;
                n0 n0Var2 = n0Var;
                kotlin.jvm.internal.a0 a0Var3 = a0Var;
                if (z11) {
                    List<og.a0.a> list = og.a0.f29884c;
                    if (!(list instanceof Collection) || !list.isEmpty()) {
                        Iterator<T> it2 = list.iterator();
                        do {
                            if (it2.hasNext()) {
                                mVar2 = ((og.a0.a) it2.next()).j;
                                if (mVar2 == null) {
                                    mVar2 = null;
                                }
                            }
                        } while (!mVar2.t());
                    }
                    cVar.i0(bVar6, true, n0Var2, (sh.x) a0Var3.f27018a);
                    return;
                }
                if (!n0Var2.a()) {
                    cVar.i0(bVar6, false, n0Var2, (sh.x) a0Var3.f27018a);
                    return;
                }
                sh.x xVar2 = (sh.x) a0Var3.f27018a;
                if (xVar2 != null) {
                    xVar2.b();
                }
                cVar.j0(bVar6);
            }
        };
        lh.e eVar = this.Z;
        (eVar != null ? eVar : 0).postDelayed(r10, 100L);
        this.f33471a0 = r10;
    }

    public final void j0(lh.b bVar) {
        k0(this, false, false, 6);
        W();
        d dVar = this.f33476f0;
        if (dVar == null) {
            dVar = null;
        }
        dVar.f33507e.setVisibility(8);
        if (q()) {
            androidx.fragment.app.a aVar = new androidx.fragment.app.a(i());
            aVar.d(R.id.content, bVar);
            aVar.f(true);
            this.f33473c0 = new WeakReference<>(bVar);
            n0(bVar);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r14v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r14v2 */
    public final void l0(String str, lh.b bVar, boolean z10, n0 n0Var) {
        boolean z11;
        b0.m("main", "to ".concat(str));
        b0.k("menu", str);
        if (z10 != 0) {
            List<a0.a> list = a0.f29884c;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator<T> it = list.iterator();
                while (true) {
                    if (it.hasNext()) {
                        og.m mVar = ((a0.a) it.next()).j;
                        if (mVar == null) {
                            mVar = null;
                        }
                        if (mVar.t()) {
                            z11 = false;
                        }
                    }
                }
            }
            z11 = true;
        } else {
            z11 = false;
        }
        if (!z11 && !n0Var.a()) {
            z10 = 0;
            z11 = true;
        }
        if (!z11) {
            j0(bVar);
            return;
        }
        int i10 = !n0Var.a() ? 1 : 0;
        String[] strArr = xa.k.f36809a;
        b0.a(ah.a.f(207043193470976L, strArr), ah.a.f(207120502882304L, strArr), str, ah.a.f(207163452555264L, strArr), Integer.valueOf((int) z10), ah.a.f(207227877064704L, strArr), Integer.valueOf(i10));
        k0(this, false, false, 6);
        i0(bVar, z10, n0Var, null);
        d dVar = this.f33476f0;
        (dVar != null ? dVar : null).f33507e.requestFocus();
    }

    public final void m0(boolean z10, boolean z11) {
        q qVar = new q(z11, this);
        try {
            if (!z10) {
                qVar.invoke();
                return;
            }
            n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            l lVar = new l(qVar);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(lVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(lVar, jLongValue);
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }

    public final void n0(androidx.fragment.app.c cVar) {
        if (cVar instanceof j1) {
            mh.p<b> pVar = this.f33479i0;
            (pVar != null ? pVar : null).f28489k.setVisibility(8);
        } else {
            mh.p<b> pVar2 = this.f33479i0;
            (pVar2 != null ? pVar2 : null).f28489k.setVisibility(((Boolean) this.f33482l0.getValue()).booleanValue() ? 0 : 8);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @SuppressLint({"SetTextI18n"})
    public final void o0() {
        n nVar = g0.f588c;
        String strF = vh.j1.f(System.currentTimeMillis() + g0.f586a, vh.j1.f35898a);
        ag.x<SimpleDateFormat> xVar = vh.n.f35940a;
        long jCurrentTimeMillis = System.currentTimeMillis();
        long j10 = g0.f586a;
        String str = ((SimpleDateFormat) vh.n.f35940a.f621b.get()).format(Long.valueOf(((jCurrentTimeMillis + j10) - j10) + g0.f587b));
        d dVar = this.f33476f0;
        if (dVar == null) {
            dVar = null;
        }
        TextView textView = dVar.j;
        if (textView != null) {
            textView.setText(strF);
        }
        d dVar2 = this.f33476f0;
        if (dVar2 == null) {
            dVar2 = null;
        }
        TextView textView2 = dVar2.f33512k;
        if (textView2 != null) {
            textView2.setText(str);
        }
        d dVar3 = this.f33476f0;
        if (dVar3 == null) {
            dVar3 = null;
        }
        TextView textView3 = dVar3.f33511i;
        if (textView3 != null) {
            textView3.setText(strF);
        }
        d dVar4 = this.f33476f0;
        TextView textView4 = (dVar4 != null ? dVar4 : null).f33506d;
        if (textView4 != null) {
            textView4.setText(str + "  ·  " + strF);
        }
    }

    @Override // androidx.fragment.app.c, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        this.E = true;
        if (Build.VERSION.SDK_INT >= 29) {
            int i10 = configuration.orientation;
            if (i10 == 1 || i10 == 2) {
                X();
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // lh.b, androidx.fragment.app.c
    public final View x(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewX = super.x(layoutInflater, viewGroup, bundle);
        if (viewX == null) {
            return null;
        }
        this.Z = new lh.e(K());
        this.f33476f0 = new d((ViewGroup) viewX, K());
        int i10 = 2;
        mh.p<b> pVar = new mh.p((RecyclerView) viewX.findViewById(R.id.side_menu), new a(this, null), null, null, null, null, new v4(i10), 0, 0, 1660);
        this.f33479i0 = pVar;
        int i11 = 0;
        pVar.f28489k.setVisibility(((Boolean) this.f33482l0.getValue()).booleanValue() ? 0 : 8);
        mh.p<b> pVar2 = this.f33479i0;
        if (pVar2 == null) {
            pVar2 = null;
        }
        pVar2.j(4, false);
        mh.p<b> pVar3 = this.f33479i0;
        if (pVar3 == null) {
            pVar3 = null;
        }
        b[] bVarArrValues = b.values();
        ArrayList arrayList = new ArrayList();
        for (b bVar : bVarArrValues) {
            if (bVar.f33498a.invoke() != null) {
                arrayList.add(bVar);
            }
        }
        pVar3.i(arrayList);
        ch.g gVar = new ch.g(this, i10);
        EnumMap<b, pc.l<Activity, r>> enumMap = this.f33480j0;
        enumMap.put(b.f33486d, gVar);
        int i12 = 1;
        enumMap.put(b.f33487e, new ch.h(this, i12));
        enumMap.put(b.f33488f, new jg.f(this, i12));
        enumMap.put(b.f33489g, new ch.j(this, i12));
        enumMap.put(b.f33490h, new r4(this, i10));
        enumMap.put(b.f33491i, new jg.i(this, i11));
        enumMap.put(b.j, new jg.j(this, i11));
        enumMap.put(b.f33492k, new jg.k(this, i11));
        enumMap.put(b.f33493l, new e4(this, i12));
        enumMap.put(b.f33494m, new jg.w(this, i11));
        enumMap.put(b.f33495n, new ah.b0(this, 3));
        enumMap.put(b.f33496o, new k4(this, i10));
        d dVar = this.f33476f0;
        if (dVar == null) {
            dVar = null;
        }
        dVar.f33508f.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.e(this, i12));
        n nVar = this.f33477g0;
        ((LauncherButtons) nVar.getValue()).a();
        boolean z10 = MainActivity.f33393p;
        d dVar2 = this.f33476f0;
        if (dVar2 == null) {
            dVar2 = null;
        }
        dVar2.f33513l.requestFocus();
        lh.e eVar = this.Z;
        if (eVar == null) {
            eVar = null;
        }
        eVar.post(new f());
        lh.e eVar2 = this.Z;
        if (eVar2 == null) {
            eVar2 = null;
        }
        eVar2.postDelayed(new g(), 20000L);
        if (v0.a.f26950n) {
            studio.scillarium.ottnavigator.a.f33451d.e(n(), new k(new hh.e0(this, i12)));
        }
        d dVar3 = this.f33476f0;
        if (dVar3 == null) {
            dVar3 = null;
        }
        U(dVar3.f33516o);
        if (Build.VERSION.SDK_INT >= 28) {
            LauncherButtons launcherButtons = (LauncherButtons) nVar.getValue();
            launcherButtons.getClass();
            ah.a.f(111548890611712L, xa.k.f36809a);
            Iterator it = ((Iterable) launcherButtons.f33647e).iterator();
            while (it.hasNext()) {
                ((LauncherButtons.LauncherView) ((cc.j) it.next()).f5588a).getHolder().addOnUnhandledKeyEventListener(new View.OnUnhandledKeyEventListener() { // from class: jg.r
                    @Override // android.view.View.OnUnhandledKeyEventListener
                    public final boolean onUnhandledKeyEvent(View view, KeyEvent keyEvent) {
                        studio.scillarium.ottnavigator.c cVar = this.f25763a;
                        cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                        if (keyEvent.getAction() != 0 || keyEvent.getRepeatCount() != 0) {
                            return false;
                        }
                        int keyCode = keyEvent.getKeyCode();
                        if (keyCode != 76 && keyCode != 82) {
                            return false;
                        }
                        cVar.e0(cVar.K());
                        return true;
                    }
                });
                r rVar = r.f5602a;
            }
        }
        StackedIconView stackedIconView = (StackedIconView) viewX.findViewById(R.id.indicators_main_screen);
        if (stackedIconView != null) {
            boolean z11 = m1.f35931a;
            stackedIconView.setItemSizePx(m1.m(32));
            studio.scillarium.ottnavigator.a.f33450c.e(n(), new k(new jg.h(i11, stackedIconView, this)));
            Integer num = 5;
            double d10 = 1000L;
            long jDoubleValue = (long) (num.doubleValue() * d10);
            dh.g gVar2 = new dh.g(stackedIconView, i10);
            Integer num2 = 1;
            long jDoubleValue2 = (long) (num2.doubleValue() * d10);
            lh.e eVar3 = this.Z;
            (eVar3 != null ? eVar3 : null).postDelayed(new jg.c0(gVar2, this, jDoubleValue), jDoubleValue2);
        }
        return viewX;
    }
}
