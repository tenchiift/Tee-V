package sh;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.os.Handler;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import net.steamcrafted.materialiconlib.MaterialIconView;
import studio.scillarium.icon.IconView;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.LiveProgressView;

/* JADX INFO: loaded from: classes4.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f32804a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f32805b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList<c> f32806c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public h4 f32807d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f32808e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f32809f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public mh.p<c> f32810g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Activity f32811h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final cc.n f32812i;
    public final vh.m1.a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public cc.j<gg.a, ? extends pc.a<cc.r>> f32813k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f32814l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public pc.a<cc.r> f32815m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public pc.a<Boolean> f32816n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public pc.a<cc.r> f32817o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public f f32818p;

    public static final class a {
        public static void a(Activity activity, String str, String str2, ag.a0 a0Var, ag.a0 a0Var2, pc.a aVar, pc.a aVar2, int i10) {
            pc.a aVar3 = null;
            String str3 = (i10 & 4) != 0 ? null : str2;
            ag.a0 a0Var3 = (i10 & 8) != 0 ? null : a0Var;
            ag.a0 a0Var4 = (i10 & 16) != 0 ? null : a0Var2;
            pc.a aVar4 = (i10 & 32) != 0 ? null : aVar;
            h hVar = new h(str, aVar3, 6);
            hVar.f32805b = true;
            hVar.f32815m = aVar4;
            h.h(hVar, str3, null, 2);
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes), null, null, false, false, new gg.a(20), null, null, null, null, null, false, null, a0Var3, false, aVar2, 49118);
            h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.no), null, null, false, false, new gg.a(87), null, null, null, null, null, false, null, a0Var4, false, new sh.g(aVar4), 49118);
            hVar.g(activity);
        }
    }

    public static final class b extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final View f32819b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f32820c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f32821d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final IconView f32822e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final MaterialIconView f32823f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final IconView f32824g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final TextView f32825h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final LiveProgressView f32826i;

        public b(View view) {
            super(view);
            this.f32819b = view.findViewById(R.id.menu_item_holder);
            this.f32820c = (TextView) view.findViewById(R.id.bottom_sheet_subtitle_text);
            this.f32821d = (TextView) view.findViewById(R.id.bottom_sheet_item_text);
            this.f32822e = (IconView) view.findViewById(R.id.bottom_sheet_item_icon);
            this.f32823f = (MaterialIconView) view.findViewById(R.id.bottom_sheet_item_material_icon);
            this.f32824g = (IconView) view.findViewById(R.id.bottom_sheet_item_material_icon_side);
            this.f32825h = (TextView) view.findViewById(R.id.bottom_sheet_item_description);
            this.f32826i = (LiveProgressView) view.findViewById(R.id.bottom_sheet_item_progress);
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public CharSequence f32827a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public CharSequence f32828b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public gg.a f32829c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public CharSequence f32830d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f32831e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public o7.t f32832f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public pc.l<? super c, cc.r> f32833g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f32834h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f32835i;
        public Integer j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public gg.a f32836k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public Integer f32837l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public Integer f32838m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public boolean f32839n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public ag.a0 f32840o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public pc.a<cc.r> f32841p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public boolean f32842q = true;

        public final void a(boolean z10) {
            this.f32835i = true;
            boolean z11 = vh.m1.f35931a;
            this.j = Integer.valueOf(vh.m1.h(z10));
        }
    }

    public final class d implements View.OnKeyListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public mh.p<c> f32843a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f32844b;

        public static final class a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ c f32846a;

            public a(c cVar) {
                this.f32846a = cVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                try {
                    pc.a<cc.r> aVar = this.f32846a.f32841p;
                    if (aVar != null) {
                        aVar.invoke();
                    }
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            }
        }

        public d() {
        }

        @Override // android.view.View.OnKeyListener
        public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
            h hVar = h.this;
            if (!hVar.j.a(i10, keyEvent)) {
                if (keyEvent.getAction() == 0) {
                    if (!Arrays.asList(21, 22).contains(Integer.valueOf(i10))) {
                        Set<Integer> set = vh.k0.f35915a;
                        if (set.contains(Integer.valueOf(i10)) && keyEvent.getRepeatCount() > 0) {
                            mh.p<c> pVar = this.f32843a;
                            if (pVar == null) {
                                pVar = null;
                            }
                            c cVar = (c) pVar.h();
                            if ((cVar != null ? cVar.f32841p : null) != null && set.contains(Integer.valueOf(i10))) {
                                hVar.f();
                                cc.n nVar = ag.g0.f588c;
                                Integer num = -1;
                                long jLongValue = num.longValue();
                                a aVar = new a(cVar);
                                if (jLongValue <= 0) {
                                    ((Handler) ag.g0.f588c.getValue()).post(aVar);
                                    return true;
                                }
                                ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar, jLongValue);
                                return true;
                            }
                        } else if (!vh.k0.f35917c.contains(Integer.valueOf(i10))) {
                            this.f32844b = false;
                            return false;
                        }
                    } else if (keyEvent.getRepeatCount() == 0) {
                        this.f32844b = true;
                        return true;
                    }
                } else if (keyEvent.getAction() == 1) {
                    boolean z10 = this.f32844b;
                    if (z10 && i10 == 21 && !hVar.f32805b) {
                        hVar.c();
                        return true;
                    }
                    if (z10 && i10 == 22 && hVar.f32805b) {
                        hVar.c();
                        return true;
                    }
                    if (vh.k0.f35917c.contains(Integer.valueOf(i10))) {
                        hVar.c();
                        return true;
                    }
                }
                return false;
            }
            return true;
        }
    }

    public final class e implements mh.b<b, c> {

        public static final class a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ h f32848a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ b f32849b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ c f32850c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ ag.a0 f32851d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final /* synthetic */ c f32852e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public final /* synthetic */ e f32853f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public final /* synthetic */ b f32854g;

            public a(h hVar, b bVar, c cVar, ag.a0 a0Var, c cVar2, e eVar, b bVar2) {
                this.f32848a = hVar;
                this.f32849b = bVar;
                this.f32850c = cVar;
                this.f32851d = a0Var;
                this.f32852e = cVar2;
                this.f32853f = eVar;
                this.f32854g = bVar2;
            }

            @Override // java.lang.Runnable
            public final void run() {
                c cVar = this.f32850c;
                h hVar = this.f32848a;
                try {
                    h4 h4Var = hVar.f32807d;
                    if (h4Var != null) {
                        w4 w4Var = h4Var.f32751b;
                        if (w4Var == null) {
                            w4Var = null;
                        }
                        if (w4Var != null && w4Var.isShowing() && kotlin.jvm.internal.l.a(this.f32849b.f32821d.getText(), cVar.f32828b)) {
                            cc.n nVar = ag.g0.f588c;
                            if ((System.currentTimeMillis() + ag.g0.f586a) - hVar.f32814l <= this.f32851d.f565a) {
                                this.f32853f.a(this.f32854g, cVar);
                                return;
                            }
                            Activity activity = hVar.f32811h;
                            if (activity == null) {
                                activity = null;
                            }
                            h.a(hVar, activity, this.f32852e);
                        }
                    }
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            }
        }

        public static final class b implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ c f32855a;

            public b(c cVar) {
                this.f32855a = cVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                try {
                    pc.a<cc.r> aVar = this.f32855a.f32841p;
                    if (aVar != null) {
                        aVar.invoke();
                    }
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            }
        }

        public e() {
        }

        @Override // mh.b
        public final int b() {
            return R.layout.bottom_sheet_grid_item;
        }

        @Override // mh.b
        public final RecyclerView.d0 c(View view) {
            return new b(view);
        }

        @Override // mh.b
        public final /* bridge */ /* synthetic */ void d(RecyclerView.d0 d0Var) {
        }

        @Override // mh.b
        /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
        public final void a(final b bVar, final c cVar) {
            CharSequence charSequence;
            CharSequence string;
            final h hVar = h.this;
            cc.n nVar = hVar.f32812i;
            Integer num = cVar.f32838m;
            if (num != null) {
                bVar.f32819b.setBackgroundColor(num.intValue());
            }
            if (cVar.f32827a != null) {
                View view = bVar.itemView;
                TextView textView = bVar.f32820c;
                view.setEnabled(false);
                bVar.itemView.setFocusable(false);
                bVar.itemView.setFocusableInTouchMode(false);
                textView.setVisibility(0);
                textView.setText(cVar.f32827a);
                bVar.f32821d.setVisibility(8);
                bVar.f32822e.setVisibility(8);
                bVar.f32823f.setVisibility(8);
                bVar.f32824g.setVisibility(8);
                bVar.f32825h.setVisibility(8);
            } else {
                View view2 = bVar.itemView;
                TextView textView2 = bVar.f32821d;
                TextView textView3 = bVar.f32825h;
                IconView iconView = bVar.f32824g;
                MaterialIconView materialIconView = bVar.f32823f;
                IconView iconView2 = bVar.f32822e;
                int i10 = 1;
                view2.setEnabled(true);
                bVar.itemView.setFocusable(true);
                bVar.itemView.setFocusableInTouchMode(true);
                bVar.f32820c.setVisibility(8);
                textView2.setVisibility(0);
                if (cVar.f32834h) {
                    charSequence = "✓ " + ((Object) cVar.f32828b);
                } else {
                    charSequence = cVar.f32828b;
                }
                textView2.setText(charSequence);
                if (cVar.f32831e) {
                    i10 = 2;
                } else if (cVar.f32835i) {
                    Integer num2 = cVar.j;
                    int i11 = vh.m1.f35933c;
                    if (num2 == null || num2.intValue() != i11) {
                        i10 = 3;
                    }
                } else {
                    i10 = 0;
                }
                gg.a aVar = cVar.f32831e ? new gg.a(21) : cVar.f32829c;
                if (aVar == null) {
                    iconView2.setVisibility(8);
                } else {
                    iconView2.setVisibility(0);
                    Integer num3 = cVar.f32837l;
                    iconView2.setColorFilter(num3 != null ? num3.intValue() : ((Number) ((List) nVar.getValue()).get(i10)).intValue());
                    iconView2.m470setIcongaSuzFI(aVar);
                }
                if (cVar.j == null) {
                    materialIconView.setVisibility(8);
                } else {
                    materialIconView.setVisibility(0);
                    Integer num4 = cVar.f32837l;
                    materialIconView.setColor(num4 != null ? num4.intValue() : ((Number) ((List) nVar.getValue()).get(i10)).intValue());
                    materialIconView.setIcon(cVar.j);
                }
                if (cVar.f32836k == null) {
                    iconView.setVisibility(8);
                } else {
                    iconView.setVisibility(0);
                    iconView.m470setIcongaSuzFI(cVar.f32836k);
                }
                if (cVar.f32831e) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium);
                } else {
                    string = cVar.f32830d;
                }
                if (string == null) {
                    textView3.setVisibility(8);
                } else {
                    textView3.setText(string);
                    textView3.setVisibility(0);
                }
            }
            View view3 = bVar.itemView;
            LiveProgressView liveProgressView = bVar.f32826i;
            view3.setOnClickListener(new View.OnClickListener() { // from class: sh.i
                @Override // android.view.View.OnClickListener
                public final void onClick(View view4) {
                    h.e eVar = this;
                    h.b bVar3 = bVar;
                    h hVar2 = hVar;
                    Activity activity = hVar2.f32811h;
                    if (activity == null) {
                        activity = null;
                    }
                    h.a(hVar2, activity, cVar);
                    h.c cVar2 = cVar;
                    pc.l<? super h.c, cc.r> lVar = cVar2.f32833g;
                    if (lVar != null) {
                        try {
                            lVar.invoke(cVar2);
                            eVar.a(bVar3, cVar2);
                        } catch (Exception e10) {
                            ag.g0.b(e10, null);
                        }
                    }
                }
            });
            bVar.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: sh.j
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view4) {
                    h.c cVar2 = cVar;
                    if (cVar2.f32841p == null) {
                        return false;
                    }
                    hVar.f();
                    cc.n nVar2 = ag.g0.f588c;
                    Integer num5 = -1;
                    long jLongValue = num5.longValue();
                    h.e.b bVar3 = new h.e.b(cVar2);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(bVar3);
                        return true;
                    }
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar3, jLongValue);
                    return true;
                }
            });
            ag.a0 a0Var = cVar.f32840o;
            if (a0Var == null) {
                liveProgressView.setVisibility(8);
                return;
            }
            liveProgressView.setVisibility(0);
            cc.n nVar2 = ag.g0.f588c;
            liveProgressView.a(Float.valueOf((((System.currentTimeMillis() + ag.g0.f586a) - hVar.f32814l) * 100.0f) / a0Var.f565a));
            Integer num5 = 50;
            long jLongValue = num5.longValue();
            a aVar2 = new a(hVar, bVar, cVar, a0Var, cVar, this, bVar);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(aVar2);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar2, jLongValue);
            }
        }
    }

    public final class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final View f32856a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final TextView f32857b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f32858c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final View f32859d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final View f32860e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final IconView f32861f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final RecyclerView f32862g;

        public f(h hVar, w4 w4Var) {
            this.f32856a = w4Var.findViewById(R.id.click_catcher);
            this.f32857b = (TextView) w4Var.findViewById(R.id.bottom_sheet_title);
            this.f32858c = (TextView) w4Var.findViewById(R.id.bottom_sheet_status);
            this.f32859d = w4Var.findViewById(R.id.bottom_sheet_back_icon);
            View viewFindViewById = w4Var.findViewById(R.id.back);
            this.f32860e = viewFindViewById;
            IconView iconView = (IconView) w4Var.findViewById(R.id.extra_btn);
            this.f32861f = iconView;
            RecyclerView recyclerView = (RecyclerView) w4Var.findViewById(R.id.bottom_sheet_grid);
            this.f32862g = recyclerView;
            e eVar = hVar.new e();
            d dVar = hVar.new d();
            mh.p<c> pVar = new mh.p(recyclerView, eVar, null, dVar, null, null, new kg.e2(28), 0, 0, 1716);
            hVar.f32810g = pVar;
            dVar.f32843a = pVar;
            boolean z10 = kg.a.f26494a;
            boolean z11 = vh.m1.f35931a;
            vh.m1.a(viewFindViewById);
            if (iconView != null) {
                vh.m1.a(iconView);
            }
        }
    }

    public static final class g implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ cc.j f32863a;

        public g(cc.j jVar) {
            this.f32863a = jVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                ((pc.a) this.f32863a.f5589b).invoke();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX INFO: renamed from: sh.h$h, reason: collision with other inner class name */
    public static final class RunnableC0344h implements Runnable {
        public RunnableC0344h() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                pc.a<cc.r> aVar = h.this.f32815m;
                if (aVar != null) {
                    aVar.invoke();
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class i implements Runnable {
        public i() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                mh.p<c> pVar = h.this.f32810g;
                if (pVar == null) {
                    pVar = null;
                }
                pVar.e();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public h() {
        this((String) null, (pc.a) (0 == true ? 1 : 0), 7);
    }

    public /* synthetic */ h(String str, pc.a aVar, int i10) {
        this((i10 & 1) != 0 ? null : str, (i10 & 4) == 0, (i10 & 2) != 0 ? null : aVar);
    }

    public h(String str, boolean z10, pc.a aVar) {
        this.f32804a = str;
        this.f32805b = z10;
        this.f32806c = new ArrayList<>();
        this.f32808e = new ArrayList();
        this.f32809f = " ";
        this.f32812i = new cc.n(new ah.p1(this, 12));
        this.j = new vh.m1.a();
        this.f32815m = aVar;
    }

    public static final void a(h hVar, Activity activity, c cVar) {
        boolean z10 = false;
        if (cVar.f32842q && cVar.f32833g == null) {
            z10 = true;
        }
        if (z10) {
            hVar.f();
        }
        if (cVar.f32831e) {
            ah.a.f(26431228739584L, xa.k.f36809a);
            wh.n0 n0Var = kg.v0.f26937d;
            if (n0Var != null) {
                n0Var.invoke(activity);
                return;
            }
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            studio.scillarium.ottnavigator.b.a.b().b();
            HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
            boolean z11 = vh.m1.f35931a;
            a3.c.e(R.string.feature_requires_premium, activity, null);
            return;
        }
        if (!z10) {
            o7.t tVar = cVar.f32832f;
            if (tVar != null) {
                tVar.c();
                return;
            }
            return;
        }
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        k kVar = new k(cVar);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(kVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(kVar, jLongValue);
        }
    }

    /* JADX WARN: Code duplicated, block: B:75:0x00d6  */
    public static void d(h hVar, CharSequence charSequence, CharSequence charSequence2, pc.l lVar, boolean z10, boolean z11, gg.a aVar, Integer num, gg.a aVar2, Integer num2, Integer num3, Boolean bool, boolean z12, pc.a aVar3, ag.a0 a0Var, boolean z13, pc.a aVar4, int i10) {
        boolean zBooleanValue;
        Boolean bool2 = Boolean.TRUE;
        CharSequence charSequence3 = (i10 & 2) != 0 ? null : charSequence2;
        pc.l lVar2 = (i10 & 4) != 0 ? null : lVar;
        boolean z14 = (i10 & 8) != 0 ? false : z10;
        boolean z15 = (i10 & 16) != 0 ? false : z11;
        gg.a aVar5 = (i10 & 32) != 0 ? null : aVar;
        Integer numValueOf = (i10 & 64) != 0 ? null : num;
        gg.a aVar6 = (i10 & 128) != 0 ? null : aVar2;
        Integer num4 = (i10 & 256) != 0 ? null : num2;
        Integer num5 = (i10 & 512) != 0 ? null : num3;
        Boolean bool3 = (i10 & 1024) != 0 ? null : bool;
        boolean z16 = (i10 & 2048) != 0 ? false : z12;
        pc.a aVar7 = (i10 & 4096) != 0 ? null : aVar3;
        if ((i10 & 8192) != 0) {
            bool2 = null;
        }
        ag.a0 a0Var2 = (i10 & 16384) != 0 ? null : a0Var;
        boolean z17 = (i10 & 32768) != 0 ? true : z13;
        hVar.getClass();
        if (z15) {
            boolean z18 = kg.a.f26494a;
        }
        c cVar = new c();
        Boolean bool4 = bool2;
        cVar.f32828b = charSequence;
        cVar.f32830d = charSequence3;
        cVar.f32832f = new o7.t(aVar4);
        cVar.f32833g = lVar2;
        cVar.f32834h = z14;
        cVar.f32829c = aVar5;
        if (bool3 == null) {
            zBooleanValue = true;
        } else {
            zBooleanValue = true;
            cVar.f32835i = true;
            boolean z19 = vh.m1.f35931a;
            numValueOf = Integer.valueOf(vh.m1.h(bool3.booleanValue()));
        }
        cVar.j = numValueOf;
        cVar.f32836k = aVar6;
        cVar.f32837l = num4;
        cVar.f32838m = num5;
        cVar.f32839n = z16;
        cVar.f32841p = aVar7;
        if (bool4 != null) {
            zBooleanValue = bool4.booleanValue();
        } else if (z15) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l()) {
                zBooleanValue = false;
            }
        } else {
            zBooleanValue = false;
        }
        cVar.f32831e = zBooleanValue;
        cVar.f32840o = a0Var2;
        cVar.f32842q = z17;
        hVar.f32806c.add(cVar);
    }

    public static void h(h hVar, String str, Integer num, int i10) {
        String string;
        if ((i10 & 1) != 0) {
            str = null;
        }
        if ((i10 & 2) != 0) {
            num = null;
        }
        ArrayList arrayList = hVar.f32808e;
        if (str != null) {
            arrayList.add(str);
            return;
        }
        if (num != null) {
            int iIntValue = num.intValue();
            if (iIntValue == 0) {
                string = "";
            } else {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                string = studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
            }
            arrayList.add(string);
        }
    }

    /* JADX WARN: Code duplicated, block: B:53:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:56:0x00e3  */
    /* JADX WARN: Multi-variable type inference failed */
    public final void b() {
        Activity activity;
        Activity activity2;
        CharSequence charSequenceR;
        c cVar;
        cc.n nVar = ag.g0.f588c;
        this.f32814l = System.currentTimeMillis() + ag.g0.f586a;
        f fVar = this.f32818p;
        if (fVar == null) {
            fVar = null;
        }
        fVar.f32856a.setOnClickListener(new sh.e(this, 0));
        String str = this.f32804a;
        if (str != null) {
            f fVar2 = this.f32818p;
            if (fVar2 == null) {
                fVar2 = null;
            }
            fVar2.f32857b.setText(str);
            f fVar3 = this.f32818p;
            if (fVar3 == null) {
                fVar3 = null;
            }
            fVar3.f32857b.setVisibility(0);
        } else {
            f fVar4 = this.f32818p;
            if (fVar4 == null) {
                fVar4 = null;
            }
            fVar4.f32857b.setVisibility(8);
        }
        f fVar5 = this.f32818p;
        if (fVar5 == null) {
            fVar5 = null;
        }
        TextView textView = fVar5.f32858c;
        ArrayList arrayList = this.f32808e;
        textView.setVisibility(!arrayList.isEmpty() ? 0 : 8);
        f fVar6 = this.f32818p;
        if (fVar6 == null) {
            fVar6 = null;
        }
        TextView textView2 = fVar6.f32858c;
        int i10 = 1;
        if (arrayList.isEmpty()) {
            charSequenceR = "";
        } else if (arrayList.size() == 1) {
            charSequenceR = (CharSequence) dc.s.b0(arrayList);
        } else if (arrayList.size() > 10) {
            charSequenceR = dc.s.h0(arrayList, "; ", null, null, null, 62);
        } else {
            boolean z10 = vh.m1.f35931a;
            Activity activity3 = this.f32811h;
            if (activity3 == null) {
                activity3 = null;
            }
            if (vh.m1.y(activity3)) {
                charSequenceR = dc.s.h0(arrayList, this.f32809f, null, null, null, 62);
            } else if (arrayList.isEmpty()) {
                boolean z11 = vh.m1.f35931a;
                String str2 = this.f32809f;
                activity = this.f32811h;
                if (activity == null) {
                    activity = null;
                }
                int iC = vh.m1.c(R.attr.fg_normal, activity);
                activity2 = this.f32811h;
                if (activity2 == null) {
                    activity2 = null;
                }
                charSequenceR = vh.m1.r(arrayList, str2, iC, vh.m1.c(R.attr.bg_dark, activity2), Double.valueOf(0.6d), null, 144);
            } else {
                int size = arrayList.size();
                int i11 = 0;
                while (true) {
                    if (i11 < size) {
                        Object obj = arrayList.get(i11);
                        i11++;
                        if (((String) obj).length() > 25) {
                            charSequenceR = dc.s.h0(arrayList, this.f32809f, null, null, null, 62);
                        }
                    } else {
                        boolean z12 = vh.m1.f35931a;
                        String str3 = this.f32809f;
                        activity = this.f32811h;
                        if (activity == null) {
                            activity = null;
                        }
                        int iC2 = vh.m1.c(R.attr.fg_normal, activity);
                        activity2 = this.f32811h;
                        if (activity2 == null) {
                            activity2 = null;
                        }
                        charSequenceR = vh.m1.r(arrayList, str3, iC2, vh.m1.c(R.attr.bg_dark, activity2), Double.valueOf(0.6d), null, 144);
                    }
                }
            }
        }
        textView2.setText(charSequenceR);
        mh.p<c> pVar = this.f32810g;
        if (pVar == null) {
            pVar = null;
        }
        ArrayList<c> arrayList2 = this.f32806c;
        pVar.i(arrayList2);
        mh.p<c> pVar2 = this.f32810g;
        if (pVar2 == null) {
            pVar2 = null;
        }
        int size2 = arrayList2.size();
        int i12 = 0;
        do {
            if (i12 >= size2) {
                cVar = null;
                break;
            } else {
                cVar = arrayList2.get(i12);
                i12++;
            }
        } while (!cVar.f32839n);
        c cVar2 = cVar;
        if (cVar2 == null) {
            cVar2 = (c) dc.s.c0(arrayList2);
        }
        pVar2.f(cVar2, null);
        if (this.f32804a == null && this.f32805b) {
            f fVar7 = this.f32818p;
            if (fVar7 == null) {
                fVar7 = null;
            }
            fVar7.f32860e.setVisibility(8);
        } else {
            f fVar8 = this.f32818p;
            if (fVar8 == null) {
                fVar8 = null;
            }
            fVar8.f32860e.setVisibility(0);
            f fVar9 = this.f32818p;
            if (fVar9 == null) {
                fVar9 = null;
            }
            fVar9.f32860e.setOnClickListener(new oh.m2(this, 2));
            f fVar10 = this.f32818p;
            if (fVar10 == null) {
                fVar10 = null;
            }
            fVar10.f32860e.setOnKeyListener(new oh.w2(this, i10));
        }
        f fVar11 = this.f32818p;
        IconView iconView = (fVar11 != null ? fVar11 : null).f32861f;
        if (iconView != null) {
            final cc.j<gg.a, ? extends pc.a<cc.r>> jVar = this.f32813k;
            if (jVar == null) {
                iconView.setVisibility(8);
                return;
            }
            iconView.setVisibility(0);
            iconView.m470setIcongaSuzFI((gg.a) jVar.f5588a);
            iconView.setOnClickListener(new View.OnClickListener() { // from class: sh.f
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f32781a.f();
                    cc.n nVar2 = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    h.g gVar = new h.g(jVar);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(gVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(gVar, jLongValue);
                    }
                }
            });
        }
    }

    public final void c() {
        if (this.f32815m == null && this.f32816n == null) {
            f();
            return;
        }
        pc.a<Boolean> aVar = this.f32816n;
        if (aVar != null && !((Boolean) aVar.invoke()).booleanValue()) {
            f();
            return;
        }
        if (this.f32815m != null) {
            f();
            cc.n nVar = ag.g0.f588c;
            Integer num = 50;
            long jLongValue = num.longValue();
            RunnableC0344h runnableC0344h = new RunnableC0344h();
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(runnableC0344h);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(runnableC0344h, jLongValue);
            }
        }
    }

    public final void e() {
        this.f32806c.clear();
        this.f32808e.clear();
        mh.p<c> pVar = this.f32810g;
        if (pVar == null) {
            pVar = null;
        }
        List<T> list = pVar.f28487h;
        int size = list.size();
        list.clear();
        pVar.f28488i.notifyItemRangeRemoved(0, size);
        this.f32813k = null;
        this.f32815m = null;
        this.f32816n = null;
        this.f32817o = null;
    }

    public final void f() {
        try {
            h4 h4Var = this.f32807d;
            if (h4Var != null) {
                w4 w4Var = h4Var.f32751b;
                if (w4Var == null) {
                    w4Var = null;
                }
                if (w4Var != null) {
                    w4Var.dismiss();
                }
            }
        } catch (Exception unused) {
            cc.n nVar = ag.g0.f588c;
        }
    }

    @SuppressLint({"InflateParams"})
    public final void g(Activity activity) {
        Integer num = 120;
        ArrayList<c> arrayList = this.f32806c;
        if (!arrayList.isEmpty()) {
            ArrayList arrayList2 = new ArrayList();
            int size = arrayList.size();
            int i10 = 0;
            int i11 = 0;
            while (i11 < size) {
                c cVar = arrayList.get(i11);
                i11++;
                if (cVar.f32827a != null) {
                    arrayList2.add(cVar);
                }
            }
            ArrayList arrayList3 = new ArrayList(dc.m.O(arrayList2));
            int size2 = arrayList2.size();
            int i12 = 0;
            while (i12 < size2) {
                Object obj = arrayList2.get(i12);
                i12++;
                arrayList3.add(Integer.valueOf(arrayList.indexOf((c) obj)));
            }
            if (!arrayList3.isEmpty()) {
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                int size3 = arrayList3.size();
                while (i10 < size3) {
                    Object obj2 = arrayList3.get(i10);
                    i10++;
                    int iIntValue = ((Number) obj2).intValue();
                    if (arrayList3.contains(Integer.valueOf(iIntValue + 1)) || iIntValue == arrayList.size() - 1) {
                        linkedHashSet.add(Integer.valueOf(iIntValue));
                    }
                }
                Iterator it = dc.s.p0(linkedHashSet).iterator();
                while (it.hasNext()) {
                    arrayList.remove(((Number) it.next()).intValue());
                }
            }
        }
        if (arrayList.isEmpty()) {
            f();
            pc.a<cc.r> aVar = this.f32817o;
            if (aVar != null) {
                aVar.invoke();
                return;
            }
            return;
        }
        this.f32811h = activity;
        if (this.f32807d != null) {
            vh.e.a(num.longValue(), new dh.h(this, 12));
            b();
            mh.p<c> pVar = this.f32810g;
            (pVar != null ? pVar : null).e();
            return;
        }
        h4 h4Var = new h4(this.f32805b, new dh.i(this, 10));
        this.f32807d = h4Var;
        h4Var.m(activity);
        w4 w4Var = this.f32807d.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        Window window = w4Var.getWindow();
        View decorView = window != null ? window.getDecorView() : null;
        long jLongValue = num.longValue();
        boolean z10 = this.f32805b;
        vh.e.c(decorView, jLongValue, !z10, z10, 12);
    }

    public final void i(String str) {
        c cVar = new c();
        cVar.f32827a = str;
        this.f32806c.add(cVar);
    }
}
