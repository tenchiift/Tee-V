package oh;

import ah.d5;
import ah.k5;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.view.KeyEvent;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import net.steamcrafted.materialiconlib.MaterialIconView;
import studio.scillarium.icon.IconView;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.IconWithText;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final class p1 extends lh.b implements j1 {
    public c V;
    public final Integer[][] W;
    public Integer[] X;
    public final jh.j Y;
    public final jh.j Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final int f30486a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public List<jh.j> f30487b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final AtomicInteger f30488c0;

    public static final class a extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final IconView f30489b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f30490c;

        public a(View view) {
            super(view);
            this.f30489b = (IconView) view.findViewById(R.id.dir_icon);
            this.f30490c = (TextView) view.findViewById(R.id.dir_title);
        }
    }

    public static final class b extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final MaterialIconView f30491b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ImageView f30492c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f30493d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final View f30494e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final TextView f30495f;

        public b(View view) {
            super(view);
            this.f30491b = (MaterialIconView) view.findViewById(R.id.vod_poster_none);
            this.f30492c = (ImageView) view.findViewById(R.id.vod_poster);
            this.f30493d = (TextView) view.findViewById(R.id.vod_title);
            this.f30494e = view.findViewById(R.id.vod_seen);
            this.f30495f = (TextView) view.findViewById(R.id.item_rating);
        }
    }

    public final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final RecyclerView f30496a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final mh.p<studio.scillarium.ottnavigator.c.b> f30497b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final RecyclerView f30498c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final mh.p<jh.j> f30499d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final View f30500e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final ImageView f30501f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final View f30502g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final View f30503h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final RecyclerView f30504i;
        public final mh.p<jh.j> j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final TextView f30505k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final TextView f30506l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final ShowDescriptionView f30507m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final IconWithText f30508n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public final IconWithText f30509o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public String f30510p;

        public static final class a extends mh.a<a, jh.j> {

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ p1 f30512c;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public a(p1 p1Var, kg.e2 e2Var) {
                super(R.layout.plain_vod_dir_item, e2Var);
                this.f30512c = p1Var;
            }

            @Override // mh.a
            public final void e(RecyclerView.d0 d0Var, Object obj) {
                a aVar = (a) d0Var;
                final jh.j jVar = (jh.j) obj;
                boolean z10 = vh.m1.f35931a;
                vh.m1.w(aVar.f30489b, jVar.f());
                aVar.f30490c.setText(jVar.f25967c.e());
                View view = aVar.itemView;
                final p1 p1Var = this.f30512c;
                view.setOnClickListener(new u1(0, jVar, p1Var));
                aVar.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: oh.v1
                    @Override // android.view.View.OnLongClickListener
                    public final boolean onLongClick(View view2) {
                        p1 p1Var2 = p1Var;
                        jh.j jVar2 = p1Var2.Y;
                        jh.j jVar3 = jVar;
                        if (kotlin.jvm.internal.l.a(jVar3, jVar2) || kotlin.jvm.internal.l.a(jVar3, p1Var2.Z)) {
                            return true;
                        }
                        u3.b(p1Var2.K(), jVar3, null, false, new ah.d0(p1Var2, 11), 12);
                        return true;
                    }
                });
            }
        }

        public static final class b implements View.OnKeyListener {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ p1 f30514b;

            public b(p1 p1Var) {
                this.f30514b = p1Var;
            }

            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
                mh.p<jh.j> pVar = c.this.f30499d;
                cc.n nVar = ag.g0.f588c;
                if (keyEvent.getAction() != 0) {
                    return false;
                }
                if (keyEvent.getRepeatCount() < 2 || keyEvent.getKeyCode() == 20 || keyEvent.getKeyCode() == 19) {
                    int repeatCount = keyEvent.getRepeatCount();
                    p1 p1Var = this.f30514b;
                    if (repeatCount == 1) {
                        if (!vh.k0.f35915a.contains(Integer.valueOf(i10))) {
                            return false;
                        }
                        jh.j jVar = (jh.j) pVar.h();
                        if (jVar != null) {
                            u3.b(p1Var.K(), jVar, null, false, new ah.i4(p1Var, 7), 12);
                            return true;
                        }
                    } else {
                        if (i10 == 22) {
                            p1.U(p1Var, 11);
                            return true;
                        }
                        if (i10 == 21 || vh.k0.f35917c.contains(Integer.valueOf(i10))) {
                            p1.U(p1Var, 14);
                            return true;
                        }
                        if (i10 != 82) {
                            return false;
                        }
                        jh.j jVar2 = (jh.j) pVar.h();
                        if (jVar2 != null) {
                            u3.b(p1Var.K(), jVar2, null, false, new ah.f0(p1Var, 10), 12);
                        }
                    }
                }
                return true;
            }
        }

        /* JADX INFO: renamed from: oh.p1$c$c, reason: collision with other inner class name */
        public final class C0298c extends mh.a<b, jh.j> {
            public C0298c() {
                super(R.layout.vod_screen_item_plain, new lh.m(4));
            }

            @Override // mh.a
            public final void e(RecyclerView.d0 d0Var, Object obj) {
                b bVar = (b) d0Var;
                final jh.j jVar = (jh.j) obj;
                final c cVar = c.this;
                final p1 p1Var = p1.this;
                if (jVar.f25967c.f22882p != null) {
                    bVar.f30492c.setVisibility(0);
                    ImageView imageView = bVar.f30492c;
                    String str = jVar.f25967c.f22882p;
                    y2.d dVarA = y2.a.a(imageView.getContext());
                    h3.g.a aVar = new h3.g.a(imageView.getContext());
                    aVar.f23766c = str;
                    aVar.d(imageView);
                    aVar.b(true);
                    dVarA.a(aVar.a());
                } else {
                    bVar.f30492c.setVisibility(8);
                }
                MaterialIconView materialIconView = bVar.f30491b;
                TextView textView = bVar.f30495f;
                materialIconView.setIcon(Integer.valueOf(jVar.f()));
                bVar.f30493d.setText(jVar.f25967c.e());
                bVar.f30494e.setVisibility(k5.e(jVar, null, 2) != null ? 0 : 8);
                if (jVar.f25967c.f22883q > 1.0d && textView != null) {
                    textView.setVisibility(0);
                    DecimalFormat decimalFormat = new DecimalFormat("#.#");
                    decimalFormat.setDecimalSeparatorAlwaysShown(true);
                    decimalFormat.setMinimumFractionDigits(1);
                    textView.setText(decimalFormat.format(jVar.f25967c.f22883q));
                } else if (textView != null) {
                    textView.setVisibility(8);
                }
                bVar.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: oh.w1
                    @Override // android.view.View.OnLongClickListener
                    public final boolean onLongClick(View view) {
                        p1 p1Var2 = p1Var;
                        jh.j jVar2 = p1Var2.Y;
                        jh.j jVar3 = jVar;
                        if (!kotlin.jvm.internal.l.a(jVar3, jVar2) && !kotlin.jvm.internal.l.a(jVar3, p1Var2.Z)) {
                            jh.j jVar4 = (jh.j) cVar.f30499d.h();
                            u3.a(p1Var2.K(), jVar3, jVar4, true, new ig.a(5, p1Var2, jVar4));
                        }
                        return true;
                    }
                });
                bVar.itemView.setOnClickListener(new x1(0, jVar, p1Var));
            }
        }

        public static final class d implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ jh.j f30517b;

            public d(jh.j jVar) {
                this.f30517b = jVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                try {
                    c.this.a(this.f30517b);
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            }
        }

        public static final class e implements View.OnKeyListener {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ p1 f30518a;

            public e(p1 p1Var) {
                this.f30518a = p1Var;
            }

            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
                cc.n nVar = ag.g0.f588c;
                if (keyEvent.getAction() != 0 || i10 != 22) {
                    return false;
                }
                p1.U(this.f30518a, 13);
                return true;
            }
        }

        public c(View view) {
            char c10;
            RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.vod_section_menu);
            this.f30496a = recyclerView;
            this.f30497b = new mh.p(recyclerView, new studio.scillarium.ottnavigator.c.a((studio.scillarium.ottnavigator.c) p1.this.f2824w, Integer.valueOf(R.layout.menu_button_w_text)), null, new e(p1.this), null, null, null, 0, 0, 1908);
            RecyclerView recyclerView2 = (RecyclerView) view.findViewById(R.id.vod_section_category);
            this.f30498c = recyclerView2;
            this.f30500e = view.findViewById(R.id.vod_section_content_holder);
            this.f30501f = (ImageView) view.findViewById(R.id.vod_list_bg);
            this.f30502g = view.findViewById(R.id.background_cover);
            View viewFindViewById = view.findViewById(R.id.vod_list_bgcl_drop);
            boolean z10 = vh.m1.f35931a;
            viewFindViewById.setBackground(new ColorDrawable(vh.m1.c(R.attr.bg_normal, p1.this.L())));
            viewFindViewById.setAlpha(0.3f);
            this.f30503h = viewFindViewById;
            RecyclerView recyclerView3 = (RecyclerView) view.findViewById(R.id.vod_list_vert);
            this.f30504i = recyclerView3;
            this.f30505k = (TextView) view.findViewById(R.id.item_category_title);
            this.f30506l = (TextView) view.findViewById(R.id.item_counter_hor);
            ShowDescriptionView showDescriptionView = (ShowDescriptionView) view.findViewById(R.id.item_desc_hor);
            showDescriptionView.setVisibility(0);
            ShowDescriptionView.h(showDescriptionView, false, 1);
            showDescriptionView.setPosterAllowed(false);
            showDescriptionView.setPosterAllowedAlways(false);
            showDescriptionView.c(false);
            this.f30507m = showDescriptionView;
            IconWithText iconWithText = (IconWithText) view.findViewById(R.id.btn_search);
            this.f30508n = iconWithText;
            IconWithText iconWithText2 = (IconWithText) view.findViewById(R.id.btn_options);
            this.f30509o = iconWithText2;
            int i10 = 27;
            this.f30499d = new mh.p(recyclerView2, new a(p1.this, new kg.e2(i10)), null, new b(p1.this), new ch.j(p1.this, 4), null, new kg.m2(i10), 0, 0, 1636);
            int i11 = 0;
            mh.p<jh.j> pVar = new mh.p(recyclerView3, new C0298c(), null, new View.OnKeyListener() { // from class: oh.t1
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i12, KeyEvent keyEvent) {
                    p1.c cVar = this.f30629a;
                    IconWithText iconWithText3 = cVar.f30508n;
                    mh.p<jh.j> pVar2 = cVar.f30499d;
                    mh.p<jh.j> pVar3 = cVar.j;
                    p1 p1Var = p1Var;
                    jh.j jVar = p1Var.Z;
                    jh.j jVar2 = p1Var.Y;
                    int i13 = p1Var.f30486a0;
                    if (!keyEvent.isCanceled() && keyEvent.getAction() == 0) {
                        if (keyEvent.getRepeatCount() < 2 || keyEvent.getKeyCode() == 20 || keyEvent.getKeyCode() == 19) {
                            if (keyEvent.getRepeatCount() == 1) {
                                if (vh.k0.f35915a.contains(Integer.valueOf(i12))) {
                                    jh.j jVar3 = (jh.j) pVar3.h();
                                    if (jVar3 != null && !jVar3.equals(jVar2) && !jVar3.equals(jVar)) {
                                        jh.j jVar4 = (jh.j) pVar2.h();
                                        u3.a(p1Var.K(), jVar3, jVar4, true, new jg.q0(4, p1Var, jVar4));
                                        return true;
                                    }
                                } else if (i12 == 22) {
                                    ag.g0.d(new og.h0(2, p1Var, new sh.x(p1Var.K())));
                                    return true;
                                }
                            } else {
                                if (vh.k0.f35915a.contains(Integer.valueOf(i12))) {
                                    keyEvent.startTracking();
                                    return false;
                                }
                                if (i12 == 82) {
                                    jh.j jVar5 = (jh.j) pVar3.h();
                                    if (jVar5 != null && !jVar5.equals(jVar2) && !jVar5.equals(jVar)) {
                                        jh.j jVar6 = (jh.j) pVar2.h();
                                        u3.a(p1Var.K(), jVar5, jVar6, true, new ag.h(5, p1Var, jVar6));
                                        return true;
                                    }
                                } else if (7 > i12 || i12 >= 17) {
                                    if (vh.k0.f35917c.contains(Integer.valueOf(i12))) {
                                        p1.U(p1Var, 13);
                                        return true;
                                    }
                                    if (i12 == 19) {
                                        DpadRecyclerView dpadRecyclerView = pVar3.j;
                                        int selectedPosition = dpadRecyclerView != null ? dpadRecyclerView.getSelectedPosition() : -1;
                                        if (selectedPosition >= 0 && selectedPosition < i13) {
                                            p1.c cVar2 = p1Var.V;
                                            if (cVar2 == null) {
                                                cVar2 = null;
                                            }
                                            if (cVar2.f30508n.getVisibility() == 0) {
                                                p1.c cVar3 = p1Var.V;
                                                (cVar3 != null ? cVar3 : null).f30508n.requestFocus();
                                                return true;
                                            }
                                            p1.c cVar4 = p1Var.V;
                                            if (cVar4 == null) {
                                                cVar4 = null;
                                            }
                                            if (cVar4.f30509o.getVisibility() == 0) {
                                                p1.c cVar5 = p1Var.V;
                                                (cVar5 != null ? cVar5 : null).f30509o.requestFocus();
                                                return true;
                                            }
                                        }
                                    } else if (i12 == 20) {
                                        List list = (List) dc.s.j0(dc.s.T(new uc.f(1, pVar3.f28487h.size(), 1), i13));
                                        if (list != null) {
                                            DpadRecyclerView dpadRecyclerView2 = pVar3.j;
                                            if (list.contains(Integer.valueOf((dpadRecyclerView2 != null ? dpadRecyclerView2.getSelectedPosition() : -1) + 1))) {
                                            }
                                        }
                                    } else if (i12 == 21) {
                                        DpadRecyclerView dpadRecyclerView3 = pVar3.j;
                                        if ((dpadRecyclerView3 != null ? dpadRecyclerView3.getSelectedPosition() : -1) % i13 == 0) {
                                            p1.U(p1Var, 13);
                                            return true;
                                        }
                                    } else if ((i12 == 84 || i12 == 87) && iconWithText3.getVisibility() == 0) {
                                        iconWithText3.callOnClick();
                                    }
                                }
                            }
                        }
                        return true;
                    }
                    return false;
                }
            }, new dc.a(this, 4), null, new kg.i2(28), 0, p1.this.m().getDimensionPixelSize(R.dimen.vod_card_w_hor), 228);
            this.j = pVar;
            pVar.j(4, false);
            final cc.j[] jVarArr = {new cc.j(Arrays.asList(21, 20), new ah.y0(this, 9))};
            iconWithText.setOnKeyListener(new View.OnKeyListener() { // from class: vh.l1
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i12, KeyEvent keyEvent) {
                    if (!keyEvent.isTracking() && !keyEvent.isCanceled() && keyEvent.getAction() == 0) {
                        cc.n nVar = ag.g0.f588c;
                        for (cc.j jVar : jVarArr) {
                            List list = (List) jVar.f5588a;
                            pc.a aVar = (pc.a) jVar.f5589b;
                            if (list.contains(Integer.valueOf(i12))) {
                                aVar.invoke();
                                return true;
                            }
                        }
                    }
                    return false;
                }
            });
            final cc.j[] jVarArr2 = {new cc.j(Collections.singletonList(21), new ah.z0(6, p1.this, this)), new cc.j(Collections.singletonList(20), new ah.a1(this, 10))};
            iconWithText2.setOnKeyListener(new View.OnKeyListener() { // from class: vh.l1
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i12, KeyEvent keyEvent) {
                    if (!keyEvent.isTracking() && !keyEvent.isCanceled() && keyEvent.getAction() == 0) {
                        cc.n nVar = ag.g0.f588c;
                        for (cc.j jVar : jVarArr2) {
                            List list = (List) jVar.f5588a;
                            pc.a aVar = (pc.a) jVar.f5589b;
                            if (list.contains(Integer.valueOf(i12))) {
                                aVar.invoke();
                                return true;
                            }
                        }
                    }
                    return false;
                }
            });
            iconWithText.m471setIconQDZElBA(105);
            if (vh.m1.p(null)) {
                c10 = 1;
            } else {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                c10 = 1;
                iconWithText.a(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_search), true);
            }
            View[] viewArr = new View[2];
            viewArr[0] = iconWithText;
            viewArr[c10] = iconWithText2;
            vh.m1.a(viewArr);
            iconWithText.setOnClickListener(new q1(i11, p1.this, this));
            iconWithText2.m471setIconQDZElBA(106);
            if (!vh.m1.p(null)) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                iconWithText2.a(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings), true);
            }
            iconWithText2.setOnClickListener(new s1(p1.this, i11));
        }

        public final void a(jh.j jVar) {
            String str;
            fg.c cVar;
            if (jVar == null || (str = jVar.f25973i) == null) {
                str = (jVar == null || (cVar = jVar.f25967c) == null) ? null : cVar.f22882p;
            }
            if (kotlin.jvm.internal.l.a(str, this.f30510p)) {
                return;
            }
            this.f30510p = str;
            View view = this.f30503h;
            View view2 = this.f30502g;
            ImageView imageView = this.f30501f;
            if (str == null) {
                imageView.setVisibility(8);
                view2.setVisibility(8);
                view.setVisibility(0);
                return;
            }
            Uri uri = Uri.parse(str);
            y2.d dVarA = y2.a.a(imageView.getContext());
            h3.g.a aVar = new h3.g.a(imageView.getContext());
            aVar.f23766c = uri;
            aVar.d(imageView);
            aVar.b(true);
            aVar.f23769f = m3.b.a(dc.k.C(new k3.b[]{new lh.d()}));
            dVarA.a(aVar.a());
            view2.setVisibility(0);
            imageView.setVisibility(0);
            view.setVisibility(8);
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ List f30520b;

        public d(ArrayList arrayList) {
            this.f30520b = arrayList;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                p1 p1Var = p1.this;
                c cVar = p1Var.V;
                if (cVar == null) {
                    cVar = null;
                }
                mh.p<jh.j> pVar = cVar.f30499d;
                List listSingletonList = this.f30520b;
                if (listSingletonList == null) {
                    listSingletonList = Collections.singletonList(p1Var.Z);
                }
                pVar.d(listSingletonList);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class e implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f30521a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ p1 f30522b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ jh.j f30523c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ List f30524d;

        public e(int i10, p1 p1Var, jh.j jVar, ArrayList arrayList) {
            this.f30521a = i10;
            this.f30522b = p1Var;
            this.f30523c = jVar;
            this.f30524d = arrayList;
        }

        @Override // java.lang.Runnable
        public final void run() {
            p1 p1Var = this.f30522b;
            try {
                if (this.f30521a == p1Var.f30488c0.get()) {
                    c cVar = p1Var.V;
                    if (cVar == null) {
                        cVar = null;
                    }
                    cVar.f30505k.setText(this.f30523c.f25967c.f22868a);
                    List<jh.j> list = this.f30524d;
                    List<jh.j> listSingletonList = list != null ? list : Collections.singletonList(p1Var.Z);
                    p1Var.f30487b0 = listSingletonList;
                    c cVar2 = p1Var.V;
                    if (cVar2 == null) {
                        cVar2 = null;
                    }
                    cVar2.j.i(listSingletonList);
                    if ((list != null ? list.size() : 0) == 0) {
                        c cVar3 = p1Var.V;
                        if (cVar3 == null) {
                            cVar3 = null;
                        }
                        cVar3.f30508n.setVisibility(8);
                        c cVar4 = p1Var.V;
                        if (cVar4 == null) {
                            cVar4 = null;
                        }
                        cVar4.f30509o.setVisibility(8);
                    }
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public p1() {
        boolean z10 = vh.m1.f35931a;
        Integer[][] numArr = {new Integer[]{Integer.valueOf(vh.m1.m(200)), Integer.valueOf(vh.m1.m(200))}, new Integer[]{Integer.valueOf(vh.m1.m(50)), Integer.valueOf(vh.m1.m(250))}, new Integer[]{Integer.valueOf(vh.m1.m(0)), Integer.valueOf(vh.m1.m(0))}};
        this.W = numArr;
        this.X = numArr[1];
        ng.j jVar = ng.j.f29079d;
        jh.j jVar2 = new jh.j(null, jVar);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        jVar2.k(studio.scillarium.ottnavigator.b.a.a().getString(R.string.loading_data));
        this.Y = jVar2;
        jh.j jVar3 = new jh.j(null, jVar);
        jVar3.k(studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found));
        this.Z = jVar3;
        this.f30486a0 = 7;
        this.f30487b0 = dc.u.f21755a;
        this.f30488c0 = new AtomicInteger(0);
    }

    public static final void T(p1 p1Var, boolean z10) {
        c cVar = p1Var.V;
        if (cVar == null) {
            cVar = null;
        }
        cVar.f30508n.setVisibility(z10 ? 0 : 8);
        c cVar2 = p1Var.V;
        (cVar2 != null ? cVar2 : null).f30509o.setVisibility(z10 ? 0 : 8);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void U(p1 p1Var, int i10) {
        cc.j jVar;
        boolean z10 = (i10 & 1) == 0;
        boolean z11 = (i10 & 2) == 0;
        boolean z12 = (i10 & 4) == 0;
        boolean z13 = (i10 & 8) == 0;
        Integer num = -1;
        Integer[][] numArr = p1Var.W;
        c cVar = p1Var.V;
        RecyclerView recyclerView = (cVar == null ? null : cVar).f30496a;
        RecyclerView recyclerView2 = (cVar == null ? null : cVar).f30498c;
        if (cVar == null) {
            cVar = null;
        }
        Iterator it = Arrays.asList(recyclerView, recyclerView2, cVar.f30500e).iterator();
        while (it.hasNext()) {
            ((View) it.next()).setAlpha(0.7f);
        }
        if (z10) {
            c cVar2 = p1Var.V;
            if (cVar2 == null) {
                cVar2 = null;
            }
            jVar = new cc.j(cVar2.f30496a, numArr[0]);
        } else if (z11) {
            c cVar3 = p1Var.V;
            if (cVar3 == null) {
                cVar3 = null;
            }
            jVar = new cc.j(cVar3.f30498c, numArr[1]);
        } else {
            if (!z12) {
                return;
            }
            c cVar4 = p1Var.V;
            if (cVar4 == null) {
                cVar4 = null;
            }
            jVar = new cc.j(cVar4.f30504i, numArr[2]);
        }
        RecyclerView recyclerView3 = (RecyclerView) jVar.f5588a;
        Integer[] numArr2 = (Integer[]) jVar.f5589b;
        c cVar5 = p1Var.V;
        if (cVar5 == null) {
            cVar5 = null;
        }
        cVar5.f30508n.setVisibility(8);
        c cVar6 = p1Var.V;
        if (cVar6 == null) {
            cVar6 = null;
        }
        cVar6.f30509o.setVisibility(8);
        if (!z13) {
            if (Arrays.equals(numArr2, numArr)) {
                return;
            }
            c cVar7 = p1Var.V;
            if (cVar7 == null) {
                cVar7 = null;
            }
            vh.e.d(cVar7.f30496a, p1Var.X[0].intValue(), numArr2[0].intValue(), 0, 0);
            c cVar8 = p1Var.V;
            vh.e.d((cVar8 != null ? cVar8 : null).f30498c, p1Var.X[1].intValue(), numArr2[1].intValue(), 0, 0);
            p1Var.X = numArr2;
            cc.n nVar = ag.g0.f588c;
            long jLongValue = num.longValue();
            d2 d2Var = new d2(recyclerView3, p1Var, z10, z11, z12);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(d2Var);
                return;
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(d2Var, jLongValue);
                return;
            }
        }
        c cVar9 = p1Var.V;
        if (cVar9 == null) {
            cVar9 = null;
        }
        cVar9.f30496a.getLayoutParams().width = numArr2[0].intValue();
        c cVar10 = p1Var.V;
        if (cVar10 == null) {
            cVar10 = null;
        }
        cVar10.f30496a.requestLayout();
        c cVar11 = p1Var.V;
        if (cVar11 == null) {
            cVar11 = null;
        }
        cVar11.f30498c.getLayoutParams().width = numArr2[1].intValue();
        c cVar12 = p1Var.V;
        (cVar12 != null ? cVar12 : null).f30498c.requestLayout();
        cc.n nVar2 = ag.g0.f588c;
        long jLongValue2 = num.longValue();
        c2 c2Var = new c2(recyclerView3, p1Var, z10, z11, z12);
        if (jLongValue2 <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(c2Var);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(c2Var, jLongValue2);
        }
        p1Var.X = numArr2;
    }

    @Override // androidx.fragment.app.c
    public final void H(View view) {
        this.V = new c(view);
        V();
        mh.p<studio.scillarium.ottnavigator.c.b> pVar = ((studio.scillarium.ottnavigator.c) this.f2824w).f33479i0;
        if (pVar == null) {
            pVar = null;
        }
        a(pVar.k());
        U(this, 5);
    }

    @Override // lh.b
    public final String P() {
        Bundle bundle = this.f2809f;
        return bundle != null ? bundle.getBoolean("is_series", false) : false ? "series" : "movies";
    }

    @Override // lh.b
    public final boolean Q() {
        return false;
    }

    @Override // lh.b
    public final int R() {
        return R.layout.plain_vod_screen;
    }

    public final void V() {
        c cVar = this.V;
        if (cVar == null) {
            cVar = null;
        }
        if (cVar.f30499d.f28487h.size() == 0) {
            c cVar2 = this.V;
            (cVar2 != null ? cVar2 : null).f30499d.i(Collections.singletonList(this.Y));
        }
        ag.g0.d(new eg.a(this, 7));
    }

    public final void W(final jh.j jVar, boolean z10) {
        c cVar = this.V;
        if (cVar == null) {
            cVar = null;
        }
        int size = cVar.j.f28487h.size();
        jh.j jVar2 = this.Y;
        if (size == 0) {
            List<jh.j> listSingletonList = Collections.singletonList(jVar2);
            this.f30487b0 = listSingletonList;
            c cVar2 = this.V;
            if (cVar2 == null) {
                cVar2 = null;
            }
            cVar2.j.i(listSingletonList);
            c cVar3 = this.V;
            if (cVar3 == null) {
                cVar3 = null;
            }
            cVar3.f30508n.setVisibility(8);
            c cVar4 = this.V;
            (cVar4 != null ? cVar4 : null).f30509o.setVisibility(8);
        }
        if (jVar == null || jVar.equals(this.Z) || jVar.equals(jVar2)) {
            return;
        }
        final int iIncrementAndGet = this.f30488c0.incrementAndGet();
        cc.n nVar = ag.g0.f588c;
        ag.g0.c(Integer.valueOf(z10 ? 200 : 1).longValue(), new pc.a() { // from class: oh.o1
            @Override // pc.a
            public final Object invoke() {
                p1 p1Var = this;
                AtomicInteger atomicInteger = p1Var.f30488c0;
                int i10 = atomicInteger.get();
                int i11 = iIncrementAndGet;
                if (i11 != i10) {
                    return cc.r.f5602a;
                }
                ah.e2.f761a.getClass();
                d5 d5Var = ah.e2.f768h;
                Bundle bundle = p1Var.f2809f;
                boolean z11 = bundle != null ? bundle.getBoolean("is_series", false) : false;
                Integer numValueOf = Integer.valueOf(i11);
                jh.j jVar3 = jVar;
                List listD = d5.D(d5Var, jVar3, z11, atomicInteger, numValueOf, 16);
                ArrayList arrayList = new ArrayList();
                for (Object obj : listD) {
                    ah.e2.f761a.getClass();
                    if (!ah.e2.f768h.z((jh.j) obj)) {
                        arrayList.add(obj);
                    }
                }
                if (arrayList.isEmpty()) {
                    arrayList = null;
                }
                if (i11 != atomicInteger.get()) {
                    return cc.r.f5602a;
                }
                cc.n nVar2 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                p1.e eVar = new p1.e(i11, p1Var, jVar3, arrayList);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(eVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(eVar, jLongValue);
                }
                return cc.r.f5602a;
            }
        });
    }

    @Override // oh.j1
    public final void a(List<? extends studio.scillarium.ottnavigator.c.b> list) {
        Object next;
        studio.scillarium.ottnavigator.c.b bVar;
        Bundle bundle;
        c cVar = this.V;
        if (cVar == null) {
            cVar = null;
        }
        cVar.f30497b.d(list);
        Iterator<T> it = list.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            } else {
                next = it.next();
                bVar = (studio.scillarium.ottnavigator.c.b) next;
                bundle = this.f2809f;
            }
        } while (bVar != (bundle != null ? bundle.getBoolean("is_series", false) : false ? studio.scillarium.ottnavigator.c.b.f33491i : studio.scillarium.ottnavigator.c.b.f33490h));
        studio.scillarium.ottnavigator.c.b bVar2 = (studio.scillarium.ottnavigator.c.b) next;
        if (bVar2 != null) {
            c cVar2 = this.V;
            if (cVar2 == null) {
                cVar2 = null;
            }
        }
    }
}
