package th;

import ag.g0;
import ag.h0;
import ah.e2;
import ah.i0;
import ah.k5;
import android.annotation.SuppressLint;
import android.app.Activity;
import android.os.Handler;
import android.view.View;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import cc.r;
import dc.s;
import dc.u;
import java.util.AbstractMap;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;
import kg.g3;
import kg.n0;
import og.t;
import og.y;
import og.z;
import oh.c1;
import oh.c4;
import oh.r1;
import oh.v3;
import pc.q;
import sh.h1;
import sh.k4;
import sh.r3;
import sh.s1;
import sh.x;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ChannelIconView;
import vh.j1;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public class c extends o<RecyclerView.d0, Object> {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Activity f34473f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public List<C0367c> f34474g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f34475h;

    public static final class a extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ChannelIconView f34476b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f34477c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f34478d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final TextView f34479e;

        public a(View view) {
            super(view);
            this.f34476b = (ChannelIconView) view.findViewById(R.id.item_icon);
            this.f34477c = (TextView) view.findViewById(R.id.item_counter);
            this.f34478d = (TextView) view.findViewById(R.id.item_title);
            this.f34479e = (TextView) view.findViewById(R.id.item_subtitle);
        }
    }

    public static final class b extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ChannelIconView f34480b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f34481c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f34482d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final TextView f34483e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final TextView f34484f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final View f34485g;

        public b(View view) {
            super(view);
            this.f34480b = (ChannelIconView) view.findViewById(R.id.item_icon);
            this.f34481c = (TextView) view.findViewById(R.id.item_title);
            this.f34482d = (TextView) view.findViewById(R.id.item_subtitle);
            this.f34483e = (TextView) view.findViewById(R.id.item_timer);
            this.f34484f = (TextView) view.findViewById(R.id.item_ch_name);
            this.f34485g = view.findViewById(R.id.icon_watched);
        }
    }

    /* JADX INFO: renamed from: th.c$c, reason: collision with other inner class name */
    public static final class C0367c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ng.c f34486a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ng.e f34487b;

        public C0367c() {
            this(3, null, null);
        }

        public C0367c(int i10, ng.c cVar, ng.e eVar) {
            cVar = (i10 & 1) != 0 ? null : cVar;
            eVar = (i10 & 2) != 0 ? null : eVar;
            this.f34486a = cVar;
            this.f34487b = eVar;
        }
    }

    public static final class d implements Runnable {
        public d() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            c cVar = c.this;
            try {
                q<? super String, ? super List<? extends T>, ? super T, r> qVar = cVar.f34530b;
                String strI = cVar.i();
                u uVar = u.f21755a;
                qVar.invoke(strI, uVar, null);
                c.k(cVar, uVar);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class e extends mh.a<b, ng.h> {
        public e(y yVar) {
            super(R.layout.d_list_item_show, yVar);
        }

        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, Object obj) {
            String strC;
            b bVar = (b) d0Var;
            ng.h hVar = (ng.h) obj;
            bVar.f34481c.setText(hVar.k());
            int i10 = hVar.f29071h;
            if (i10 != 0 && hVar.f29072i != 0 && hVar.j != null) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number);
                int i11 = hVar.f29071h;
                int i12 = hVar.f29072i;
                String str = hVar.j;
                StringBuilder sb2 = new StringBuilder();
                sb2.append(string);
                sb2.append(" ");
                sb2.append(i11);
                sb2.append(".");
                sb2.append(i12);
                strC = a0.a.c(sb2, " — ", str);
            } else if (i10 == 0 || hVar.f29072i == 0) {
                int i13 = hVar.f29072i;
                if (i13 != 0 && hVar.j != null) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    strC = studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number) + " " + hVar.f29072i + " — " + hVar.j;
                } else if (i13 != 0) {
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    strC = studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number) + " " + hVar.f29072i;
                } else {
                    strC = hVar.j;
                    if (strC == null) {
                        strC = null;
                    }
                }
            } else {
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                strC = studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number) + " " + hVar.f29071h + "." + hVar.f29072i;
            }
            String strE = h0.E(strC);
            bVar.f34482d.setText(strE);
            bVar.f34482d.setVisibility(strE != null ? 0 : 8);
            bVar.f34483e.setText(j1.n(hVar.u()) + "  " + j1.f(hVar.u(), j1.f35898a));
            bVar.f34480b.setVisibility(8);
            bVar.f34484f.setVisibility(8);
            e2.f761a.getClass();
            ng.e eVarH = i0.h(e2.f765e, hVar.f29064a);
            if (eVarH != null) {
                bVar.f34480b.c(eVarH);
                bVar.f34480b.setVisibility(0);
                bVar.f34484f.setText(eVarH.displayName());
                bVar.f34484f.setVisibility(0);
            }
            Integer numE = k5.e(null, hVar.A(), 1);
            bVar.f34485g.setVisibility(((double) (numE != null ? numE.intValue() : 0)) >= ((double) hVar.q()) * 0.9d ? 0 : 8);
            bVar.itemView.setOnClickListener(new c4(3, c.this, hVar));
            bVar.itemView.setOnLongClickListener(new k4(c.this, hVar, 1));
        }
    }

    public static final class f extends mh.a<a, ng.i> {
        public f(r1 r1Var) {
            super(R.layout.d_list_item, r1Var);
        }

        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, Object obj) {
            a aVar = (a) d0Var;
            ng.i iVar = (ng.i) obj;
            Object value = iVar.f29077m.getValue();
            if (value == null) {
                og.i iVar2 = iVar.f29017a;
                iVar2.getClass();
                value = Integer.valueOf(iVar2.f29994b);
            }
            if (value instanceof gg.a) {
                aVar.f34476b.d(((gg.a) value).f23529a);
            } else if (value instanceof Integer) {
                aVar.f34476b.a(((Number) value).intValue());
            }
            TextView textView = aVar.f34478d;
            TextView textView2 = aVar.f34477c;
            textView.setText(iVar.f29018b);
            HashSet hashSet = iVar.f29075k;
            textView2.setVisibility((hashSet != null ? hashSet.size() : 0) > 0 ? 0 : 8);
            boolean z10 = m1.f35931a;
            HashSet hashSet2 = iVar.f29075k;
            textView2.setText(m1.e(Integer.valueOf(hashSet2 != null ? hashSet2.size() : 0)));
            TextView textView3 = aVar.f34479e;
            if (textView3 != null) {
                textView3.setText((CharSequence) iVar.f29076l.getValue());
            }
            View view = aVar.itemView;
            c cVar = c.this;
            view.setOnClickListener(new sh.h0(1, cVar, iVar));
            aVar.itemView.setOnLongClickListener(new r3(1, cVar, iVar));
        }
    }

    public static final class g extends mh.a<a, Object> {
        public g(z zVar) {
            super(R.layout.d_list_item_nosub, zVar);
        }

        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, final Object obj) {
            a aVar = (a) d0Var;
            if (obj instanceof ng.c) {
                ng.c cVar = (ng.c) obj;
                String str = cVar.f29020d;
                if (str != null) {
                    aVar.f34476b.b(str);
                } else {
                    cVar.f29017a.getClass();
                    aVar.f34476b.a(cVar.f29017a.f29994b);
                }
                aVar.f34478d.setText(cVar.f29018b);
                aVar.f34477c.setVisibility(8);
            } else if (obj instanceof ng.e) {
                ng.e eVar = (ng.e) obj;
                aVar.f34476b.c(eVar);
                aVar.f34478d.setText(eVar.displayName());
                aVar.f34477c.setVisibility(8);
            }
            View view = aVar.itemView;
            final c cVar2 = c.this;
            view.setOnClickListener(new View.OnClickListener() { // from class: th.d
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    Object obj2 = obj;
                    if (obj2 != null) {
                        cVar2.h(obj2);
                    }
                }
            });
            aVar.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: th.e
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view2) {
                    Object obj2 = obj;
                    if (obj2 == null) {
                        return true;
                    }
                    cVar2.e(obj2);
                    return true;
                }
            });
        }
    }

    public static final class h<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return com.google.android.gms.common.api.internal.n.b(((ng.i) t10).f29018b, ((ng.i) t11).f29018b);
        }
    }

    public static final class i<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return com.google.android.gms.common.api.internal.n.b(((ng.i) t10).f29018b, ((ng.i) t11).f29018b);
        }
    }

    public static final class j<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return com.google.android.gms.common.api.internal.n.b(((ng.i) t10).f29018b, ((ng.i) t11).f29018b);
        }
    }

    public static final class k<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return com.google.android.gms.common.api.internal.n.b(((ng.i) t10).f29018b, ((ng.i) t11).f29018b);
        }
    }

    public c(Activity activity, pc.a<r> aVar) {
        super(aVar);
        this.f34473f = activity;
        this.f34474g = u.f21755a;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        this.f34475h = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_archive);
    }

    public static ArrayList g(List list, pc.l lVar) {
        TreeMap treeMap = new TreeMap();
        if (list != null) {
            for (Object obj : list) {
                Object objInvoke = lVar.invoke(obj);
                Object arrayList = treeMap.get(objInvoke);
                if (arrayList == null) {
                    arrayList = new ArrayList();
                    treeMap.put(objInvoke, arrayList);
                }
                ((ArrayList) arrayList).add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList(treeMap.size());
        for (Map.Entry entry : treeMap.entrySet()) {
            String str = (String) entry.getKey();
            ArrayList arrayList3 = (ArrayList) entry.getValue();
            if (arrayList3.size() == 1) {
                arrayList2.add(arrayList3.get(0));
            } else {
                ng.i iVar = new ng.i(ah.c.f697d, str, (Integer) 1604);
                iVar.q(arrayList3);
                arrayList2.add(iVar);
            }
        }
        return arrayList2;
    }

    public static ArrayList j(int i10) {
        TreeSet treeSet = new TreeSet();
        treeSet.addAll(ah.k.f868a.e(i10).f649a);
        return g(s.x0(treeSet), new s1(2));
    }

    public static void k(c cVar, List list) {
        cVar.f34474g = list;
        g0.d(new n0(list, cVar, new x(cVar.f34473f), null, 3));
    }

    public static List l(int i10) {
        ArrayList arrayList = new ArrayList();
        AbstractMap abstractMap = ah.k.f868a.e(i10).f652d;
        for (String str : abstractMap.keySet()) {
            ng.i iVar = new ng.i(ah.c.f697d, str, 4);
            iVar.q(g((List) abstractMap.get(str), new lh.m(8)));
            arrayList.add(iVar);
        }
        return s.r0(arrayList, new h());
    }

    public static void m(ArrayList arrayList) {
        ah.b bVarE = ah.k.f868a.e(1);
        AbstractMap abstractMap = bVarE.f653e;
        AbstractMap abstractMap2 = bVarE.f652d;
        AbstractMap abstractMap3 = bVarE.f651c;
        AbstractMap abstractMap4 = bVarE.f650b;
        arrayList.add(new ng.i(ah.c.f709q, (String) null, 6));
        if (((int) g3.P0.t(true)) >= 0) {
            arrayList.add(new ng.i(ah.c.f712t, (String) null, 6));
        }
        if (!abstractMap4.isEmpty()) {
            ng.i iVar = new ng.i(ah.c.f698e, (String) null, 6);
            iVar.q(abstractMap4.values());
            arrayList.add(iVar);
        }
        if (!abstractMap3.isEmpty()) {
            ng.i iVar2 = new ng.i(ah.c.f701h, (String) null, 6);
            iVar2.q(abstractMap3.values());
            arrayList.add(iVar2);
        }
        if (!abstractMap2.isEmpty()) {
            ng.i iVar3 = new ng.i(ah.c.f703k, (String) null, 6);
            iVar3.q(abstractMap2.values());
            arrayList.add(iVar3);
        }
        if (abstractMap.isEmpty()) {
            return;
        }
        ng.i iVar4 = new ng.i(ah.c.f706n, (String) null, 6);
        iVar4.q(abstractMap.values());
        arrayList.add(iVar4);
    }

    public static void n(ArrayList arrayList) {
        ah.b bVarE = ah.k.f868a.e(2);
        AbstractMap abstractMap = bVarE.f653e;
        AbstractMap abstractMap2 = bVarE.f652d;
        AbstractMap abstractMap3 = bVarE.f651c;
        AbstractMap abstractMap4 = bVarE.f650b;
        arrayList.add(new ng.i(ah.c.f710r, (String) null, 6));
        if (((int) g3.P0.t(true)) >= 0) {
            arrayList.add(new ng.i(ah.c.u, (String) null, 6));
        }
        if (!abstractMap4.isEmpty()) {
            ng.i iVar = new ng.i(ah.c.f699f, (String) null, 6);
            iVar.q(abstractMap4.values());
            arrayList.add(iVar);
        }
        if (!abstractMap3.isEmpty()) {
            ng.i iVar2 = new ng.i(ah.c.f702i, (String) null, 6);
            iVar2.q(abstractMap3.values());
            arrayList.add(iVar2);
        }
        if (!abstractMap2.isEmpty()) {
            ng.i iVar3 = new ng.i(ah.c.f704l, (String) null, 6);
            iVar3.q(abstractMap2.values());
            arrayList.add(iVar3);
        }
        if (abstractMap.isEmpty()) {
            return;
        }
        ng.i iVar4 = new ng.i(ah.c.f707o, (String) null, 6);
        iVar4.q(abstractMap.values());
        arrayList.add(iVar4);
    }

    public static List o(int i10) {
        ArrayList arrayList = new ArrayList();
        AbstractMap abstractMap = ah.k.f868a.e(i10).f650b;
        for (String str : abstractMap.keySet()) {
            ng.i iVar = new ng.i(ah.c.f697d, str, 4);
            iVar.q(g((List) abstractMap.get(str), new h1(4)));
            arrayList.add(iVar);
        }
        return s.r0(arrayList, new i());
    }

    public static List p(int i10) {
        ArrayList arrayList = new ArrayList();
        AbstractMap abstractMap = ah.k.f868a.e(i10).f653e;
        for (String str : abstractMap.keySet()) {
            ng.i iVar = new ng.i(ah.c.f697d, str, 4);
            iVar.q(g((List) abstractMap.get(str), new og.q(6)));
            arrayList.add(iVar);
        }
        return s.r0(arrayList, new j());
    }

    public static ArrayList q(int i10) throws InterruptedException {
        TreeSet treeSet = new TreeSet();
        ah.k.d(ah.k.f868a, Collections.singletonList(ng.b.f29012a.getValue()), null, false, new ah.i(i10, treeSet), 14);
        return g(s.x0(treeSet), new t(5));
    }

    public static List s(int i10) {
        ArrayList arrayList = new ArrayList();
        AbstractMap abstractMap = ah.k.f868a.e(i10).f651c;
        for (String str : abstractMap.keySet()) {
            ng.i iVar = new ng.i(ah.c.f697d, str, 4);
            iVar.q(g((List) abstractMap.get(str), new v3(3)));
            arrayList.add(iVar);
        }
        return s.r0(arrayList, new k());
    }

    @Override // th.o
    public final void a() {
        cc.n nVar = g0.f588c;
        Integer num = 50;
        long jLongValue = num.longValue();
        d dVar = new d();
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(dVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(dVar, jLongValue);
        }
    }

    @Override // th.o
    public final boolean b(Object obj) {
        if (obj instanceof ng.h) {
            return true;
        }
        if (obj instanceof ng.i) {
            HashSet hashSet = ((ng.i) obj).f29075k;
            if ((hashSet != null ? hashSet.size() : 0) > 0) {
                return true;
            }
        }
        return false;
    }

    @Override // th.o
    @SuppressLint({"SetTextI18n"})
    public final mh.s c() {
        mh.s sVar = new mh.s(0);
        mh.s.a aVar = new mh.s.a(ng.h.class, new e(new y(8)));
        ArrayList arrayList = sVar.j;
        arrayList.add(aVar);
        arrayList.add(new mh.s.a(ng.i.class, new f(new r1(5))));
        arrayList.add(new mh.s.a(null, new g(new z(7))));
        return sVar;
    }

    @Override // th.o
    public final void d() {
        if (this.f34474g.isEmpty()) {
            this.f34533e.invoke();
            this.f34529a.invoke();
            return;
        }
        C0367c c0367c = (C0367c) s.i0(this.f34474g);
        List<C0367c> listX = s.X(1, this.f34474g);
        Object obj = c0367c.f34486a;
        if (obj == null) {
            obj = c0367c.f34487b;
        }
        this.f34474g = listX;
        g0.d(new n0(listX, this, new x(this.f34473f), obj, 3));
    }

    @Override // th.o
    public final void e(Object obj) {
        boolean z10 = obj instanceof ng.i;
        Activity activity = this.f34473f;
        if (z10) {
            if (((ng.i) obj).f29074i == ah.c.f715x) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recent_channels), (pc.a) null, 6);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_delete), null, null, false, false, new gg.a(85), null, null, null, null, null, false, null, null, false, new ag.d(19), 65502);
                hVar.g(activity);
                return;
            }
            return;
        }
        if (obj instanceof ng.c) {
            oh.u.c((ng.c) obj, activity, null, 12);
        } else if (obj instanceof ng.e) {
            c1.b((ng.e) obj, this.f34473f, null, null, null, 28);
        }
    }

    public final void h(Object obj) {
        if (obj instanceof ng.c) {
            k(this, s.m0(this.f34474g, new C0367c(2, (ng.c) obj, null)));
        } else if (obj instanceof ng.e) {
            k(this, s.m0(this.f34474g, new C0367c(1, null, (ng.e) obj)));
        } else if (obj instanceof ng.h) {
            this.f34531c.invoke(obj);
        }
    }

    public String i() {
        return this.f34475h;
    }

    public void r(ArrayList<Object> arrayList) {
        if ((jg.a.f25653b & 2) == 2) {
            arrayList.add(new ng.i(ah.c.f694a, (String) null, 6));
            arrayList.add(new ng.i(ah.c.f695b, (String) null, 6));
            arrayList.add(new ng.i(ah.c.f696c, (String) null, 6));
            if (!studio.scillarium.ottnavigator.a.f33453f && ((int) g3.C3.t(true)) >= 0) {
                arrayList.add(new ng.i(ah.c.f714w, (String) null, 6));
            }
            if (((int) g3.f26674f3.t(true)) >= 0) {
                arrayList.add(new ng.i(ah.c.f715x, (String) null, 6));
            }
        }
        e2.f761a.getClass();
        arrayList.addAll(i0.j(e2.f765e, 6));
    }
}
