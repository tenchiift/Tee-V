package sh;

import ah.e2;
import ah.z4;
import android.app.Activity;
import android.app.Dialog;
import android.graphics.drawable.ColorDrawable;
import android.os.Handler;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.applovin.impl.e9;
import com.applovin.impl.v8;
import com.applovin.impl.ya;
import com.applovin.impl.za;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicInteger;
import kg.g3;
import net.steamcrafted.materialiconlib.MaterialIconView;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ChannelIconView;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final class r2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f33215a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f33216b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f33217c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f33218d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final pc.a<cc.r> f33219e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final pc.l<Object, Boolean> f33220f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Dialog f33221g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final c f33222h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AtomicInteger f33223i;
    public List<String> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ag.z<String, ag.y<Object>> f33224k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f33225l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public List<String> f33226m;

    public final class a extends mh.a<b, Object> {
        public a() {
            super(R.layout.d_search_item, new oh.r1(r2.this, 3));
        }

        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, final Object obj) {
            ng.c cVar;
            b bVar = (b) d0Var;
            boolean z10 = obj instanceof ng.e;
            final r2 r2Var = r2.this;
            if (z10) {
                bVar.f33228b.setVisibility(0);
                ng.e eVar = (ng.e) obj;
                bVar.f33228b.c(eVar);
                TextView textView = bVar.f33229c;
                String strDisplayName = eVar.displayName();
                ah.e2.f761a.getClass();
                textView.setText(strDisplayName + " — " + ah.i0.u(ah.e2.f765e, eVar, false, 0L, 6).r());
                TextView textView2 = bVar.f33230d;
                ng.c cVar2 = eVar.f29048f;
                textView2.setText(dc.s.h0(dc.k.v(new String[]{"📺", cVar2 != null ? cVar2.f29018b : null}), " » ", null, null, null, 62));
            } else if (obj instanceof ng.h) {
                ah.e2.f761a.getClass();
                ng.h hVar = (ng.h) obj;
                ng.e eVarH = ah.i0.h(ah.e2.f765e, hVar.f29064a);
                if (eVarH != null) {
                    bVar.f33228b.setVisibility(0);
                    bVar.f33228b.c(eVarH);
                } else {
                    bVar.f33228b.setVisibility(4);
                }
                bVar.f33229c.setText(androidx.appcompat.app.s.f(hVar.r(), " — ", vh.j1.j.get().format(Long.valueOf(vh.j1.k(hVar.u()))), ", ", vh.j1.d(hVar.u(), r2Var.f33215a.getResources())));
                bVar.f33230d.setText(dc.s.h0(dc.k.v(new String[]{"⏲", (eVarH == null || (cVar = eVarH.f29048f) == null) ? null : cVar.f29018b, eVarH != null ? eVarH.displayName() : null}), " » ", null, null, null, 62));
            } else if (obj instanceof jh.j) {
                bVar.f33228b.setVisibility(0);
                jh.j jVar = (jh.j) obj;
                bVar.f33228b.b(jVar.f25967c.f22882p);
                bVar.f33229c.setText(jVar.f25967c.e());
                bVar.f33230d.setText(dc.s.h0(jVar.l(), " » ", null, null, new og.z(6), 30));
            }
            bVar.itemView.setOnClickListener(new p2(0, r2Var, obj));
            bVar.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: sh.q2
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    r2.a(r2Var, obj);
                    return true;
                }
            });
        }
    }

    public final class b extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ChannelIconView f33228b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f33229c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f33230d;

        public b(View view) {
            super(view);
            this.f33228b = (ChannelIconView) view.findViewById(R.id.search_item_icon);
            this.f33229c = (TextView) view.findViewById(R.id.search_item_title);
            this.f33230d = (TextView) view.findViewById(R.id.search_item_subtitle);
        }
    }

    public final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final View f33231a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final View f33232b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final View f33233c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f33234d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final TextView f33235e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final View f33236f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final View f33237g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final ShowDescriptionView f33238h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final View f33239i;
        public final View j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final View f33240k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final TextView f33241l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final View f33242m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final TextView f33243n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public final View f33244o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public final TextView f33245p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public final View f33246q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public final TextView f33247r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public final View f33248s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public final TextView f33249t;
        public final View u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public final TextView f33250v;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public final mh.p<Object> f33251w;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public final AtomicInteger f33252x;

        public static final class a implements pc.l<List<? extends String>, cc.r> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ r2 f33253a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ c f33254b;

            public a(c cVar, r2 r2Var) {
                this.f33253a = r2Var;
                this.f33254b = cVar;
            }

            @Override // pc.l
            public final Object invoke(Object obj) {
                List<String> list = (List) obj;
                r2 r2Var = this.f33253a;
                c cVar = r2Var.f33222h;
                cVar.f33234d = dc.s.h0(list, "; ", null, null, null, 62);
                cVar.f33235e.setText(this.f33254b.f33234d);
                r2Var.d(list, false);
                return cc.r.f5602a;
            }
        }

        public static final class b implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ int f33255a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ c f33256b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ String f33257c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ r2 f33258d;

            public b(int i10, c cVar, String str, r2 r2Var) {
                this.f33255a = i10;
                this.f33256b = cVar;
                this.f33257c = str;
                this.f33258d = r2Var;
            }

            @Override // java.lang.Runnable
            public final void run() {
                String str = this.f33257c;
                c cVar = this.f33256b;
                try {
                    if (this.f33255a == cVar.f33252x.get()) {
                        cVar.f33234d = str;
                        cVar.f33235e.setText(str);
                        this.f33258d.d(xc.n.X(str, new String[]{com.huawei.openalliance.ad.constant.w.aG}, 0, 6), true);
                    }
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            }
        }

        /* JADX INFO: renamed from: sh.r2$c$c, reason: collision with other inner class name */
        public static final class RunnableC0346c implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ r2 f33259a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ c f33260b;

            public RunnableC0346c(c cVar, r2 r2Var) {
                this.f33259a = r2Var;
                this.f33260b = cVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                try {
                    r2 r2Var = this.f33259a;
                    new q4(r2Var.f33215a, new a(this.f33260b, r2Var));
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            }
        }

        public c(final r2 r2Var) {
            int i10;
            int i11;
            Dialog dialog = r2Var.f33221g;
            View viewFindViewById = dialog.findViewById(R.id.search_root_layer);
            this.f33231a = viewFindViewById;
            View viewFindViewById2 = dialog.findViewById(R.id.btn_speak);
            this.f33232b = viewFindViewById2;
            View viewFindViewById3 = dialog.findViewById(R.id.btn_recent);
            this.f33233c = viewFindViewById3;
            this.f33234d = "";
            TextView textView = (TextView) dialog.findViewById(R.id.field_search_query);
            this.f33235e = textView;
            this.f33236f = dialog.findViewById(R.id.search_no_data);
            RecyclerView recyclerView = (RecyclerView) dialog.findViewById(R.id.search_results);
            this.f33237g = dialog.findViewById(R.id.search_results_block);
            ShowDescriptionView showDescriptionView = (ShowDescriptionView) dialog.findViewById(R.id.item_desc_r);
            this.f33238h = showDescriptionView;
            View viewFindViewById4 = dialog.findViewById(R.id.hide_button);
            this.f33239i = viewFindViewById4;
            View viewFindViewById5 = dialog.findViewById(R.id.btn_config);
            this.j = viewFindViewById5;
            View viewFindViewById6 = dialog.findViewById(R.id.search_filter_all);
            this.f33240k = viewFindViewById6;
            this.f33241l = (TextView) viewFindViewById6.findViewById(R.id.item_count);
            View viewFindViewById7 = dialog.findViewById(R.id.search_filter_live);
            this.f33242m = viewFindViewById7;
            this.f33243n = (TextView) viewFindViewById7.findViewById(R.id.item_count);
            View viewFindViewById8 = dialog.findViewById(R.id.search_filter_archive);
            this.f33244o = viewFindViewById8;
            this.f33245p = (TextView) viewFindViewById8.findViewById(R.id.item_count);
            View viewFindViewById9 = dialog.findViewById(R.id.search_filter_future);
            this.f33246q = viewFindViewById9;
            this.f33247r = (TextView) viewFindViewById9.findViewById(R.id.item_count);
            View viewFindViewById10 = dialog.findViewById(R.id.search_filter_vod);
            this.f33248s = viewFindViewById10;
            this.f33249t = (TextView) viewFindViewById10.findViewById(R.id.item_count);
            View viewFindViewById11 = dialog.findViewById(R.id.search_filter_dirs);
            this.u = viewFindViewById11;
            this.f33250v = (TextView) viewFindViewById11.findViewById(R.id.item_count);
            this.f33252x = new AtomicInteger(0);
            if ((!r2Var.f33216b || r2Var.f33217c) && !kg.g3.f26665d4.l(true)) {
                viewFindViewById.setBackgroundColor(-671088640);
            }
            if (showDescriptionView != null) {
                showDescriptionView.setMaxPrevShows(0);
                showDescriptionView.setMaxNextShows(0);
                showDescriptionView.setWithHints(false);
                showDescriptionView.setShowVodPath(true);
                showDescriptionView.c(false);
            }
            boolean z10 = vh.m1.f35931a;
            vh.m1.a(textView);
            textView.setOnClickListener(new oh.x1(2, r2Var, this));
            int i12 = 0;
            mh.p<Object> pVar = new mh.p(recyclerView, r2Var.new a(), null, new View.OnKeyListener() { // from class: sh.t2
                /* JADX WARN: Code duplicated, block: B:41:0x0098  */
                /* JADX WARN: Multi-variable type inference failed */
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view, int i13, KeyEvent keyEvent) {
                    Object objH;
                    cc.j jVar;
                    Object objH2;
                    mh.p<Object> pVar2 = this.f33290a.f33251w;
                    if (keyEvent.getAction() == 0) {
                        int repeatCount = keyEvent.getRepeatCount();
                        r2 r2Var2 = r2Var;
                        if (repeatCount > 0) {
                            if (keyEvent.getRepeatCount() % 3 == 1) {
                                if (vh.k0.f35915a.contains(Integer.valueOf(i13))) {
                                    if (pVar2 != null && (objH2 = pVar2.h()) != null) {
                                        r2.a(r2Var2, objH2);
                                        return true;
                                    }
                                    return true;
                                }
                                if (i13 == 22) {
                                    cc.j jVar2 = null;
                                    Object objH3 = pVar2 != null ? pVar2.h() : null;
                                    if (objH3 instanceof ng.h) {
                                        jVar = new cc.j(objH3, ((ng.h) objH3).A());
                                    } else {
                                        if (objH3 instanceof fg.c) {
                                            jVar2 = new cc.j(objH3, objH3);
                                        } else if (objH3 instanceof ng.e) {
                                            ah.e2.f761a.getClass();
                                            ng.h hVarU = ah.i0.u(ah.e2.f765e, (ng.e) objH3, false, 0L, 6);
                                            if (hVarU.x()) {
                                                hVarU = null;
                                            }
                                            jVar = new cc.j(objH3, hVarU != null ? hVarU.A() : null);
                                        } else if (objH3 instanceof jh.j) {
                                            jVar = new cc.j(objH3, ((jh.j) objH3).f25967c);
                                        }
                                        if (jVar2 != null) {
                                            new n(jVar2.f5588a, (fg.c) jVar2.f5589b, false).m(r2Var2.f33215a);
                                            return true;
                                        }
                                    }
                                    jVar2 = jVar;
                                    if (jVar2 != null) {
                                        new n(jVar2.f5588a, (fg.c) jVar2.f5589b, false).m(r2Var2.f33215a);
                                        return true;
                                    }
                                }
                            }
                        } else if (i13 == 82) {
                            if (pVar2 != null && (objH = pVar2.h()) != null) {
                                r2.a(r2Var2, objH);
                            }
                            return true;
                        }
                    }
                    return false;
                }
            }, new hh.a0(r2Var, 3), null, new oh.r1(4), 0, 0, 1764);
            this.f33251w = pVar;
            pVar.j(2, false);
            if (viewFindViewById4.isInTouchMode()) {
                i10 = 4;
                viewFindViewById4.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.c(r2Var, i10));
            } else {
                viewFindViewById4.setVisibility(8);
                i10 = 4;
            }
            cc.n nVar = vh.p.f35950a;
            if (vh.p.i()) {
                viewFindViewById.setOnClickListener(new oh.r2(r2Var, i10));
            }
            if (vh.p.e()) {
                i11 = 1;
                vh.m1.a(viewFindViewById2);
                viewFindViewById2.setOnClickListener(new g0(i11, r2Var, this));
                if (r2Var.f33218d) {
                    cc.n nVar2 = ag.g0.f588c;
                    Integer num = 32;
                    long jLongValue = num.longValue();
                    RunnableC0346c runnableC0346c = new RunnableC0346c(this, r2Var);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(runnableC0346c);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(runnableC0346c, jLongValue);
                    }
                }
            } else {
                viewFindViewById2.setVisibility(8);
                i11 = 1;
            }
            View[] viewArr = new View[i11];
            viewArr[0] = viewFindViewById5;
            vh.m1.a(viewArr);
            int i13 = 5;
            viewFindViewById5.setOnClickListener(new ya(r2Var, i13));
            int iM = viewFindViewById6.isInTouchMode() ? vh.m1.m(32) : vh.m1.m(56);
            View[] viewArr2 = new View[i11];
            viewArr2[0] = viewFindViewById6;
            vh.m1.a(viewArr2);
            MaterialIconView materialIconView = (MaterialIconView) viewFindViewById6.findViewById(R.id.item_icon);
            if (viewFindViewById6.isInTouchMode()) {
                materialIconView.getLayoutParams().height = iM;
            }
            materialIconView.setIcon(64);
            TextView textView2 = (TextView) viewFindViewById6.findViewById(R.id.item_title);
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            textView2.setText(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted));
            viewFindViewById6.setOnClickListener(new za(r2Var, 3));
            View[] viewArr3 = new View[i11];
            viewArr3[0] = viewFindViewById7;
            vh.m1.a(viewArr3);
            MaterialIconView materialIconView2 = (MaterialIconView) viewFindViewById7.findViewById(R.id.item_icon);
            if (viewFindViewById7.isInTouchMode()) {
                materialIconView2.getLayoutParams().height = iM;
            }
            materialIconView2.setIcon(2034);
            TextView textView3 = (TextView) viewFindViewById7.findViewById(R.id.item_title);
            HashMap<String, String> map = studio.scillarium.ottnavigator.b.f33463h;
            String str = map.get("live");
            textView3.setText(str == null ? studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live) : str);
            viewFindViewById7.setOnClickListener(new s2(r2Var, i12));
            View[] viewArr4 = new View[i11];
            viewArr4[0] = viewFindViewById8;
            vh.m1.a(viewArr4);
            View[] viewArr5 = new View[i11];
            viewArr5[0] = viewFindViewById8;
            vh.m1.a(viewArr5);
            MaterialIconView materialIconView3 = (MaterialIconView) viewFindViewById8.findViewById(R.id.item_icon);
            if (viewFindViewById8.isInTouchMode()) {
                materialIconView3.getLayoutParams().height = iM;
            }
            materialIconView3.setIcon(729);
            TextView textView4 = (TextView) viewFindViewById8.findViewById(R.id.item_title);
            String str2 = map.get("archive");
            textView4.setText(str2 == null ? studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_archive) : str2);
            viewFindViewById8.setOnClickListener(new com.google.android.material.datepicker.o(r2Var, 5));
            View[] viewArr6 = new View[i11];
            viewArr6[0] = viewFindViewById9;
            vh.m1.a(viewArr6);
            View[] viewArr7 = new View[i11];
            viewArr7[0] = viewFindViewById9;
            vh.m1.a(viewArr7);
            MaterialIconView materialIconView4 = (MaterialIconView) viewFindViewById9.findViewById(R.id.item_icon);
            if (viewFindViewById9.isInTouchMode()) {
                materialIconView4.getLayoutParams().height = iM;
            }
            materialIconView4.setIcon(1676);
            ((TextView) viewFindViewById9.findViewById(R.id.item_title)).setText(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_epg));
            viewFindViewById9.setOnClickListener(new com.google.android.material.datepicker.p(r2Var, 4));
            View[] viewArr8 = new View[i11];
            viewArr8[0] = viewFindViewById10;
            vh.m1.a(viewArr8);
            View[] viewArr9 = new View[i11];
            viewArr9[0] = viewFindViewById10;
            vh.m1.a(viewArr9);
            MaterialIconView materialIconView5 = (MaterialIconView) viewFindViewById10.findViewById(R.id.item_icon);
            if (viewFindViewById10.isInTouchMode()) {
                materialIconView5.getLayoutParams().height = iM;
            }
            materialIconView5.setIcon(559);
            TextView textView5 = (TextView) viewFindViewById10.findViewById(R.id.item_title);
            String str3 = map.get("vod-video");
            textView5.setText(str3 == null ? studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_movies) : str3);
            viewFindViewById10.setOnClickListener(new com.google.android.material.datepicker.q(r2Var, i13));
            View[] viewArr10 = new View[i11];
            viewArr10[0] = viewFindViewById11;
            vh.m1.a(viewArr10);
            View[] viewArr11 = new View[i11];
            viewArr11[0] = viewFindViewById11;
            vh.m1.a(viewArr11);
            MaterialIconView materialIconView6 = (MaterialIconView) viewFindViewById11.findViewById(R.id.item_icon);
            if (viewFindViewById11.isInTouchMode()) {
                materialIconView6.getLayoutParams().height = iM;
            }
            materialIconView6.setIcon(817);
            TextView textView6 = (TextView) viewFindViewById11.findViewById(R.id.item_title);
            String string = map.get("vod");
            if (string == null) {
                string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library);
                if (string.length() > 0) {
                    StringBuilder sb2 = new StringBuilder();
                    char cCharAt = string.charAt(0);
                    string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, i11);
                }
            }
            textView6.setText(string);
            viewFindViewById11.setOnClickListener(new e9(r2Var, 3));
            View[] viewArr12 = new View[i11];
            viewArr12[0] = viewFindViewById3;
            vh.m1.a(viewArr12);
            viewFindViewById3.setOnClickListener(new oh.u1(i11, r2Var, this));
        }
    }

    public static final /* synthetic */ class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f33261a;

        static {
            int[] iArr = new int[ng.j.values().length];
            try {
                cc.n nVar = ng.j.f29078c;
                iArr[3] = 1;
            } catch (NoSuchFieldError unused) {
            }
            f33261a = iArr;
        }
    }

    public static final class e<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            String strE;
            String strE2 = null;
            if (t10 instanceof ng.e) {
                strE = ((ng.e) t10).f29045c;
            } else if (t10 instanceof ng.h) {
                strE = ((ng.h) t10).r();
            } else {
                strE = t10 instanceof jh.j ? ((jh.j) t10).f25967c.e() : null;
            }
            if (t11 instanceof ng.e) {
                strE2 = ((ng.e) t11).f29045c;
            } else if (t11 instanceof ng.h) {
                strE2 = ((ng.h) t11).r();
            } else if (t11 instanceof jh.j) {
                strE2 = ((jh.j) t11).f25967c.e();
            }
            return com.google.android.gms.common.api.internal.n.b(strE, strE2);
        }
    }

    public static final class f implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33262a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f33263b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ r2 f33264c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ Object f33265d;

        public f(WeakReference weakReference, int i10, r2 r2Var, Object obj) {
            this.f33262a = weakReference;
            this.f33263b = i10;
            this.f33264c = r2Var;
            this.f33265d = obj;
        }

        /* JADX WARN: Type inference incomplete: some casts might be missing */
        @Override // java.lang.Runnable
        public final void run() {
            mh.p<Object> pVar;
            View view;
            r2 r2Var = this.f33264c;
            try {
                WeakReference weakReference = this.f33262a;
                if ((weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) && this.f33263b == r2Var.f33223i.get()) {
                    r2Var.e();
                    if (r2Var.f33225l || (pVar = r2Var.f33222h.f33251w) == null) {
                        return;
                    }
                    Object obj = this.f33265d;
                    List<T> list = pVar.f28487h;
                    list.add((T) obj);
                    pVar.f28488i.notifyItemInserted(list.size() - 1);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public r2(Activity activity, List list, pc.a aVar, ah.q qVar, int i10) {
        list = (i10 & 2) != 0 ? null : list;
        boolean z10 = (i10 & 4) == 0;
        boolean z11 = (i10 & 8) == 0;
        boolean z12 = (i10 & 16) == 0;
        aVar = (i10 & 32) != 0 ? null : aVar;
        qVar = (i10 & 64) != 0 ? null : qVar;
        Integer num = -1;
        this.f33215a = activity;
        this.f33216b = z10;
        this.f33217c = z11;
        this.f33218d = z12;
        this.f33219e = aVar;
        this.f33220f = qVar;
        Dialog dialog = new Dialog(activity);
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
        boolean z13 = vh.m1.f35931a;
        vh.m1.b(dialog.getWindow());
        dialog.setContentView(vh.m1.y(activity) ? R.layout.d_search_vertical : R.layout.d_search);
        Window window3 = dialog.getWindow();
        if (window3 != null) {
            window3.setLayout(-1, -1);
        }
        Float f10 = lh.q.f27955b;
        if (f10 != null) {
            float fFloatValue = f10.floatValue();
            if (fFloatValue < 1.0f) {
                View view = new View(activity);
                view.setBackgroundColor(-16777216);
                view.setAlpha(fFloatValue);
                dialog.addContentView(view, new FrameLayout.LayoutParams(-1, -1));
            }
        }
        vh.e.b(new dh.h(dialog, 15));
        dialog.show();
        this.f33221g = dialog;
        c cVar = new c(this);
        this.f33222h = cVar;
        this.f33223i = new AtomicInteger();
        dc.u uVar = dc.u.f21755a;
        this.j = uVar;
        this.f33224k = new ag.z<>(3);
        this.f33226m = uVar;
        cVar.f33232b.requestFocus();
        cVar.f33233c.setVisibility(4);
        List list2 = list;
        if (list2 == null || list2.isEmpty()) {
            cc.n nVar = ag.g0.f588c;
            long jLongValue = num.longValue();
            w2 w2Var = new w2(this);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(w2Var);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(w2Var, jLongValue);
            }
        } else {
            cc.n nVar2 = ag.g0.f588c;
            long jLongValue2 = num.longValue();
            v2 v2Var = new v2(this, list);
            if (jLongValue2 <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(v2Var);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(v2Var, jLongValue2);
            }
        }
        if (kg.g3.f26707l3.l(true)) {
            ag.g0.d(new ah.m2(this, 17));
        }
    }

    public static final void a(r2 r2Var, Object obj) {
        if (obj instanceof ng.e) {
            oh.c1.b((ng.e) obj, r2Var.f33215a, null, null, null, 28);
        } else if (obj instanceof ng.h) {
            q1.c cVar = q1.j;
            q1.a.b(r2Var.f33215a, ((ng.h) obj).A());
        } else if (obj instanceof jh.j) {
            oh.u3.b(r2Var.f33215a, (jh.j) obj, null, false, null, 28);
        }
        ShowDescriptionView showDescriptionView = r2Var.f33222h.f33238h;
        if (showDescriptionView != null) {
            ShowDescriptionView.b(showDescriptionView, obj, null, 14);
        }
    }

    public final void b(String str) {
        if (kg.g3.f26707l3.l(true) && !kotlin.jvm.internal.l.a(dc.s.c0(this.f33226m), str)) {
            List listSingletonList = Collections.singletonList(str);
            List listS0 = dc.s.s0(this.f33226m, 15);
            ArrayList arrayList = new ArrayList();
            for (Object obj : listS0) {
                if (!kotlin.jvm.internal.l.a((String) obj, str)) {
                    arrayList.add(obj);
                }
            }
            ArrayList arrayListL0 = dc.s.l0(arrayList, listSingletonList);
            cg.l.f5872h.a(new cg.w((fg.c) null, Collections.singletonMap("list", dc.s.h0(arrayListL0, "^", null, null, null, 62)), (cg.r) null, 11));
            this.f33226m = arrayListL0;
        }
    }

    public final void c(String str, boolean z10) {
        ag.y<Object> yVarD = this.f33224k.d(str);
        if (yVarD != null) {
            pc.a aVar = null;
            if (yVarD.isEmpty()) {
                yVarD = null;
            }
            if (yVarD == null) {
                return;
            }
            ch.m mVar = new ch.m(this, 7);
            if (z10) {
                og.a0 a0Var = og.a0.f29882a;
                if (og.a0.h() && !studio.scillarium.ottnavigator.a.f33453f) {
                    LinkedHashMap linkedHashMap = new LinkedHashMap();
                    Iterator it = yVarD.iterator();
                    while (true) {
                        ag.y.a aVar2 = (ag.y.a) it;
                        int i10 = 0;
                        if (!aVar2.hasNext()) {
                            break;
                        }
                        Object next = aVar2.next();
                        if (next instanceof ng.e) {
                            i10 = ((ng.e) next).f29054m;
                        } else if (next instanceof jh.j) {
                            i10 = ((jh.j) next).f25969e;
                        }
                        if (i10 != 0) {
                            Integer numValueOf = Integer.valueOf(i10);
                            Object arrayList = linkedHashMap.get(numValueOf);
                            if (arrayList == null) {
                                arrayList = new ArrayList();
                                linkedHashMap.put(numValueOf, arrayList);
                            }
                            ((ArrayList) arrayList).add(next);
                        }
                    }
                    if (linkedHashMap.size() > 1) {
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        h hVar = new h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider), aVar, 6);
                        h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider_all), String.valueOf(yVarD.f624b), null, false, false, null, null, null, null, null, null, false, null, null, false, new og.h0(9, mVar, yVarD), 65532);
                        List<og.a0.a> list = og.a0.f29884c;
                        ArrayList arrayList2 = new ArrayList();
                        for (Object obj : list) {
                            if (linkedHashMap.keySet().contains(Integer.valueOf(((og.a0.a) obj).f29886a))) {
                                arrayList2.add(obj);
                            }
                        }
                        int size = arrayList2.size();
                        int i11 = 0;
                        while (i11 < size) {
                            Object obj2 = arrayList2.get(i11);
                            i11++;
                            og.a0.a aVar3 = (og.a0.a) obj2;
                            String str2 = aVar3.f29889d;
                            ArrayList arrayList3 = (ArrayList) linkedHashMap.get(Integer.valueOf(aVar3.f29886a));
                            h.d(hVar, str2, String.valueOf(arrayList3 != null ? arrayList3.size() : 0), null, false, false, null, null, null, null, null, null, false, null, null, false, new kg.o0(mVar, yVarD, aVar3, 5), 65532);
                        }
                        hVar.g(this.f33215a);
                        return;
                    }
                }
            }
            mVar.invoke(yVarD);
        }
    }

    public final void d(final List<String> list, boolean z10) {
        if (list.isEmpty()) {
            this.f33223i.incrementAndGet();
            return;
        }
        if (kotlin.jvm.internal.l.a(dc.s.h0(this.j, null, null, null, null, 63), dc.s.h0(list, ", ", null, null, null, 62))) {
            cc.n nVar = ag.g0.f588c;
            if (this.f33224k.f627a == 0 || z10) {
                return;
            }
            b((String) dc.s.b0(list));
            return;
        }
        cc.n nVar2 = ag.g0.f588c;
        int iIncrementAndGet = this.f33223i.incrementAndGet();
        this.j = list;
        mh.p<Object> pVar = this.f33222h.f33251w;
        if (pVar != null) {
            List<T> list2 = pVar.f28487h;
            int size = list2.size();
            list2.clear();
            pVar.f28488i.notifyItemRangeRemoved(0, size);
        }
        ShowDescriptionView showDescriptionView = this.f33222h.f33238h;
        if (showDescriptionView != null) {
            int i10 = ShowDescriptionView.U;
            showDescriptionView.c(false);
        }
        this.f33224k = new ag.z<>(3);
        this.f33225l = false;
        e();
        AtomicInteger atomicInteger = vh.e1.f35834a;
        final o2 o2Var = new o2(this, iIncrementAndGet, z10, list);
        int i11 = 2;
        if ((jg.a.f25653b & 2) == 2) {
            ag.g0.d(new lh.r(11, list, o2Var));
        }
        ag.g0.d(new z4(7, list, o2Var));
        if ((jg.a.f25653b & 128) == 128) {
            final int iIncrementAndGet2 = vh.e1.f35837d.incrementAndGet();
            ag.g0.d(new rh.q(iIncrementAndGet2, i11, list, o2Var));
            final String str = (String) dc.s.c0(list);
            if (str != null) {
                if (str.length() < 3) {
                    str = null;
                }
                if (str != null) {
                    ag.g0.d(new pc.a() { // from class: vh.a1
                        @Override // pc.a
                        public final Object invoke() {
                            Object next;
                            Object next2;
                            int iT = (int) g3.f26713m3.t(true);
                            List<og.a0.a> list3 = og.a0.f29884c;
                            ArrayList arrayList = new ArrayList();
                            Iterator<T> it = list3.iterator();
                            while (true) {
                                if (!it.hasNext()) {
                                    break;
                                }
                                Object next3 = it.next();
                                og.m mVar = ((og.a0.a) next3).j;
                                if ((mVar != null ? mVar : null).k() != null) {
                                    arrayList.add(next3);
                                }
                            }
                            int size2 = arrayList.size();
                            int i12 = 0;
                            while (i12 < size2) {
                                Object obj = arrayList.get(i12);
                                i12++;
                                og.a0.a aVar = (og.a0.a) obj;
                                og.m mVar2 = aVar.j;
                                if (mVar2 == null) {
                                    mVar2 = null;
                                }
                                pc.r<Integer, AtomicInteger, String, Integer, List<jh.j>> rVarK = mVar2.k();
                                if (rVarK != null) {
                                    int i13 = iIncrementAndGet2;
                                    Integer numValueOf = Integer.valueOf(i13);
                                    AtomicInteger atomicInteger2 = e1.f35837d;
                                    List list4 = (List) rVarK.a(numValueOf, atomicInteger2, dc.s.b0(list), Integer.valueOf(iT));
                                    if (list4 != null) {
                                        List<jh.j> listS0 = dc.s.s0(list4, iT);
                                        if (i13 != atomicInteger2.get()) {
                                            return cc.r.f5602a;
                                        }
                                        e2.f761a.getClass();
                                        Iterator it2 = e2.f768h.f741b.f25968d.iterator();
                                        do {
                                            ag.y.a aVar2 = (ag.y.a) it2;
                                            if (!aVar2.hasNext()) {
                                                next = null;
                                                break;
                                            }
                                            next = aVar2.next();
                                        } while (((jh.j) next).f25969e != aVar.f29886a);
                                        jh.j jVar = (jh.j) next;
                                        if (jVar != null) {
                                            ag.y<jh.j> yVar = jVar.f25968d;
                                            if (!listS0.isEmpty()) {
                                                Iterator it3 = yVar.iterator();
                                                do {
                                                    ag.y.a aVar3 = (ag.y.a) it3;
                                                    if (!aVar3.hasNext()) {
                                                        next2 = null;
                                                        break;
                                                    }
                                                    next2 = aVar3.next();
                                                } while (((jh.j) next2).f25966b != ng.j.f29089o);
                                                jh.j jVar2 = (jh.j) next2;
                                                if (jVar2 != null) {
                                                    yVar.remove(jVar2);
                                                }
                                                jh.j jVar3 = new jh.j(jVar, ng.j.f29089o);
                                                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                                                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_search);
                                                StringBuilder sb2 = new StringBuilder();
                                                sb2.append(string);
                                                sb2.append(": ");
                                                String str2 = str;
                                                sb2.append(str2);
                                                jVar3.k(sb2.toString());
                                                jVar3.f25969e = aVar.f29886a;
                                                jVar3.f25976m = str2;
                                                jVar3.f25968d.addAll(listS0);
                                                yVar.add(jVar3);
                                                for (jh.j jVar4 : listS0) {
                                                    jVar4.f25969e = aVar.f29886a;
                                                    jVar4.f25965a = jVar3;
                                                }
                                            }
                                        }
                                        Iterator it4 = listS0.iterator();
                                        while (it4.hasNext()) {
                                            o2Var.invoke((jh.j) it4.next());
                                        }
                                    } else {
                                        continue;
                                    }
                                }
                            }
                            return cc.r.f5602a;
                        }
                    });
                }
            }
        }
    }

    public final void e() {
        c cVar = this.f33222h;
        ag.z<String, ag.y<Object>> zVar = this.f33224k;
        int iT = (int) kg.g3.f26713m3.t(true);
        ag.y<Object> yVarD = zVar.d("all");
        int i10 = yVarD != null ? yVarD.f624b : 0;
        cVar.f33240k.setVisibility(i10 > 0 ? 0 : 4);
        cVar.f33241l.setText(i10 >= iT ? v8.c(i10, "+") : String.valueOf(i10));
        boolean z10 = i10 > 0;
        ag.y<Object> yVarD2 = zVar.d("live");
        int i11 = yVarD2 != null ? yVarD2.f624b : 0;
        cVar.f33242m.setVisibility(i11 > 0 ? 0 : 8);
        cVar.f33243n.setText(i11 >= iT ? v8.c(i11, "+") : String.valueOf(i11));
        ag.y<Object> yVarD3 = zVar.d("archive");
        int i12 = yVarD3 != null ? yVarD3.f624b : 0;
        cVar.f33244o.setVisibility(i12 > 0 ? 0 : 8);
        cVar.f33245p.setText(i12 >= iT ? v8.c(i12, "+") : String.valueOf(i12));
        ag.y<Object> yVarD4 = zVar.d("future");
        int i13 = yVarD4 != null ? yVarD4.f624b : 0;
        cVar.f33246q.setVisibility(i13 > 0 ? 0 : 8);
        cVar.f33247r.setText(i13 >= iT ? v8.c(i13, "+") : String.valueOf(i13));
        ag.y<Object> yVarD5 = zVar.d("vod");
        int i14 = yVarD5 != null ? yVarD5.f624b : 0;
        cVar.f33248s.setVisibility(i14 > 0 ? 0 : 8);
        cVar.f33249t.setText(i14 >= iT ? v8.c(i14, "+") : String.valueOf(i14));
        ag.y<Object> yVarD6 = zVar.d("dirs");
        int i15 = yVarD6 != null ? yVarD6.f624b : 0;
        cVar.u.setVisibility(i15 > 0 ? 0 : 8);
        cVar.f33250v.setText(i15 >= iT ? v8.c(i15, "+") : String.valueOf(i15));
        cVar.f33236f.setVisibility((z10 || xc.n.J(cVar.f33234d)) ? 8 : 0);
        cVar.f33237g.setVisibility(z10 ? 0 : 8);
        cVar.f33233c.setVisibility((!kg.g3.f26707l3.l(true) || this.f33226m.isEmpty()) ? 4 : 0);
    }
}
