package sh;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.os.Handler;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import sh.p3.b;
import sh.p3.c;
import sh.p3.d;
import sh.p3.e;
import sh.p3.f;
import sh.p3.g;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ListWDesc;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final class k3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f32945a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final p3 f32946b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ListWDesc f32947c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f32948d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f32949e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f32950f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f32951g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f32952h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashMap<ng.c, ng.e> f32953i;
    public final boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f32954k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f32955l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f32956m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f32957n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f32958o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f32959p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f32960q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final Object f32961r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final cc.n f32962s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final AtomicInteger f32963t;
    public ng.c u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f32964v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public long f32965w;

    public static final class a {
        public static boolean a(String str) {
            switch (str.hashCode()) {
                case 113668:
                    return str.equals("sbs");
                case 109237997:
                    return str.equals("sbs_h");
                case 109238001:
                    return str.equals("sbs_l");
                case 109238008:
                    return str.equals("sbs_s");
                default:
                    return false;
            }
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f32966a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f32967b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ k3 f32968c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ ng.c f32969d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ Object f32970e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ Object f32971f;

        public b(WeakReference weakReference, int i10, k3 k3Var, ng.c cVar, List list, Object obj) {
            this.f32966a = weakReference;
            this.f32967b = i10;
            this.f32968c = k3Var;
            this.f32969d = cVar;
            this.f32970e = list;
            this.f32971f = obj;
        }

        /* JADX WARN: Type inference failed for: r3v3, types: [java.lang.Object, java.util.Map] */
        /* JADX WARN: Type inference failed for: r3v6, types: [java.lang.Object, java.util.Map] */
        /* JADX WARN: Type inference failed for: r4v2, types: [java.lang.Object, java.util.List] */
        @Override // java.lang.Runnable
        public final void run() {
            View view;
            k3 k3Var = this.f32968c;
            try {
                WeakReference weakReference = this.f32966a;
                if ((weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) && this.f32967b == k3Var.f32963t.get()) {
                    k3Var.u = this.f32969d;
                    mh.p pVar = (mh.p) k3Var.f32950f.get(2);
                    ?? r10 = this.f32970e;
                    if (pVar != null) {
                        pVar.i(r10);
                    }
                    mh.p pVar2 = (mh.p) k3Var.f32950f.get(2);
                    if (pVar2 != null) {
                        ng.e eVar = k3Var.f32953i.get(this.f32971f);
                        if (eVar == null) {
                            eVar = (ng.e) dc.s.c0(r10);
                        }
                        pVar2.f(eVar, null);
                    }
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f32972a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f32973b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ k3 f32974c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ List f32975d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ Object f32976e;

        public c(WeakReference weakReference, int i10, k3 k3Var, List list, Object obj) {
            this.f32972a = weakReference;
            this.f32973b = i10;
            this.f32974c = k3Var;
            this.f32975d = list;
            this.f32976e = obj;
        }

        /* JADX WARN: Type inference failed for: r0v2, types: [java.lang.Object, java.util.Map] */
        @Override // java.lang.Runnable
        public final void run() {
            mh.p pVar;
            View view;
            k3 k3Var = this.f32974c;
            try {
                WeakReference weakReference = this.f32972a;
                if ((weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) && this.f32973b == k3Var.f32963t.get() && (pVar = (mh.p) k3Var.f32950f.get(3)) != null) {
                    pVar.i(this.f32975d);
                    pVar.f(this.f32976e, null);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f32977a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f32978b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ k3 f32979c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ Object f32980d;

        public d(WeakReference weakReference, int i10, k3 k3Var, Object obj) {
            this.f32977a = weakReference;
            this.f32978b = i10;
            this.f32979c = k3Var;
            this.f32980d = obj;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v2, types: [java.lang.Object, java.util.Map] */
        @Override // java.lang.Runnable
        public final void run() {
            mh.p pVar;
            long jCurrentTimeMillis;
            View view;
            k3 k3Var = this.f32979c;
            try {
                WeakReference weakReference = this.f32977a;
                if ((weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) && this.f32978b == k3Var.f32963t.get() && (pVar = (mh.p) k3Var.f32950f.get(4)) != null) {
                    Object obj = this.f32980d;
                    if (obj instanceof ng.h) {
                        jCurrentTimeMillis = ((ng.h) obj).u();
                    } else if (obj instanceof cc.j) {
                        jCurrentTimeMillis = ((Long) ((cc.j) obj).f5588a).longValue();
                    } else {
                        cc.n nVar = ag.g0.f588c;
                        jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                    }
                    String strL = vh.j1.l(jCurrentTimeMillis);
                    for (Object obj2 : pVar.k()) {
                        cc.j jVar = obj2 instanceof cc.j ? (cc.j) obj2 : null;
                        if (kotlin.jvm.internal.l.a(jVar != null ? jVar.f5589b : null, strL)) {
                            pVar.f(obj2, null);
                        }
                    }
                    obj2 = null;
                    pVar.f(obj2, null);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class e implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f32981a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f32982b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ k3 f32983c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ Object f32984d;

        public e(WeakReference weakReference, int i10, k3 k3Var, Object obj) {
            this.f32981a = weakReference;
            this.f32982b = i10;
            this.f32983c = k3Var;
            this.f32984d = obj;
        }

        /* JADX WARN: Type inference failed for: r0v2, types: [java.lang.Object, java.util.Map] */
        @Override // java.lang.Runnable
        public final void run() {
            mh.p pVar;
            View view;
            k3 k3Var = this.f32983c;
            try {
                WeakReference weakReference = this.f32981a;
                if ((weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) && this.f32982b == k3Var.f32963t.get() && (pVar = (mh.p) k3Var.f32950f.get(3)) != null) {
                    for (Object obj : pVar.k()) {
                        ng.h hVar = obj instanceof ng.h ? (ng.h) obj : null;
                        Long lValueOf = hVar != null ? Long.valueOf(hVar.u()) : null;
                        Object obj2 = this.f32984d;
                        cc.j jVar = obj2 instanceof cc.j ? (cc.j) obj2 : null;
                        if (kotlin.jvm.internal.l.a(lValueOf, jVar != null ? jVar.f5588a : null)) {
                            pVar.f(obj, null);
                        }
                    }
                    obj = null;
                    pVar.f(obj, null);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class f implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ List f32986b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Object f32987c;

        public f(List list, Object obj) {
            this.f32986b = list;
            this.f32987c = obj;
        }

        /* JADX WARN: Type inference failed for: r1v2, types: [java.lang.Object, java.util.Map] */
        @Override // java.lang.Runnable
        public final void run() {
            try {
                mh.p pVar = (mh.p) k3.this.f32950f.get(3);
                if (pVar != null) {
                    pVar.i(this.f32986b);
                    pVar.f(this.f32987c, null);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class g implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ArrayList f32989b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ ng.c f32990c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ List f32991d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ ng.e f32992e;

        public g(ArrayList arrayList, ng.c cVar, List list, ng.e eVar) {
            this.f32989b = arrayList;
            this.f32990c = cVar;
            this.f32991d = list;
            this.f32992e = eVar;
        }

        /* JADX WARN: Type inference failed for: r0v2, types: [java.lang.Object, java.util.Map] */
        /* JADX WARN: Type inference failed for: r2v0, types: [java.lang.Object, java.util.Map] */
        @Override // java.lang.Runnable
        public final void run() {
            k3 k3Var = k3.this;
            try {
                mh.p pVar = (mh.p) k3Var.f32950f.get(1);
                if (pVar != null) {
                    pVar.i(this.f32989b);
                    pVar.f(this.f32990c, null);
                }
                mh.p pVar2 = (mh.p) k3Var.f32950f.get(2);
                if (pVar2 != null) {
                    pVar2.i(this.f32991d);
                    pVar2.f(this.f32992e, null);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:101:0x017b  */
    /* JADX WARN: Code duplicated, block: B:140:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:179:0x025f  */
    /* JADX WARN: Code duplicated, block: B:214:0x02c3  */
    /* JADX WARN: Code duplicated, block: B:58:0x00fa  */
    public k3(Activity activity, p3 p3Var, ListWDesc listWDesc) {
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        Double dValueOf = Double.valueOf(0.4d);
        Double dValueOf2 = Double.valueOf(0.55d);
        Double dValueOf3 = Double.valueOf(0.0d);
        this.f32945a = activity;
        this.f32946b = p3Var;
        this.f32947c = listWDesc;
        String strC = kg.f3.G.c();
        strC = strC == null ? "sbs" : strC;
        this.f32948d = strC;
        int iD = kg.f3.H.d();
        this.f32949e = iD;
        this.f32950f = dc.v.f21756a;
        this.f32951g = 1;
        this.f32953i = new HashMap<>();
        boolean zA = a.a(strC);
        this.j = zA;
        this.f32954k = !zA && kg.f3.I.a();
        this.f32955l = !a.a(strC) && (!xc.l.w(strC, "list", false) || iD < 0 || iD >= 2) && iD != 1;
        switch (strC) {
            case "card_l":
                i10 = R.layout.cell_category_card1;
                break;
            case "card_s":
                i10 = R.layout.cell_category_card2;
                break;
            case "list_s":
                i10 = R.layout.cell_category_row_compact;
                break;
            case "cards_xxs":
                i10 = R.layout.cell_category_card_xt;
                break;
            case "sbs":
                i10 = R.layout.cell_category_sbs;
                break;
            case "sbs_h":
                i10 = R.layout.cell_category_sbs_h;
                break;
            case "sbs_l":
                i10 = R.layout.cell_category_sbs_l;
                break;
            case "sbs_s":
                i10 = R.layout.cell_category_sbs_narrow;
                break;
            case "card_xs":
                i10 = R.layout.cell_category_card3;
                break;
            default:
                i10 = R.layout.cell_category_row;
                break;
        }
        this.f32956m = i10;
        switch (strC) {
            case "card_l":
                i11 = R.layout.cell_channel_card1;
                break;
            case "card_s":
                i11 = R.layout.cell_channel_card2;
                break;
            case "list_s":
                i11 = R.layout.cell_channel_row_compact;
                break;
            case "cards_xxs":
                i11 = R.layout.cell_channel_card_xt;
                break;
            case "sbs":
                i11 = R.layout.cell_channel_sbs;
                break;
            case "sbs_h":
                i11 = R.layout.cell_channel_sbs_h;
                break;
            case "sbs_l":
                i11 = R.layout.cell_channel_sbs_l;
                break;
            case "sbs_s":
                i11 = R.layout.cell_channel_sbs_narrow;
                break;
            case "list_s2":
                i11 = R.layout.cell_channel_row_clear;
                break;
            case "card_xs":
                i11 = R.layout.cell_channel_card3;
                break;
            default:
                i11 = R.layout.cell_channel_row;
                break;
        }
        this.f32957n = i11;
        switch (strC) {
            case "card_l":
                i12 = R.layout.cell_show_card1;
                break;
            case "card_s":
                i12 = R.layout.cell_show_card2;
                break;
            case "list_s":
                i12 = R.layout.cell_show_row_compact;
                break;
            case "cards_xxs":
                i12 = R.layout.cell_show_card_xt;
                break;
            case "sbs":
                i12 = R.layout.cell_show_sbs;
                break;
            case "sbs_h":
                i12 = R.layout.cell_show_sbs_h;
                break;
            case "sbs_l":
                i12 = R.layout.cell_show_sbs_l;
                break;
            case "sbs_s":
                i12 = R.layout.cell_show_sbs_narrow;
                break;
            case "card_xs":
                i12 = R.layout.cell_show_card3;
                break;
            default:
                i12 = R.layout.cell_show_row;
                break;
        }
        this.f32958o = i12;
        switch (strC) {
            case "card_l":
                i13 = R.layout.cell_back_card1;
                break;
            case "card_s":
                i13 = R.layout.cell_back_card2;
                break;
            case "list_s":
                i13 = R.layout.cell_back_row_compact;
                break;
            case "cards_xxs":
                i13 = R.layout.cell_back_card_xt;
                break;
            case "sbs":
                i13 = R.layout.cell_back_row_small;
                break;
            case "sbs_h":
                i13 = R.layout.cell_back_row_h;
                break;
            case "sbs_l":
                i13 = R.layout.cell_back_row_l;
                break;
            case "sbs_s":
                i13 = R.layout.cell_back_row_narrow;
                break;
            case "card_xs":
                i13 = R.layout.cell_back_card3;
                break;
            default:
                i13 = R.layout.cell_back_row;
                break;
        }
        this.f32959p = i13;
        switch (strC) {
            case "card_l":
                i14 = R.layout.cell_day_card1;
                break;
            case "card_s":
                i14 = R.layout.cell_day_card2;
                break;
            case "cards_xxs":
                i14 = R.layout.cell_day_card_xt;
                break;
            case "sbs":
                i14 = R.layout.cell_day_sbs;
                break;
            case "sbs_h":
                i14 = R.layout.cell_day_sbs_h;
                break;
            case "sbs_l":
                i14 = R.layout.cell_day_sbs_l;
                break;
            case "sbs_s":
                i14 = R.layout.cell_day_sbs_narrow;
                break;
            case "card_xs":
                i14 = R.layout.cell_day_card3;
                break;
            default:
                i14 = R.layout.cell_day_row;
                break;
        }
        this.f32960q = i14;
        this.f32961r = dc.b0.g(new cc.j(1, Arrays.asList(dValueOf, Double.valueOf(0.6d), dValueOf3, dValueOf3)), new cc.j(2, Arrays.asList(dValueOf3, dValueOf2, Double.valueOf(0.45d), dValueOf3)), new cc.j(3, Arrays.asList(dValueOf3, dValueOf, dValueOf2, Double.valueOf(0.05d))), new cc.j(4, Arrays.asList(dValueOf3, Double.valueOf(0.35d), dValueOf2, Double.valueOf(0.1d))));
        this.f32962s = new cc.n(new ah.z(15));
        this.f32963t = new AtomicInteger();
    }

    public static void g(View view) {
        view.setOnTouchListener(new f3());
    }

    /* JADX WARN: Type inference failed for: r1v0, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r1v1, types: [java.lang.Object, java.util.Map] */
    public final void a() {
        if (this.j) {
            List list = (List) this.f32961r.get(Integer.valueOf(this.f32951g));
            if (list == null) {
                return;
            }
            int i10 = 0;
            int i11 = 0;
            for (Object obj : this.f32950f.values()) {
                int i12 = i10 + 1;
                if (i10 < 0) {
                    dc.l.N();
                    throw null;
                }
                mh.p pVar = (mh.p) obj;
                double dDoubleValue = ((Number) list.get(i10)).doubleValue();
                if (i10 == this.f32951g - 1) {
                    pVar.f28489k.setAlpha(1.0f);
                    pVar.f28489k.setElevation(16.0f);
                } else {
                    pVar.f28489k.setAlpha(0.95f);
                    pVar.f28489k.setElevation(0.0f);
                }
                int i13 = (int) (((double) this.f32952h) * dDoubleValue);
                RecyclerView recyclerView = pVar.f28489k;
                RecyclerView recyclerView2 = pVar.f28489k;
                FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) recyclerView.getLayoutParams();
                int i14 = layoutParams.leftMargin;
                int i15 = layoutParams.width;
                layoutParams.leftMargin = i11;
                layoutParams.width = i13;
                int i16 = i11 + i13;
                recyclerView2.setVisibility(dDoubleValue > 0.0d ? 0 : 8);
                if (((Boolean) this.f32962s.getValue()).booleanValue() && this.f32964v) {
                    vh.e.d(recyclerView2, i15, i13, i14, i11);
                }
                i11 = i16;
                i10 = i12;
            }
            this.f32964v = true;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void b(boolean z10) {
        ng.c cVar;
        p3 p3Var = this.f32946b;
        ng.c cVar2 = (ng.c) p3Var.f33098n.f5588a;
        if (cVar2 == null) {
            return;
        }
        ah.e2.f761a.getClass();
        List listJ = ah.i0.j(ah.e2.f765e, 3);
        int iIndexOf = listJ.indexOf(cVar2);
        Integer numValueOf = Integer.valueOf(iIndexOf);
        if (iIndexOf == -1) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            int iIntValue = numValueOf.intValue();
            if (z10) {
                int i10 = iIntValue + 1;
                cVar = (ng.c) ((i10 < 0 || i10 >= listJ.size()) ? listJ.get(0) : listJ.get(i10));
            } else {
                int i11 = iIntValue - 1;
                cVar = (ng.c) ((i11 < 0 || i11 >= listJ.size()) ? dc.s.i0(listJ) : listJ.get(i11));
            }
            p3.h(p3Var, cVar, null, null, null, 22);
        }
    }

    public final Object c(List<? extends Object> list, ng.e eVar) {
        Object next;
        ng.h hVar;
        Activity activity = this.f32945a;
        PlayerActivity playerActivity = activity instanceof PlayerActivity ? (PlayerActivity) activity : null;
        if (playerActivity != null) {
            nh.u uVar = playerActivity.f33401o;
            if (uVar == null) {
                uVar = null;
            }
            if (uVar.e() && uVar.f29192d != null) {
                if (kotlin.jvm.internal.l.a(uVar.f29190b.f29043a, eVar != null ? eVar.f29043a : null)) {
                    Iterator<T> it = list.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                        if ((next instanceof ng.h) && (hVar = uVar.f29192d) != null && ((ng.h) next).u() == hVar.u()) {
                            break;
                        }
                    }
                    if (next != null) {
                        return next;
                    }
                }
            }
        }
        for (Object obj : list) {
            if (obj instanceof ng.h) {
                ng.h hVar2 = (ng.h) obj;
                long jU = hVar2.u();
                long jV = hVar2.v();
                cc.n nVar = ag.g0.f588c;
                long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                if (jU <= jCurrentTimeMillis && jCurrentTimeMillis <= jV) {
                    return obj;
                }
            }
        }
        return null;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:24:0x008a  */
    /* JADX WARN: Multi-variable type inference failed */
    public final mh.p<Object> d(final RecyclerView recyclerView, final int i10) {
        cc.j jVar;
        if (i10 != -1) {
            jVar = new cc.j(1, 0);
        } else {
            int i11 = this.f32949e;
            if (i11 == 0) {
                String str = this.f32948d;
                Activity activity = this.f32945a;
                switch (str) {
                    case "card_l":
                        jVar = new cc.j(0, Integer.valueOf(activity.getResources().getDimensionPixelSize(R.dimen.cell_l_width)));
                        break;
                    case "card_s":
                        jVar = new cc.j(0, Integer.valueOf(activity.getResources().getDimensionPixelSize(R.dimen.cell_s_width)));
                        break;
                    case "cards_xxs":
                        jVar = new cc.j(0, Integer.valueOf(activity.getResources().getDimensionPixelSize(R.dimen.cell_xt_width)));
                        break;
                    case "card_xs":
                        jVar = new cc.j(0, Integer.valueOf(activity.getResources().getDimensionPixelSize(R.dimen.cell_t_width)));
                        break;
                    default:
                        jVar = new cc.j(1, 0);
                        break;
                }
            } else {
                jVar = new cc.j(Integer.valueOf(i11), 0);
            }
        }
        int iIntValue = ((Number) jVar.f5588a).intValue();
        int iIntValue2 = ((Number) jVar.f5589b).intValue();
        final View view = this.f32947c.f33736e;
        view.setVisibility(0);
        mh.s sVar = new mh.s(0);
        p3 p3Var = this.f32946b;
        mh.s.a aVar = new mh.s.a(ng.c.class, p3Var.new c());
        ArrayList arrayList = sVar.j;
        arrayList.add(aVar);
        arrayList.add(new mh.s.a(ng.e.class, p3Var.new d()));
        arrayList.add(new mh.s.a(ng.h.class, p3Var.new g()));
        arrayList.add(new mh.s.a(cc.j.class, i10 == 4 ? p3Var.new f() : p3Var.new e()));
        arrayList.add(new mh.s.a(null, p3Var.new b()));
        return new mh.p(recyclerView, null, sVar, p3Var, new pc.l() { // from class: sh.g3
            @Override // pc.l
            public final Object invoke(final Object obj) {
                final k3 k3Var = this.f32795a;
                boolean z10 = k3Var.j;
                p3 p3Var2 = k3Var.f32946b;
                if (z10) {
                    if (i10 == k3Var.f32951g) {
                        cc.n nVar = ag.g0.f588c;
                        if (k3Var.f32965w + ((long) 50) < System.currentTimeMillis() + ag.g0.f586a) {
                            final int iIncrementAndGet = k3Var.f32963t.incrementAndGet();
                            Integer num = 100;
                            ag.g0.c(num.longValue(), new pc.a() { // from class: sh.j3
                                /* JADX WARN: Type inference failed for: r0v36, types: [java.lang.Object, java.util.Map] */
                                /* JADX WARN: Type inference failed for: r1v13, types: [java.lang.Object, java.util.Map] */
                                /* JADX WARN: Type inference failed for: r3v5, types: [java.lang.Object, java.util.Map] */
                                /* JADX WARN: Type inference failed for: r3v8, types: [java.lang.Object, java.util.Map] */
                                @Override // pc.a
                                public final Object invoke() {
                                    Integer num2 = -1;
                                    k3 k3Var2 = k3Var;
                                    AtomicInteger atomicInteger = k3Var2.f32963t;
                                    p3 p3Var3 = k3Var2.f32946b;
                                    int i12 = atomicInteger.get();
                                    int i13 = iIncrementAndGet;
                                    if (i13 != i12) {
                                        return cc.r.f5602a;
                                    }
                                    int i14 = k3Var2.f32951g;
                                    Object obj2 = obj;
                                    if (i14 == 1) {
                                        ng.c cVar = obj2 instanceof ng.c ? (ng.c) obj2 : null;
                                        cc.n nVar2 = ng.b.f29012a;
                                        List listE = ng.b.a(24, k3Var2.f32945a, cVar, null, null) ? dc.u.f21755a : p3Var3.e(cVar);
                                        cc.n nVar3 = ag.g0.f588c;
                                        mh.p pVar = (mh.p) k3Var2.f32950f.get(2);
                                        RecyclerView recyclerView2 = pVar != null ? pVar.f28489k : null;
                                        long jLongValue = num2.longValue();
                                        k3.b bVar = new k3.b(recyclerView2 != null ? new WeakReference(recyclerView2) : null, i13, k3Var2, cVar, listE, obj2);
                                        if (jLongValue <= 0) {
                                            ((Handler) ag.g0.f588c.getValue()).post(bVar);
                                        } else {
                                            ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar, jLongValue);
                                        }
                                    } else if (i14 == 2) {
                                        ng.e eVar = obj2 instanceof ng.e ? (ng.e) obj2 : null;
                                        List<Object> listF = p3Var3.f(eVar);
                                        Object objC = k3Var2.c(listF, eVar);
                                        cc.n nVar4 = ag.g0.f588c;
                                        mh.p pVar2 = (mh.p) k3Var2.f32950f.get(2);
                                        RecyclerView recyclerView3 = pVar2 != null ? pVar2.f28489k : null;
                                        long jLongValue2 = num2.longValue();
                                        k3.c cVar2 = new k3.c(recyclerView3 != null ? new WeakReference(recyclerView3) : null, i13, k3Var2, listF, objC);
                                        if (jLongValue2 <= 0) {
                                            ((Handler) ag.g0.f588c.getValue()).post(cVar2);
                                        } else {
                                            ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar2, jLongValue2);
                                        }
                                    } else if (i14 == 3) {
                                        cc.n nVar5 = ag.g0.f588c;
                                        mh.p pVar3 = (mh.p) k3Var2.f32950f.get(4);
                                        RecyclerView recyclerView4 = pVar3 != null ? pVar3.f28489k : null;
                                        long jLongValue3 = num2.longValue();
                                        k3.d dVar = new k3.d(recyclerView4 != null ? new WeakReference(recyclerView4) : null, i13, k3Var2, obj2);
                                        if (jLongValue3 <= 0) {
                                            ((Handler) ag.g0.f588c.getValue()).post(dVar);
                                        } else {
                                            ((Handler) ag.g0.f588c.getValue()).postDelayed(dVar, jLongValue3);
                                        }
                                    } else if (i14 == 4) {
                                        cc.n nVar6 = ag.g0.f588c;
                                        mh.p pVar4 = (mh.p) k3Var2.f32950f.get(3);
                                        RecyclerView recyclerView5 = pVar4 != null ? pVar4.f28489k : null;
                                        long jLongValue4 = num2.longValue();
                                        k3.e eVar2 = new k3.e(recyclerView5 != null ? new WeakReference(recyclerView5) : null, i13, k3Var2, obj2);
                                        if (jLongValue4 <= 0) {
                                            ((Handler) ag.g0.f588c.getValue()).post(eVar2);
                                        } else {
                                            ((Handler) ag.g0.f588c.getValue()).postDelayed(eVar2, jLongValue4);
                                        }
                                    }
                                    return cc.r.f5602a;
                                }
                            });
                        }
                    }
                    return cc.r.f5602a;
                }
                ShowDescriptionView showDescriptionView = p3Var2.f33092g;
                if (obj == null) {
                    if (showDescriptionView != null) {
                        int i12 = ShowDescriptionView.U;
                        showDescriptionView.c(false);
                    }
                } else if (showDescriptionView != null) {
                    ShowDescriptionView.b(showDescriptionView, obj, null, 14);
                }
                return cc.r.f5602a;
            }
        }, new pc.p() { // from class: sh.h3
            @Override // pc.p
            public final Object invoke(Object obj, Object obj2) {
                int iIntValue3 = ((Integer) obj).intValue();
                int iIntValue4 = ((Integer) obj2).intValue();
                k3 k3Var = this.f32887a;
                if (k3Var.j) {
                    if (i10 != k3Var.f32951g) {
                        return cc.r.f5602a;
                    }
                }
                int height = recyclerView.getHeight();
                final View view2 = view;
                if (iIntValue4 == 0 || iIntValue3 < 0 || iIntValue3 >= iIntValue4 || height < 1) {
                    view2.setAlpha(0.0f);
                } else {
                    ((FrameLayout.LayoutParams) view2.getLayoutParams()).topMargin = (int) ((height / iIntValue4) * iIntValue3);
                    ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.5f, 0.01f);
                    valueAnimatorOfFloat.setDuration(1000L);
                    valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: sh.i3
                        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                        public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                            view2.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                        }
                    });
                    valueAnimatorOfFloat.start();
                }
                return cc.r.f5602a;
            }
        }, new og.y(7), iIntValue, iIntValue2, 194);
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [java.lang.Object, java.util.Map] */
    public final Object e() {
        mh.p pVar = (mh.p) this.f32950f.get(Integer.valueOf(this.f32951g));
        if (pVar != null) {
            return pVar.h();
        }
        return null;
    }

    /* JADX WARN: Type inference failed for: r3v10, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r3v2, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r3v4, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r3v6, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r3v8, types: [java.lang.Object, java.util.Map] */
    public final void f(View view, Object obj, boolean z10) {
        if (!z10 || this.j) {
            return;
        }
        if (obj instanceof ng.c) {
            if (this.f32950f.get(1) != null) {
                g(view);
                return;
            }
            return;
        }
        if (obj instanceof ng.e) {
            if (this.f32950f.get(2) != null) {
                g(view);
            }
        } else if (obj instanceof ng.h) {
            if (this.f32950f.get(3) != null) {
                g(view);
            }
        } else {
            if (!(obj instanceof cc.j)) {
                g(view);
                return;
            }
            if (this.f32950f.get(3) != null) {
                g(view);
            }
            if (this.f32950f.get(4) != null) {
                g(view);
            }
        }
    }

    /* JADX WARN: Type inference failed for: r13v0, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r6v12, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r6v9, types: [java.lang.Object, java.util.Map] */
    public final void h(ng.c cVar, ng.e eVar, Object obj, List<Object> list) {
        Object objH;
        String strF;
        Object obj2;
        ShowDescriptionView showDescriptionView = this.f32946b.f33092g;
        int i10 = 4;
        int i11 = this.f32951g;
        int i12 = cVar == null ? 1 : eVar == null ? 2 : 3;
        this.f32951g = i12;
        mh.p pVar = (mh.p) this.f32950f.get(Integer.valueOf(i12));
        if (pVar == null) {
            return;
        }
        List<T> list2 = pVar.f28487h;
        boolean z10 = this.j;
        if (z10) {
            a();
            int i13 = this.f32951g;
            if (i13 != 2) {
                if (i13 == 3) {
                    if (i11 == 1) {
                        ag.g0.d(new kg.s0(this, cVar, eVar, i10));
                    }
                    ArrayList arrayList = new ArrayList();
                    for (Object obj3 : list) {
                        if (obj3 instanceof cc.j) {
                            arrayList.add(obj3);
                        }
                    }
                    mh.p pVar2 = (mh.p) this.f32950f.get(4);
                    if (pVar2 != null) {
                        pVar2.i(arrayList);
                    }
                    mh.p pVar3 = (mh.p) this.f32950f.get(4);
                    if (pVar3 != null) {
                        int size = arrayList.size();
                        int i14 = 0;
                        while (true) {
                            if (i14 >= size) {
                                obj2 = null;
                                break;
                            }
                            obj2 = arrayList.get(i14);
                            i14++;
                            B b10 = ((cc.j) obj2).f5589b;
                            cc.n nVar = ag.g0.f588c;
                            int i15 = size;
                            if (kotlin.jvm.internal.l.a(b10, vh.j1.l(System.currentTimeMillis() + ag.g0.f586a))) {
                                break;
                            } else {
                                size = i15;
                            }
                        }
                        pVar3.f(obj2, null);
                    }
                }
            } else if (i11 < i13) {
                ag.g0.d(new jg.y0(9, eVar, this));
            }
            if (i11 > this.f32951g && list2.size() == list.size()) {
                if (showDescriptionView != null) {
                    ShowDescriptionView.b(showDescriptionView, pVar.h(), null, 14);
                }
                pVar.e();
                return;
            }
        }
        pVar.i(list);
        int iIndexOf = obj == null ? -1 : list2.indexOf(obj);
        boolean z11 = this.f32954k;
        if (iIndexOf != -1) {
            pVar.g(iIndexOf);
            objH = list2.get(iIndexOf);
        } else {
            int i16 = (z11 || !z10) ? 0 : -1;
            if (i16 < 0 || i16 >= list2.size()) {
                objH = null;
            } else {
                pVar.g(i16);
                objH = list2.get(i16);
            }
        }
        if (showDescriptionView != null) {
            if (objH == null) {
                objH = pVar.h();
            }
            ShowDescriptionView.b(showDescriptionView, objH, null, 14);
        }
        pVar.e();
        if (z11) {
            ListWDesc listWDesc = this.f32947c;
            if (cVar == null || eVar != null) {
                listWDesc.getListHeading().setVisibility(8);
                return;
            }
            listWDesc.getListHeading().setVisibility(0);
            TextView listHeadingText = listWDesc.getListHeadingText();
            if (!jg.d.f25667a || cVar.f29017a.k()) {
                strF = cVar.f29018b;
            } else {
                ah.a.f(20736102105088L, xa.k.f36809a);
                strF = androidx.appcompat.view.menu.r.f(cVar.f29022f, "Sample Category ");
            }
            listHeadingText.setText(strF);
            listWDesc.getListHeadingLeft().setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.d(this, 6));
            listWDesc.getListHeadingRight().setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.e(this, 5));
        }
    }
}
