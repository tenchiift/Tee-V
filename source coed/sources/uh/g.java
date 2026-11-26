package uh;

import ag.g0;
import ag.h0;
import ah.b5;
import ah.c5;
import ah.e2;
import ah.i0;
import ah.p1;
import ah.p2;
import ah.r0;
import ah.s;
import ah.s4;
import android.app.Activity;
import android.content.DialogInterface;
import android.graphics.Typeface;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import cc.j;
import cc.n;
import cg.k;
import com.applovin.impl.e9;
import com.huawei.hms.ads.jsb.constant.Constant;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import dc.u;
import hh.q;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import jg.v1;
import kg.g3;
import kg.n0;
import kotlin.jvm.internal.l;
import oh.c1;
import oh.o2;
import oh.q2;
import oh.y3;
import sh.e4;
import sh.x;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import vh.j1;
import vh.k0;
import vh.m1;
import vh.p;

/* JADX INFO: loaded from: classes4.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f34820a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final i f34821b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final e4 f34822c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final q f34823d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final s4 f34824e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final d f34825f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final n f34826g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f34827h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f34828i;
    public final boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final n f34829k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final n f34830l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ng.e f34831m;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ x f34832a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ng.c f34833b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ g f34834c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ List f34835d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ ng.e f34836e;

        public a(x xVar, ng.c cVar, g gVar, List list, ng.e eVar) {
            this.f34832a = xVar;
            this.f34833b = cVar;
            this.f34834c = gVar;
            this.f34835d = list;
            this.f34836e = eVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            g gVar = this.f34834c;
            ng.c cVar = this.f34833b;
            try {
                this.f34832a.b();
                e2.f761a.getClass();
                p2 p2Var = e2.f764d;
                String str = cVar.f29018b;
                p2Var.getClass();
                k.l(am.f13882bb, str);
                gVar.f34825f.f34807d = cVar;
                gVar.f34821b.f34848m.setText(cVar.f29018b);
                gVar.g(this.f34835d, this.f34836e);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public g(Activity activity, i iVar, boolean z10, ng.e eVar, ng.c cVar, e4 e4Var, q qVar, s4 s4Var, boolean z11) {
        int i10;
        this.f34820a = activity;
        this.f34821b = iVar;
        this.f34822c = e4Var;
        this.f34823d = qVar;
        this.f34824e = s4Var;
        n nVar = g0.f588c;
        this.f34825f = new d(activity, h0.t(30) * ((System.currentTimeMillis() + g0.f586a) / h0.t(30)), (h0.t(30) * ((System.currentTimeMillis() + g0.f586a) / h0.t(30))) + h0.t(Integer.valueOf(ct.f14572b)));
        this.f34826g = new n(new c5(this, 12));
        this.j = g3.f26696j4.l(true);
        this.f34829k = new n(new p1(this, 15));
        this.f34830l = new n(new s(16));
        iVar.f34837a.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: uh.e
            @Override // android.content.DialogInterface.OnKeyListener
            public final boolean onKey(DialogInterface dialogInterface, int i11, KeyEvent keyEvent) {
                if (keyEvent.isCanceled()) {
                    return false;
                }
                int action = keyEvent.getAction();
                g gVar = this.f34815a;
                if (action == 0) {
                    if (i11 == 21 || i11 == 22) {
                        if (keyEvent.getRepeatCount() == 1) {
                            gVar.b();
                        }
                    } else if (i11 == 20) {
                        if (keyEvent.getRepeatCount() > 0) {
                            gVar.k();
                            return true;
                        }
                    } else if (i11 == 19) {
                        if (keyEvent.getRepeatCount() > 0) {
                            gVar.i();
                            return true;
                        }
                    } else {
                        if (!k0.f35915a.contains(Integer.valueOf(i11))) {
                            if (i11 == 166) {
                                gVar.l();
                                return true;
                            }
                            if (i11 != 167) {
                                return false;
                            }
                            gVar.j();
                            return true;
                        }
                        if (keyEvent.getRepeatCount() == 1) {
                            d dVar = gVar.f34825f;
                            c1.b(dVar.f34806c, dVar.f34804a, null, null, null, 28);
                            return true;
                        }
                    }
                    return true;
                }
                if (action != 1) {
                    return false;
                }
                if (i11 == 20) {
                    gVar.k();
                    return true;
                }
                if (i11 == 19) {
                    gVar.i();
                    return true;
                }
                if (i11 == 21) {
                    gVar.e();
                    return true;
                }
                if (i11 == 22) {
                    gVar.f();
                    return true;
                }
                if (i11 == 82) {
                    gVar.b();
                    return true;
                }
                if (i11 == 275 || i11 == 89 || i11 == 92) {
                    gVar.l();
                    return true;
                }
                if (i11 == 274 || i11 == 90 || i11 == 93) {
                    gVar.j();
                    return true;
                }
                if (!k0.f35915a.contains(Integer.valueOf(i11))) {
                    return false;
                }
                gVar.a();
                return true;
            }
        });
        iVar.f34846k.setOnClickListener(new com.google.android.material.datepicker.q(this, 6));
        int i11 = 4;
        iVar.f34847l.setOnClickListener(new e9(this, i11));
        iVar.f34848m.setOnClickListener(new y3(this, i11));
        iVar.f34849n.setOnClickListener(new com.google.android.material.textfield.a(this, 5));
        iVar.f34850o.setOnClickListener(new o2(this, 2));
        ArrayList arrayListL0 = dc.s.l0(iVar.f34843g, dc.s.m0(iVar.f34841e, iVar.f34842f));
        int size = arrayListL0.size();
        int i12 = 0;
        while (i12 < size) {
            Object obj = arrayListL0.get(i12);
            i12++;
            ((b) obj).f34797g = new gh.h(this, 10);
        }
        n nVar2 = p.f35950a;
        if (p.i()) {
            this.f34821b.f34846k.setAlpha(0.8f);
            this.f34821b.f34847l.setAlpha(0.8f);
            this.f34821b.f34849n.setAlpha(0.8f);
            this.f34821b.f34850o.setAlpha(0.8f);
        }
        this.f34821b.f34842f.f34791a.setOnClickListener(new q2(this, 2));
        this.f34821b.f34842f.f34791a.setFocusable(false);
        ArrayList arrayList = this.f34821b.f34841e;
        int size2 = arrayList.size();
        int i13 = 0;
        while (true) {
            i10 = 3;
            if (i13 >= size2) {
                break;
            }
            Object obj2 = arrayList.get(i13);
            i13++;
            b bVar = (b) obj2;
            bVar.f34791a.setOnClickListener(new v1(i10, bVar, this));
            bVar.f34791a.setFocusable(false);
        }
        ArrayList arrayList2 = this.f34821b.f34843g;
        int size3 = arrayList2.size();
        int i14 = 0;
        while (i14 < size3) {
            Object obj3 = arrayList2.get(i14);
            i14++;
            b bVar2 = (b) obj3;
            bVar2.f34791a.setOnClickListener(new sh.g0(i10, bVar2, this));
            bVar2.f34791a.setFocusable(false);
        }
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.f34821b.f34839c.getLayoutParams();
        String strY = g3.f26680g4.y(true);
        int i15 = 8;
        if (l.a(strY, Constant.MAP_KEY_TOP)) {
            this.f34827h = true;
            boolean z12 = m1.f35931a;
            layoutParams.topMargin = m1.m(this.j ? 220 : 120);
            layoutParams.bottomMargin = 0;
            FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) this.f34821b.j.getLayoutParams();
            layoutParams2.gravity = 48;
            this.f34821b.j.setLayoutParams(layoutParams2);
        } else if (l.a(strY, "bottom")) {
            this.f34828i = true;
            layoutParams.topMargin = 0;
            boolean z13 = m1.f35931a;
            layoutParams.bottomMargin = m1.m(this.j ? 220 : 120);
            FrameLayout.LayoutParams layoutParams3 = (FrameLayout.LayoutParams) this.f34821b.j.getLayoutParams();
            layoutParams3.gravity = 80;
            this.f34821b.j.setLayoutParams(layoutParams3);
        } else {
            this.f34821b.j.setVisibility(8);
            layoutParams.topMargin = 0;
            layoutParams.bottomMargin = 0;
        }
        this.f34821b.f34839c.setLayoutParams(layoutParams);
        if (this.j) {
            ViewGroup.LayoutParams layoutParams4 = this.f34821b.j.getLayoutParams();
            boolean z14 = m1.f35931a;
            layoutParams4.height = m1.m(220);
            this.f34821b.j.setLayoutParams(layoutParams4);
            this.f34821b.j.setLargePreview(true);
        }
        if (this.f34827h || this.f34828i) {
            ShowDescriptionView.h(this.f34821b.j, z10, 2);
            this.f34821b.j.c(false);
            if (!z11) {
                this.f34821b.j.setValidateNumOfConnectionsForPreview(false);
            }
        }
        this.f34821b.f34842f.f34802m = new ch.g(this, i15);
        d();
        this.f34825f.f34807d = cVar;
        this.f34821b.f34848m.setText(cVar != null ? cVar.f29018b : null);
        g(u.f21755a, eVar);
        g0.d(new lh.u(this, new x(this.f34820a), eVar, 5));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void a() {
        i iVar = this.f34821b;
        c cVar = iVar.f34842f;
        ng.e eVar = cVar.f34796f;
        if (eVar == null) {
            return;
        }
        if (((Boolean) this.f34830l.getValue()).booleanValue() && !l.a(this.f34831m, eVar)) {
            this.f34831m = eVar;
            ShowDescriptionView.i(iVar.j, eVar);
            return;
        }
        ng.h hVar = cVar.f34803n;
        e4 e4Var = this.f34822c;
        d dVar = this.f34825f;
        if (hVar == null) {
            ng.c cVar2 = dVar.f34807d;
            if (cVar2 == null) {
                cVar2 = eVar.f29048f;
            }
            e4Var.invoke(eVar, cVar2);
            return;
        }
        long jU = hVar.u();
        long jV = hVar.v();
        n nVar = g0.f588c;
        long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
        if (jU <= jCurrentTimeMillis && jCurrentTimeMillis <= jV) {
            ng.c cVar3 = dVar.f34807d;
            if (cVar3 == null) {
                cVar3 = eVar.f29048f;
            }
            e4Var.invoke(eVar, cVar3);
            return;
        }
        if (System.currentTimeMillis() + g0.f586a <= hVar.v()) {
            this.f34824e.invoke(hVar);
            return;
        }
        r0.b bVar = r0.f995a;
        j jVarB = r0.b(this.f34820a, eVar, hVar.A());
        if (jVarB != null) {
            fg.c cVar4 = (fg.c) jVarB.f5588a;
            ng.e eVar2 = (ng.e) jVarB.f5589b;
            ng.h hVar2 = new ng.h(cVar4);
            ng.c cVar5 = dVar.f34807d;
            if (cVar5 == null) {
                cVar5 = eVar2.f29048f;
            }
            this.f34823d.invoke(hVar2, eVar2, cVar5);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void b() {
        d dVar = this.f34825f;
        ng.c cVar = dVar.f34807d;
        String str = null;
        sh.h hVar = new sh.h(cVar != null ? cVar.f29018b : null, (pc.a) null, 6);
        e2.f761a.getClass();
        for (ng.c cVar2 : i0.j(e2.f765e, 7)) {
            String str2 = cVar2.f29018b;
            String str3 = cVar2.f29019c;
            ng.c cVar3 = dVar.f34807d;
            boolean zA = l.a(str3, cVar3 != null ? cVar3.f29019c : str);
            ng.c cVar4 = dVar.f34807d;
            Boolean bool = l.a(str3, cVar4 != null ? cVar4.f29019c : str) ? Boolean.TRUE : str;
            og.i iVar = cVar2.f29017a;
            iVar.getClass();
            sh.h.d(hVar, str2, null, null, false, false, null, Integer.valueOf(iVar.f29994b), null, null, null, bool, zA, null, null, false, new b5(11, this, cVar2), 62366);
            dVar = dVar;
            str = str;
        }
        hVar.g(this.f34820a);
    }

    public final void c() {
        i iVar;
        d dVar = this.f34825f;
        dVar.f34810g.incrementAndGet();
        ng.e eVar = dVar.f34806c;
        if (eVar == null) {
            return;
        }
        int iIndexOf = dVar.f34805b.indexOf(eVar);
        int iIntValue = iIndexOf - ((Number) this.f34829k.getValue()).intValue();
        while (true) {
            iVar = this.f34821b;
            if (iIntValue >= iIndexOf) {
                break;
            }
            if (iIntValue >= 0) {
                ((b) iVar.f34841e.get((iIndexOf - iIntValue) - 1)).a(dVar.f34805b.get(iIntValue), dVar);
            }
            iIntValue++;
        }
        iVar.f34842f.a(eVar, dVar);
        int i10 = iIndexOf + 1;
        int i11 = iIndexOf + 9;
        if (i10 > i11) {
            return;
        }
        while (true) {
            if (dVar.f34805b.size() > i10) {
                ((b) iVar.f34843g.get((i10 - iIndexOf) - 1)).a(dVar.f34805b.get(i10), dVar);
            }
            if (i10 == i11) {
                return;
            } else {
                i10++;
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v21, types: [android.view.View, android.widget.TextView] */
    /* JADX WARN: Type inference failed for: r1v22 */
    /* JADX WARN: Type inference failed for: r1v25, types: [android.view.View] */
    public final void d() {
        ?? textView;
        a7.b bVar = this.f34825f.f34811h;
        LinearLayout linearLayout = this.f34821b.f34840d;
        bVar.getClass();
        int childCount = linearLayout.getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = linearLayout.getChildAt(i10);
            HashMap map = (HashMap) bVar.f412a;
            Object linkedList = map.get("time_head");
            if (linkedList == null) {
                linkedList = new LinkedList();
                map.put("time_head", linkedList);
            }
            ((LinkedList) linkedList).addLast(childAt);
        }
        linearLayout.removeAllViews();
        for (int i11 = 0; i11 < 13; i11++) {
            LinkedList linkedList2 = (LinkedList) ((HashMap) this.f34825f.f34811h.f412a).get("time_head");
            if (linkedList2 == null || linkedList2.isEmpty()) {
                textView = new TextView(this.f34820a);
                textView.setEllipsize(TextUtils.TruncateAt.END);
                textView.setTextScaleX(0.8f);
                textView.setAlpha(0.8f);
                textView.setTypeface((Typeface) m1.f35932b.getValue());
                textView.setGravity(8388611);
                textView.setSingleLine(true);
            } else {
                textView = (View) linkedList2.poll();
            }
            TextView textView2 = (TextView) textView;
            textView2.setText(j1.f((h0.t(30) * ((long) i11)) + this.f34825f.f34808e, j1.f35898a));
            this.f34821b.f34840d.addView(textView2, new FrameLayout.LayoutParams(((Number) this.f34825f.f34812i.getValue()).intValue(), -2));
        }
        TextView textView3 = this.f34821b.f34838b;
        n nVar = g0.f588c;
        long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
        long j = this.f34825f.f34808e;
        textView3.setText((jCurrentTimeMillis > h0.s(1) + j || j > jCurrentTimeMillis) ? j1.m(this.f34825f.f34808e) : a9.b.c(j1.m(System.currentTimeMillis() + g0.f586a), " ", j1.f(System.currentTimeMillis() + g0.f586a, j1.f35898a)));
        long jCurrentTimeMillis2 = ((System.currentTimeMillis() + g0.f586a) - this.f34825f.f34808e) / h0.t(1);
        if (1 > jCurrentTimeMillis2 || jCurrentTimeMillis2 >= 121) {
            this.f34821b.f34844h.setVisibility(8);
            this.f34821b.f34845i.setVisibility(8);
            return;
        }
        this.f34821b.f34844h.setVisibility(0);
        this.f34821b.f34845i.setVisibility(0);
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.f34821b.f34844h.getLayoutParams();
        layoutParams.setMarginStart((int) (((Number) this.f34826g.getValue()).floatValue() + (((Number) this.f34825f.j.getValue()).longValue() * jCurrentTimeMillis2)));
        this.f34821b.f34844h.setLayoutParams(layoutParams);
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) this.f34821b.f34845i.getLayoutParams();
        layoutParams2.setMarginStart((int) ((Number) this.f34826g.getValue()).floatValue());
        layoutParams2.width = (int) (((Number) this.f34825f.j.getValue()).longValue() * jCurrentTimeMillis2);
        this.f34821b.f34845i.setLayoutParams(layoutParams2);
    }

    public final void e() {
        d dVar = this.f34825f;
        dVar.f34808e -= h0.t(30);
        dVar.f34809f -= h0.t(30);
        d();
        c();
    }

    public final void f() {
        d dVar = this.f34825f;
        dVar.f34808e = h0.t(30) + dVar.f34808e;
        dVar.f34809f = h0.t(30) + dVar.f34809f;
        d();
        c();
    }

    public final void g(List<ng.e> list, ng.e eVar) {
        Object next;
        d dVar = this.f34825f;
        dVar.f34810g.incrementAndGet();
        i iVar = this.f34821b;
        ArrayList arrayList = iVar.f34841e;
        int size = arrayList.size();
        int i10 = 0;
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayList.get(i11);
            i11++;
            ((b) obj).f34791a.setVisibility(8);
        }
        iVar.f34842f.f34791a.setVisibility(8);
        ArrayList arrayList2 = iVar.f34843g;
        int size2 = arrayList2.size();
        while (i10 < size2) {
            Object obj2 = arrayList2.get(i10);
            i10++;
            ((b) obj2).f34791a.setVisibility(8);
        }
        Iterator<T> it = list.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!l.a((ng.e) next, eVar));
        ng.e eVar2 = (ng.e) next;
        if (eVar2 == null && (eVar2 = (ng.e) dc.s.c0(list)) == null) {
            return;
        }
        dVar.f34805b = list;
        dVar.f34806c = eVar2;
        c();
    }

    public final void h(ng.c cVar, ng.e eVar) {
        g0.d(new n0(cVar, new x(this.f34820a), this, eVar, 4));
    }

    public final void i() {
        d dVar = this.f34825f;
        int iIndexOf = dVar.f34805b.indexOf(dVar.f34806c);
        Integer numValueOf = Integer.valueOf(iIndexOf);
        if (iIndexOf == -1 || iIndexOf <= 0) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            int iIntValue = numValueOf.intValue();
            List<ng.e> list = dVar.f34805b;
            g(list, list.get(iIntValue - 1));
        }
    }

    public final void j() {
        int i10;
        d dVar = this.f34825f;
        int iIndexOf = dVar.f34805b.indexOf(dVar.f34806c);
        Integer numValueOf = Integer.valueOf(iIndexOf);
        if (iIndexOf == -1 || iIndexOf >= dVar.f34805b.size() - 1) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            int iIntValue = numValueOf.intValue();
            i iVar = this.f34821b;
            ArrayList arrayList = iVar.f34841e;
            int i11 = 0;
            if (arrayList == null || !arrayList.isEmpty()) {
                int size = arrayList.size();
                i10 = 0;
                int i12 = 0;
                while (i12 < size) {
                    Object obj = arrayList.get(i12);
                    i12++;
                    boolean z10 = m1.f35931a;
                    if (m1.q(((b) obj).f34791a) && (i10 = i10 + 1) < 0) {
                        dc.l.M();
                        throw null;
                    }
                }
            } else {
                i10 = 0;
            }
            ArrayList arrayList2 = iVar.f34843g;
            if (arrayList2 == null || !arrayList2.isEmpty()) {
                int size2 = arrayList2.size();
                int i13 = 0;
                while (i13 < size2) {
                    Object obj2 = arrayList2.get(i13);
                    i13++;
                    boolean z11 = m1.f35931a;
                    if (m1.q(((b) obj2).f34791a) && (i11 = i11 + 1) < 0) {
                        dc.l.M();
                        throw null;
                    }
                }
            }
            List<ng.e> list = dVar.f34805b;
            g(list, list.get(Math.min(list.size() - 1, iIntValue + i10 + i11)));
        }
    }

    public final void k() {
        d dVar = this.f34825f;
        int iIndexOf = dVar.f34805b.indexOf(dVar.f34806c);
        Integer numValueOf = Integer.valueOf(iIndexOf);
        if (iIndexOf == -1 || iIndexOf >= dVar.f34805b.size() - 1) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            int iIntValue = numValueOf.intValue();
            List<ng.e> list = dVar.f34805b;
            g(list, list.get(iIntValue + 1));
        }
    }

    public final void l() {
        int i10;
        int i11;
        d dVar = this.f34825f;
        int iIndexOf = dVar.f34805b.indexOf(dVar.f34806c);
        Integer numValueOf = Integer.valueOf(iIndexOf);
        if (iIndexOf <= 0) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            int iIntValue = numValueOf.intValue();
            i iVar = this.f34821b;
            ArrayList arrayList = iVar.f34841e;
            if (arrayList == null || !arrayList.isEmpty()) {
                int size = arrayList.size();
                i10 = 0;
                int i12 = 0;
                while (i12 < size) {
                    Object obj = arrayList.get(i12);
                    i12++;
                    boolean z10 = m1.f35931a;
                    if (m1.q(((b) obj).f34791a) && (i10 = i10 + 1) < 0) {
                        dc.l.M();
                        throw null;
                    }
                }
            } else {
                i10 = 0;
            }
            ArrayList arrayList2 = iVar.f34843g;
            if (arrayList2 == null || !arrayList2.isEmpty()) {
                int size2 = arrayList2.size();
                i11 = 0;
                int i13 = 0;
                while (i13 < size2) {
                    Object obj2 = arrayList2.get(i13);
                    i13++;
                    boolean z11 = m1.f35931a;
                    if (m1.q(((b) obj2).f34791a) && (i11 = i11 + 1) < 0) {
                        dc.l.M();
                        throw null;
                    }
                }
            } else {
                i11 = 0;
            }
            List<ng.e> list = dVar.f34805b;
            g(list, list.get(Math.max(0, iIntValue - (i10 + i11))));
        }
    }
}
