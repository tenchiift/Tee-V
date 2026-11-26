package uh;

import ag.g0;
import ag.h0;
import ah.e2;
import ah.o4;
import android.app.Dialog;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import cc.j;
import cc.r;
import com.google.android.gms.common.api.internal.n;
import dc.s;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import oh.v3;
import pc.l;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ChannelIconView;
import studio.scillarium.ottnavigator.ui.views.StackedIconView;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f34791a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ChannelIconView f34792b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final TextView f34793c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final StackedIconView f34794d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f34795e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ng.e f34796f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public l<? super ng.h, r> f34797g;

    public b(Dialog dialog, int i10) {
        View viewFindViewById = dialog.findViewById(i10);
        this.f34791a = viewFindViewById;
        this.f34792b = (ChannelIconView) viewFindViewById.findViewById(R.id.channel_icon_view);
        this.f34793c = (TextView) viewFindViewById.findViewById(R.id.channel_title);
        StackedIconView stackedIconView = (StackedIconView) viewFindViewById.findViewById(R.id.indicators_channel);
        this.f34794d = stackedIconView;
        this.f34795e = (LinearLayout) viewFindViewById.findViewById(R.id.channel_epg_elements);
        this.f34797g = new v3(4);
        n.e(stackedIconView);
    }

    /* JADX WARN: Code duplicated, block: B:6:0x0064  */
    /* JADX WARN: Multi-variable type inference failed */
    public final void a(ng.e eVar, d dVar) {
        this.f34796f = eVar;
        this.f34791a.setVisibility(0);
        this.f34792b.c(eVar);
        boolean z10 = m1.f35931a;
        this.f34793c.setText(m1.g(dVar.f34807d, eVar));
        n.g(this.f34794d, eVar, dVar.f34804a);
        String str = eVar.f29043a + "_" + dVar.f34808e;
        j<Long, List<ng.h>> jVar = dVar.f34813k.get(str);
        if (jVar != null) {
            cc.n nVar = g0.f588c;
            if (h0.t(10) + ((Number) jVar.f5588a).longValue() < System.currentTimeMillis() + g0.f586a) {
                jVar = null;
            }
        } else {
            jVar = null;
        }
        if (jVar != null) {
            c(dVar, (List) jVar.f5589b);
        } else {
            e2.f(e2.f761a, new o4(eVar, dVar, str, dVar.f34810g.get(), this));
        }
    }

    public void b(d dVar, ng.h hVar) {
    }

    /* JADX WARN: Code duplicated, block: B:48:0x0161  */
    public final void c(d dVar, List<? extends ng.h> list) {
        String str;
        ng.h hVar;
        Object next;
        View view;
        a7.b bVar = dVar.f34811h;
        cc.n nVar = dVar.j;
        int i10 = 1;
        Integer num = 1;
        bVar.getClass();
        LinearLayout linearLayout = this.f34795e;
        int childCount = linearLayout.getChildCount();
        int i11 = 0;
        while (true) {
            str = "epg_gap_item";
            if (i11 >= childCount) {
                break;
            }
            View childAt = linearLayout.getChildAt(i11);
            str = childAt instanceof TextView ? "epg_item" : "epg_gap_item";
            HashMap map = (HashMap) bVar.f412a;
            Object linkedList = map.get(str);
            if (linkedList == null) {
                linkedList = new LinkedList();
                map.put(str, linkedList);
            }
            ((LinkedList) linkedList).addLast(childAt);
            i11++;
        }
        linearLayout.removeAllViews();
        long jV = dVar.f34808e;
        for (ng.h hVar2 : list) {
            int iU = (int) ((hVar2.u() - jV) / h0.t(num));
            if (iU >= i10) {
                LinkedList linkedList2 = (LinkedList) ((HashMap) bVar.f412a).get(str);
                if (linkedList2 == null || linkedList2.isEmpty()) {
                    view = new View(dVar.f34804a);
                    view.setBackgroundResource(R.drawable.bg_tvg_epg_vert);
                } else {
                    view = (View) linkedList2.poll();
                }
                linearLayout.addView(view, new LinearLayout.LayoutParams(((Number) nVar.getValue()).intValue() * iU, i10));
            }
            dh.i iVar = new dh.i(dVar, 12);
            LinkedList linkedList3 = (LinkedList) ((HashMap) bVar.f412a).get("epg_item");
            TextView textView = (TextView) ((View) ((linkedList3 == null || linkedList3.isEmpty()) ? iVar.invoke() : linkedList3.poll()));
            Integer num2 = num;
            int iV = (int) ((hVar2.v() - Math.max(dVar.f34808e, hVar2.u())) / h0.t(num2));
            textView.setText(hVar2.r());
            textView.setOnClickListener(new sh.h0(2, this, hVar2));
            linearLayout.addView(textView, new LinearLayout.LayoutParams(((Number) nVar.getValue()).intValue() * iV, -2));
            jV = hVar2.v();
            num = num2;
            str = str;
            i10 = 1;
        }
        Iterator<T> it = list.iterator();
        while (true) {
            hVar = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            ng.h hVar3 = (ng.h) next;
            long jU = hVar3.u();
            long jV2 = hVar3.v();
            cc.n nVar2 = g0.f588c;
            long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
            if (jU <= jCurrentTimeMillis && jCurrentTimeMillis <= jV2) {
                break;
            }
        }
        ng.h hVar4 = (ng.h) next;
        if (hVar4 == null) {
            hVar4 = null;
        } else if (hVar4.u() > h0.t(30) + dVar.f34808e || hVar4.v() < dVar.f34808e) {
            hVar4 = null;
        }
        if (hVar4 == null) {
            ng.h hVar5 = (ng.h) s.c0(list);
            if (hVar5 != null) {
                long jU2 = hVar5.u();
                long jV3 = hVar5.v();
                long j = dVar.f34808e;
                if (jU2 <= j && j <= jV3) {
                    hVar = hVar5;
                }
            }
        } else {
            hVar = hVar4;
        }
        b(dVar, hVar);
    }
}
