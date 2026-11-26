package oh;

import android.app.Activity;
import android.os.Handler;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import java.util.ArrayList;
import java.util.List;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LinearHorLMNoScroll;
import studio.scillarium.ottnavigator.ui.views.ChannelIconView;
import studio.scillarium.ottnavigator.ui.views.StackedIconView;

/* JADX INFO: loaded from: classes4.dex */
public final class p3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f30528a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TextView f30529b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final FrameLayout f30530c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final q f30531d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final sh.d4 f30532e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final jg.t f30533f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f30534g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f30535h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LayoutInflater f30536i;
    public ng.c j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final cc.n f30537k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final cc.n f30538l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final cc.n f30539m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final c f30540n;

    public final class a extends RecyclerView.f<b> {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final Activity f30541i;
        public long j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final q f30542k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final sh.d4 f30543l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final jg.t f30544m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final LayoutInflater f30545n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public final ArrayList<ng.h> f30546o = new ArrayList<>();

        public a(Activity activity, long j, q qVar, sh.d4 d4Var, jg.t tVar, LayoutInflater layoutInflater) {
            this.f30541i = activity;
            this.j = j;
            this.f30542k = qVar;
            this.f30543l = d4Var;
            this.f30544m = tVar;
            this.f30545n = layoutInflater;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final int getItemCount() {
            return this.f30546o.size();
        }

        /* JADX WARN: Code duplicated, block: B:19:0x00c3  */
        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final void onBindViewHolder(RecyclerView.d0 d0Var, int i10) {
            Integer num;
            boolean z10;
            b bVar = (b) d0Var;
            final p3 p3Var = p3.this;
            cc.n nVar = p3Var.f30538l;
            final ng.h hVar = this.f30546o.get(i10);
            View view = bVar.f30548b;
            TextView textView = bVar.f30550d;
            View view2 = bVar.f30549c;
            RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
            if (i10 == 0 && this.j > hVar.u()) {
                ((ViewGroup.MarginLayoutParams) pVar).width = (int) ((((Number) nVar.getValue()).longValue() * (hVar.v() - this.j)) / ag.h0.s(1));
                num = 1;
            } else if (i10 != 0 || this.j >= hVar.u()) {
                num = 1;
                ((ViewGroup.MarginLayoutParams) pVar).width = (int) ((((Number) nVar.getValue()).longValue() * hVar.p()) / ag.h0.s(1));
            } else {
                num = 1;
                ((ViewGroup.MarginLayoutParams) pVar).width = (int) ((((Number) nVar.getValue()).longValue() * ((hVar.u() - this.j) + hVar.p())) / ag.h0.s(1));
            }
            view.setLayoutParams(pVar);
            long jV = hVar.v();
            cc.n nVar2 = ag.g0.f588c;
            int i11 = 0;
            if (jV < System.currentTimeMillis() + ag.g0.f586a) {
                long j = this.j;
                long jS = ag.h0.s(num) + j;
                long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                if (j > jCurrentTimeMillis || jCurrentTimeMillis > jS) {
                    z10 = false;
                } else {
                    z10 = true;
                }
            } else {
                z10 = false;
            }
            if (z10) {
                textView.setText("");
            } else {
                textView.setText(hVar.k());
            }
            long jCurrentTimeMillis2 = System.currentTimeMillis() + ag.g0.f586a;
            long jU = hVar.u();
            if (jCurrentTimeMillis2 > hVar.v() || jU > jCurrentTimeMillis2) {
                view2.setVisibility(8);
            } else {
                view2.setVisibility(0);
                ViewGroup.LayoutParams layoutParams = view2.getLayoutParams();
                layoutParams.width = ((ViewGroup.MarginLayoutParams) pVar).width - ((int) ((((Number) nVar.getValue()).longValue() * (hVar.v() - (System.currentTimeMillis() + ag.g0.f586a))) / ag.h0.s(num)));
                view2.setLayoutParams(layoutParams);
            }
            if (z10) {
                return;
            }
            view.setOnClickListener(new View.OnClickListener() { // from class: oh.n3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    p3.a aVar = this;
                    Activity activity = aVar.f30541i;
                    ah.e2.f761a.getClass();
                    ah.i0 i0Var = ah.e2.f765e;
                    ng.h hVar2 = hVar;
                    ng.e eVarH = ah.i0.h(i0Var, hVar2.f29064a);
                    if (eVarH == null) {
                        return;
                    }
                    long jU2 = hVar2.u();
                    long jV2 = hVar2.v();
                    cc.n nVar3 = ag.g0.f588c;
                    long jCurrentTimeMillis3 = System.currentTimeMillis() + ag.g0.f586a;
                    p3 p3Var2 = p3Var;
                    if (jU2 <= jCurrentTimeMillis3 && jCurrentTimeMillis3 <= jV2) {
                        q qVar = aVar.f30542k;
                        ng.c cVar = p3Var2.j;
                        qVar.invoke(eVarH, cVar != null ? cVar : null);
                        return;
                    }
                    if (System.currentTimeMillis() + ag.g0.f586a <= hVar2.v()) {
                        aVar.f30544m.invoke(hVar2);
                        return;
                    }
                    if (!eVarH.f29052k) {
                        boolean z11 = vh.m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        a3.c.e(R.string.error_archive_not_supported_this_channel, activity, null);
                    } else if (eVarH.p() > hVar2.u()) {
                        boolean z12 = vh.m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                        a3.c.e(R.string.err_archive_is_shorter, activity, null);
                    } else {
                        sh.d4 d4Var = aVar.f30543l;
                        ng.c cVar2 = p3Var2.j;
                        d4Var.invoke(hVar2, eVarH, cVar2 != null ? cVar2 : null);
                    }
                }
            });
            view.setOnKeyListener(new o3(i11, hVar, this));
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final RecyclerView.d0 onCreateViewHolder(ViewGroup viewGroup, int i10) {
            return new b(this.f30545n.inflate(R.layout.tv_guide_item_epg, viewGroup, false));
        }
    }

    public static final class b extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final View f30548b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final View f30549c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f30550d;

        public b(View view) {
            super(view);
            this.f30548b = view;
            this.f30549c = view.findViewById(R.id.tv_guide_item_epg_progress);
            this.f30550d = (TextView) view.findViewById(R.id.tv_guide_item_epg_title);
        }
    }

    public final class c extends RecyclerView.f<d> {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public List<ng.e> f30551i = dc.u.f21755a;

        public c() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final int getItemCount() {
            return this.f30551i.size();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final void onBindViewHolder(RecyclerView.d0 d0Var, int i10) {
            final a aVar;
            String string;
            Integer numN;
            final d dVar = (d) d0Var;
            final ng.e eVar = this.f30551i.get(i10);
            View view = dVar.itemView;
            RecyclerView recyclerView = dVar.f30555e;
            Object tag = view.getTag();
            final int iIntValue = ((tag == null || (string = tag.toString()) == null || (numN = xc.k.n(10, string)) == null) ? 0 : numN.intValue()) + 1;
            dVar.itemView.setTag(String.valueOf(iIntValue));
            View view2 = dVar.f30552b;
            final p3 p3Var = p3.this;
            view2.setOnClickListener(new q3(0, eVar, p3Var));
            dVar.f30553c.c(eVar);
            dVar.f30554d.setText(eVar.displayName());
            com.google.android.gms.common.api.internal.n.g(dVar.f30556f, eVar, p3Var.f30528a);
            RecyclerView.f adapter = recyclerView.getAdapter();
            a aVar2 = adapter instanceof a ? (a) adapter : null;
            if (aVar2 == null) {
                a aVar3 = p3Var.new a(p3Var.f30528a, p3Var.f30534g, p3Var.f30531d, p3Var.f30532e, p3Var.f30533f, p3Var.f30536i);
                recyclerView.setAdapter(aVar3);
                aVar = aVar3;
            } else {
                aVar = aVar2;
            }
            aVar.j = p3Var.f30534g;
            aVar.f30546o.clear();
            aVar.notifyDataSetChanged();
            ah.e2.f(ah.e2.f761a, new pc.a() { // from class: oh.r3
                @Override // pc.a
                public final Object invoke() {
                    p3 p3Var2 = p3Var;
                    List listA = uh.h.a(eVar, p3Var2.f30534g, p3Var2.f30535h);
                    cc.n nVar = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    s3 s3Var = new s3(iIntValue, dVar, aVar, listA);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(s3Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(s3Var, jLongValue);
                    }
                    return cc.r.f5602a;
                }
            });
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final RecyclerView.d0 onCreateViewHolder(ViewGroup viewGroup, int i10) {
            d dVar = new d(p3.this.f30536i.inflate(R.layout.tv_guide_item, viewGroup, false));
            dVar.f30555e.setLayoutManager(new LinearHorLMNoScroll(0));
            return dVar;
        }
    }

    public static final class d extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final View f30552b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ChannelIconView f30553c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f30554d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final RecyclerView f30555e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final StackedIconView f30556f;

        public d(View view) {
            super(view);
            this.f30552b = view.findViewById(R.id.tv_guide_item_root);
            this.f30553c = (ChannelIconView) view.findViewById(R.id.tv_guide_item_icon);
            this.f30554d = (TextView) view.findViewById(R.id.tv_guide_item_title);
            this.f30555e = (RecyclerView) view.findViewById(R.id.tv_guide_item_items);
            StackedIconView stackedIconView = (StackedIconView) view.findViewById(R.id.indicators_channel);
            this.f30556f = stackedIconView;
            com.google.android.gms.common.api.internal.n.e(stackedIconView);
        }
    }

    public static final class e implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ sh.x f30557a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ p3 f30558b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ List f30559c;

        public e(sh.x xVar, p3 p3Var, List list) {
            this.f30557a = xVar;
            this.f30558b = p3Var;
            this.f30559c = list;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f30557a.b();
                p3 p3Var = this.f30558b;
                List<ng.e> list = this.f30559c;
                c cVar = p3Var.f30540n;
                cVar.f30551i = list;
                cVar.notifyDataSetChanged();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public p3(Activity activity, RecyclerView recyclerView, TextView textView, FrameLayout frameLayout, View view, ng.c cVar, q qVar, sh.d4 d4Var, jg.t tVar) {
        this.f30528a = activity;
        this.f30529b = textView;
        this.f30530c = frameLayout;
        this.f30531d = qVar;
        this.f30532e = d4Var;
        this.f30533f = tVar;
        cc.n nVar = ag.g0.f588c;
        long jS = ag.h0.s(1) * ((System.currentTimeMillis() + ag.g0.f586a) / ag.h0.s(1));
        this.f30534g = jS;
        this.f30535h = ag.h0.s(6) + jS;
        this.f30536i = LayoutInflater.from(activity);
        this.f30537k = new cc.n(new ah.r1(13));
        this.f30538l = new cc.n(new ah.w(15));
        this.f30539m = new cc.n(new ah.u1(this, 9));
        view.findViewById(R.id.tv_guide_shift).setOnClickListener(new com.google.android.material.datepicker.p(this, 1));
        recyclerView.setLayoutManager(new LinearLayoutManager(1));
        c cVar2 = new c();
        this.f30540n = cVar2;
        recyclerView.setAdapter(cVar2);
        ag.g0.d(new m3(cVar, new sh.x(activity), this, 1 == true ? 1 : 0));
        textView.requestFocus();
        textView.setOnClickListener(new com.google.android.material.datepicker.q(this, 1 == true ? 1 : 0));
        a(0, true);
    }

    public final void a(int i10, boolean z10) {
        ArrayList arrayList = new ArrayList();
        int childCount = this.f30530c.getChildCount();
        for (int i11 = 0; i11 < childCount; i11++) {
            View childAt = this.f30530c.getChildAt(i11);
            if (kotlin.jvm.internal.l.a(childAt.getTag(), "dynamic")) {
                arrayList.add(childAt);
            }
        }
        int size = arrayList.size();
        int i12 = 0;
        while (i12 < size) {
            Object obj = arrayList.get(i12);
            i12++;
            this.f30530c.removeView((View) obj);
        }
        this.f30534g = ag.h0.s(Integer.valueOf(i10)) + this.f30534g;
        this.f30535h = ag.h0.s(Integer.valueOf(i10)) + this.f30535h;
        for (int i13 = 0; i13 < 7; i13++) {
            View view = new View(this.f30528a);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(1, -1);
            layoutParams.setMarginStart((((Number) this.f30538l.getValue()).intValue() * i13) + ((Number) this.f30537k.getValue()).intValue());
            view.setBackgroundColor(((Number) this.f30539m.getValue()).intValue());
            view.setAlpha(0.2f);
            view.setTag("dynamic");
            this.f30530c.addView(view, layoutParams);
            TextView textView = new TextView(this.f30528a);
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-2, -2);
            layoutParams2.setMarginStart((((Number) this.f30538l.getValue()).intValue() * i13) + ((Number) this.f30537k.getValue()).intValue() + 10);
            textView.setEllipsize(TextUtils.TruncateAt.END);
            textView.setTextScaleX(0.8f);
            textView.setText(vh.j1.f(ag.h0.s(Integer.valueOf(i13)) + this.f30534g, vh.j1.f35898a));
            textView.setSingleLine(true);
            textView.setTag("dynamic");
            this.f30530c.addView(textView, layoutParams2);
        }
        long j = this.f30534g;
        long j10 = this.f30535h;
        cc.n nVar = ag.g0.f588c;
        long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
        if (j <= jCurrentTimeMillis && jCurrentTimeMillis <= j10) {
            View view2 = new View(this.f30528a);
            FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(3, -1);
            layoutParams3.setMarginStart((int) (((((Number) this.f30538l.getValue()).longValue() * ((System.currentTimeMillis() + ag.g0.f586a) - this.f30534g)) / ag.h0.s(1)) + ((Number) this.f30537k.getValue()).longValue()));
            view2.setBackgroundColor(((Number) this.f30539m.getValue()).intValue());
            view2.setAlpha(0.8f);
            view2.setTag("dynamic");
            this.f30530c.addView(view2, layoutParams3);
        }
        dc.u uVar = dc.u.f21755a;
        c cVar = this.f30540n;
        cVar.f30551i = uVar;
        cVar.notifyDataSetChanged();
        if (z10) {
            return;
        }
        ag.g0.d(new ah.b1(5, this, new sh.x(this.f30528a)));
    }
}
