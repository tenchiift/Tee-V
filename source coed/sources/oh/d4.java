package oh;

import ah.d5;
import ah.k5;
import android.annotation.SuppressLint;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.os.Handler;
import android.view.KeyEvent;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.RecyclerView;
import com.ctc.wstx.cfg.XmlConsts;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.LinkedList;
import java.util.List;
import net.steamcrafted.materialiconlib.MaterialIconView;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.IconWithText;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final class d4 extends lh.b {
    public IconWithText V;
    public IconWithText W;
    public IconWithText X;
    public IconWithText Y;
    public TextView Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public TextView f30225a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public ShowDescriptionView f30226b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public TextView f30227c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public ImageView f30228d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public RecyclerView f30229e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public mh.p<jh.j> f30230f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public View f30231g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public RecyclerView f30232h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public mh.p<jh.j> f30233i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public View f30234j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public View f30235k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public jh.j f30236l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final boolean f30237m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final boolean f30238n0;
    public final jh.c0 o0;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public final cc.n f30239p0;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public jh.j f30240q0;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public boolean f30241r0;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public String f30242s0;

    public final class a extends mh.a<d, jh.j> {
        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:16:0x0031  */
        /* JADX WARN: Code duplicated, block: B:21:0x0042  */
        /* JADX WARN: Illegal instructions before constructor call */
        public a() {
            int i10;
            String strY = kg.g3.f26760u4.y(true);
            if (strY != null) {
                switch (strY) {
                    case "card_s":
                        i10 = R.layout.vod_screen_item_small;
                        break;
                    case "hor":
                        i10 = R.layout.vod_screen_item_hor;
                        break;
                    case "card":
                        i10 = R.layout.vod_screen_item;
                        break;
                    case "vert":
                        i10 = R.layout.vod_screen_item_hor;
                        break;
                    default:
                        i10 = R.layout.vod_screen_item_list;
                        break;
                }
            } else {
                i10 = R.layout.vod_screen_item_list;
            }
            super(i10, new og.u(2));
        }

        /* JADX WARN: Code duplicated, block: B:13:0x0069  */
        /* JADX WARN: Code duplicated, block: B:15:0x0074  */
        /* JADX WARN: Code duplicated, block: B:17:0x007c  */
        /* JADX WARN: Code duplicated, block: B:20:0x0087  */
        /* JADX WARN: Code duplicated, block: B:21:0x008e  */
        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, Object obj) {
            String strE;
            String str;
            jh.j jVar;
            d dVar = (d) d0Var;
            final jh.j jVar2 = (jh.j) obj;
            final d4 d4Var = d4.this;
            fg.c cVar = jVar2.f25967c;
            ag.y<jh.j> yVar = jVar2.f25968d;
            int i10 = 0;
            if (cVar.f22882p != null) {
                dVar.f30250c.setVisibility(0);
                ImageView imageView = dVar.f30250c;
                String str2 = jVar2.f25967c.f22882p;
                y2.d dVarA = y2.a.a(imageView.getContext());
                h3.g.a aVar = new h3.g.a(imageView.getContext());
                aVar.f23766c = str2;
                aVar.d(imageView);
                aVar.b(true);
                dVarA.a(aVar.a());
            } else {
                dVar.f30250c.setVisibility(8);
            }
            MaterialIconView materialIconView = dVar.f30249b;
            TextView textView = dVar.f30253f;
            TextView textView2 = dVar.f30252e;
            materialIconView.setIcon(Integer.valueOf(jVar2.f()));
            if (d4Var.f30238n0) {
                fg.c cVar2 = jVar2.f25967c;
                if (cVar2.f22882p == null || !cVar2.n()) {
                    textView2.setVisibility(0);
                    if (jVar2.f25967c.n()) {
                        strE = jVar2.f25967c.e();
                    } else {
                        str = jVar2.f25967c.f22868a;
                        jVar = d4Var.f30236l0;
                        if (jVar == null) {
                            jVar = null;
                        }
                        if (kotlin.jvm.internal.l.a(str, jVar.f25967c.f22868a)) {
                            strE = jVar2.f25967c.c();
                        } else {
                            strE = jVar2.f25967c.e();
                        }
                    }
                    textView2.setText(strE);
                } else {
                    textView2.setVisibility(8);
                }
            } else {
                textView2.setVisibility(0);
                if (jVar2.f25967c.n()) {
                    str = jVar2.f25967c.f22868a;
                    jVar = d4Var.f30236l0;
                    if (jVar == null) {
                        jVar = null;
                    }
                    if (kotlin.jvm.internal.l.a(str, jVar.f25967c.f22868a)) {
                        strE = jVar2.f25967c.c();
                    } else {
                        strE = jVar2.f25967c.e();
                    }
                } else {
                    strE = jVar2.f25967c.e();
                }
                textView2.setText(strE);
            }
            dVar.f30251d.setVisibility(k5.e(jVar2, null, 2) != null ? 0 : 8);
            textView.setVisibility(yVar.f624b > 0 ? 0 : 8);
            boolean z10 = vh.m1.f35931a;
            textView.setText(vh.m1.e(Integer.valueOf(yVar.f624b)));
            dVar.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: oh.b4
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    d4 d4Var2 = d4Var;
                    FragmentActivity fragmentActivityK = d4Var2.K();
                    jh.j jVar3 = d4Var2.f30236l0;
                    if (jVar3 == null) {
                        jVar3 = null;
                    }
                    u3.b(fragmentActivityK, jVar2, jVar3, false, new dh.i(d4Var2, 6), 8);
                    return true;
                }
            });
            dVar.itemView.setOnClickListener(new c4(i10, jVar2, d4Var));
        }
    }

    public final class b extends mh.a<c, jh.j> {
        public b() {
            super(R.layout.vod_screen_dir_item, new og.w(1));
        }

        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, Object obj) {
            c cVar = (c) d0Var;
            final jh.j jVar = (jh.j) obj;
            final d4 d4Var = d4.this;
            fg.c cVar2 = jVar.f25967c;
            ag.y<jh.j> yVar = jVar.f25968d;
            int i10 = 1;
            if (cVar2.f22882p != null) {
                cVar.f30246c.setVisibility(0);
                ImageView imageView = cVar.f30246c;
                String str = jVar.f25967c.f22882p;
                y2.d dVarA = y2.a.a(imageView.getContext());
                h3.g.a aVar = new h3.g.a(imageView.getContext());
                aVar.f23766c = str;
                aVar.d(imageView);
                aVar.b(true);
                dVarA.a(aVar.a());
            } else {
                cVar.f30246c.setVisibility(8);
            }
            MaterialIconView materialIconView = cVar.f30245b;
            TextView textView = cVar.f30248e;
            materialIconView.setIcon(Integer.valueOf(jVar.f()));
            cVar.f30247d.setText(jVar.f25967c.e());
            textView.setVisibility(yVar.f624b > 0 ? 0 : 8);
            boolean z10 = vh.m1.f35931a;
            textView.setText(vh.m1.e(Integer.valueOf(yVar.f624b)));
            cVar.itemView.setOnClickListener(new l2(i10, d4Var, jVar));
            cVar.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: oh.e4
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    d4 d4Var2 = d4Var;
                    FragmentActivity fragmentActivityK = d4Var2.K();
                    jh.j jVar2 = d4Var2.f30236l0;
                    if (jVar2 == null) {
                        jVar2 = null;
                    }
                    u3.b(fragmentActivityK, jVar, jVar2, false, new x3(d4Var2, 1), 8);
                    return true;
                }
            });
        }
    }

    public static final class c extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final MaterialIconView f30245b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ImageView f30246c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f30247d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final TextView f30248e;

        public c(View view) {
            super(view);
            this.f30245b = (MaterialIconView) view.findViewById(R.id.vod_poster_none);
            this.f30246c = (ImageView) view.findViewById(R.id.vod_poster);
            this.f30247d = (TextView) view.findViewById(R.id.vod_title);
            this.f30248e = (TextView) view.findViewById(R.id.item_counter);
        }
    }

    public static final class d extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final MaterialIconView f30249b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ImageView f30250c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final View f30251d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final TextView f30252e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final TextView f30253f;

        public d(View view) {
            super(view);
            this.f30249b = (MaterialIconView) view.findViewById(R.id.vod_poster_none);
            this.f30250c = (ImageView) view.findViewById(R.id.vod_poster);
            this.f30251d = view.findViewById(R.id.vod_seen);
            this.f30252e = (TextView) view.findViewById(R.id.vod_title);
            this.f30253f = (TextView) view.findViewById(R.id.item_counter);
        }
    }

    public static final /* synthetic */ class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f30254a;

        static {
            int[] iArr = new int[ng.j.values().length];
            try {
                cc.n nVar = ng.j.f29078c;
                iArr[4] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                cc.n nVar2 = ng.j.f29078c;
                iArr[5] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                cc.n nVar3 = ng.j.f29078c;
                iArr[9] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                cc.n nVar4 = ng.j.f29078c;
                iArr[10] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                cc.n nVar5 = ng.j.f29078c;
                iArr[6] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                cc.n nVar6 = ng.j.f29078c;
                iArr[7] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                cc.n nVar7 = ng.j.f29078c;
                iArr[3] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            f30254a = iArr;
        }
    }

    public static final class f implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ sh.x f30255a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ d4 f30256b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ jh.j f30257c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ jh.j f30258d;

        public f(sh.x xVar, d4 d4Var, jh.j jVar, jh.j jVar2) {
            this.f30255a = xVar;
            this.f30256b = d4Var;
            this.f30257c = jVar;
            this.f30258d = jVar2;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f30255a.b();
                this.f30256b.W(this.f30257c, this.f30258d);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class g implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ sh.x f30259a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ jh.j f30260b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ d4 f30261c;

        public g(sh.x xVar, jh.j jVar, d4 d4Var) {
            this.f30259a = xVar;
            this.f30260b = jVar;
            this.f30261c = d4Var;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f30259a.b();
                jh.j jVar = this.f30260b;
                d4 d4Var = this.f30261c;
                if (jVar != null) {
                    d4.V(d4Var, jVar, null, 6);
                    return;
                }
                boolean z10 = vh.m1.f35931a;
                FragmentActivity fragmentActivityD = d4Var.d();
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                vh.m1.B(fragmentActivityD, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found), null);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class h implements pc.a<Integer> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ LinkedHashSet<jh.j> f30262a;

        public h(LinkedHashSet<jh.j> linkedHashSet) {
            this.f30262a = linkedHashSet;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // pc.a
        public final Object invoke() {
            dc.y yVar = new dc.y(this.f30262a.iterator());
            while (yVar.f21760a.hasNext()) {
                dc.x xVar = (dc.x) yVar.next();
                if (k5.e((jh.j) xVar.f21759b, null, 2) == null) {
                    return Integer.valueOf(xVar.f21758a);
                }
            }
            return -1;
        }
    }

    public static final class i implements Runnable {
        public i() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                d4.this.Y(null);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class j implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f30264a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ sh.x f30265b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ d4 f30266c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ LinkedHashSet f30267d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ kotlin.jvm.internal.a0 f30268e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ jh.j f30269f;

        public j(WeakReference weakReference, sh.x xVar, d4 d4Var, LinkedHashSet linkedHashSet, kotlin.jvm.internal.a0 a0Var, jh.j jVar) {
            this.f30264a = weakReference;
            this.f30265b = xVar;
            this.f30266c = d4Var;
            this.f30267d = linkedHashSet;
            this.f30268e = a0Var;
            this.f30269f = jVar;
        }

        /* JADX WARN: Type inference incomplete: some casts might be missing */
        @Override // java.lang.Runnable
        public final void run() {
            d4 d4Var = this.f30266c;
            cc.n nVar = d4Var.f30239p0;
            try {
                View view = (View) this.f30264a.get();
                if (view != null && view.isAttachedToWindow()) {
                    this.f30265b.b();
                    boolean zBooleanValue = ((Boolean) nVar.getValue()).booleanValue();
                    kotlin.jvm.internal.a0 a0Var = this.f30268e;
                    jh.j jVar = this.f30269f;
                    LinkedHashSet linkedHashSet = this.f30267d;
                    if (zBooleanValue) {
                        LinkedHashSet linkedHashSet2 = ((Boolean) nVar.getValue()).booleanValue() ? new LinkedHashSet() : linkedHashSet;
                        Iterable iterable = (Iterable) a0Var.f27018a;
                        ArrayList arrayList = new ArrayList();
                        for (Object obj : iterable) {
                            cc.n nVar2 = ag.g0.f588c;
                            if (System.currentTimeMillis() + ag.g0.f586a < ((jh.j) obj).f25972h) {
                                arrayList.add(obj);
                            }
                        }
                        int size = arrayList.size();
                        int i10 = 0;
                        while (i10 < size) {
                            Object obj2 = arrayList.get(i10);
                            i10++;
                            jh.j jVar2 = (jh.j) obj2;
                            if (e.f30254a[jVar2.f25966b.ordinal()] == 7) {
                                linkedHashSet.add(jVar2);
                            } else {
                                linkedHashSet2.add(jVar2);
                            }
                        }
                        if (linkedHashSet2.isEmpty()) {
                            View view2 = d4Var.f30231g0;
                            if (view2 == null) {
                                view2 = null;
                            }
                            view2.setVisibility(8);
                        } else {
                            mh.p<jh.j> pVar = d4Var.f30233i0;
                            if (pVar != null) {
                                pVar.i(dc.s.x0(linkedHashSet2));
                            }
                            View view3 = d4Var.f30231g0;
                            if (view3 == null) {
                                view3 = null;
                            }
                            view3.setVisibility(0);
                        }
                        mh.p<jh.j> pVar2 = d4Var.f30230f0;
                        if (pVar2 == null) {
                            pVar2 = null;
                        }
                        List<T> list = pVar2.f28487h;
                        if (!linkedHashSet.isEmpty()) {
                            int size2 = list.size();
                            list.addAll(linkedHashSet);
                            pVar2.f28488i.notifyItemRangeInserted(size2, linkedHashSet.size());
                        }
                        if (linkedHashSet2.isEmpty()) {
                            mh.p<jh.j> pVar3 = d4Var.f30230f0;
                            if (pVar3 == null) {
                                pVar3 = null;
                            }
                            pVar3.f(jVar, null);
                            RecyclerView recyclerView = d4Var.f30229e0;
                            if (recyclerView == null) {
                                recyclerView = null;
                            }
                            recyclerView.requestFocus();
                        } else {
                            mh.p<jh.j> pVar4 = d4Var.f30233i0;
                            if (pVar4 != null) {
                            }
                            mh.p<jh.j> pVar5 = d4Var.f30233i0;
                            if (pVar5 != null) {
                                pVar5.e();
                            }
                        }
                    } else {
                        Iterable iterable2 = (Iterable) a0Var.f27018a;
                        ArrayList arrayList2 = new ArrayList();
                        for (Object obj3 : iterable2) {
                            cc.n nVar3 = ag.g0.f588c;
                            if (System.currentTimeMillis() + ag.g0.f586a < ((jh.j) obj3).f25972h) {
                                arrayList2.add(obj3);
                            }
                        }
                        linkedHashSet.addAll(arrayList2);
                        mh.p<jh.j> pVar6 = d4Var.f30230f0;
                        if (pVar6 == null) {
                            pVar6 = null;
                        }
                        List<T> list2 = pVar6.f28487h;
                        if (!linkedHashSet.isEmpty()) {
                            int size3 = list2.size();
                            list2.addAll(linkedHashSet);
                            pVar6.f28488i.notifyItemRangeInserted(size3, linkedHashSet.size());
                        }
                        mh.p<jh.j> pVar7 = d4Var.f30230f0;
                        if (pVar7 == null) {
                            pVar7 = null;
                        }
                        pVar7.f(jVar, new h(linkedHashSet));
                        RecyclerView recyclerView2 = d4Var.f30229e0;
                        if (recyclerView2 == null) {
                            recyclerView2 = null;
                        }
                        recyclerView2.requestFocus();
                    }
                    if (linkedHashSet.size() <= 20) {
                        IconWithText iconWithText = d4Var.V;
                        if (iconWithText == null) {
                            iconWithText = null;
                        }
                        iconWithText.setVisibility(8);
                        return;
                    }
                    HashSet hashSet = new HashSet();
                    Iterator it = linkedHashSet.iterator();
                    while (it.hasNext()) {
                        Collection collectionG = ((jh.j) it.next()).f25967c.g();
                        hashSet.addAll(collectionG != null ? collectionG : dc.u.f21755a);
                        if (hashSet.size() >= 3) {
                            break;
                        }
                    }
                    IconWithText iconWithText2 = d4Var.V;
                    if (iconWithText2 == null) {
                        iconWithText2 = null;
                    }
                    iconWithText2.setVisibility(hashSet.size() >= 3 ? 0 : 8);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class k implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f30270a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ sh.x f30271b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ d4 f30272c;

        public k(WeakReference weakReference, sh.x xVar, d4 d4Var) {
            this.f30270a = weakReference;
            this.f30271b = xVar;
            this.f30272c = d4Var;
        }

        @Override // java.lang.Runnable
        public final void run() {
            d4 d4Var = this.f30272c;
            try {
                View view = (View) this.f30270a.get();
                if (view != null && view.isAttachedToWindow()) {
                    this.f30271b.b();
                    boolean z10 = vh.m1.f35931a;
                    FragmentActivity fragmentActivityD = d4Var.d();
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    vh.m1.B(fragmentActivityD, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found), null);
                    TextView textView = d4Var.Z;
                    if (textView == null) {
                        textView = null;
                    }
                    textView.requestFocus();
                    IconWithText iconWithText = d4Var.V;
                    if (iconWithText == null) {
                        iconWithText = null;
                    }
                    iconWithText.setVisibility(8);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class l implements Runnable {
        public l() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            d4 d4Var = d4.this;
            try {
                androidx.fragment.app.c cVar = d4Var.f2824w;
                studio.scillarium.ottnavigator.c cVar2 = cVar instanceof studio.scillarium.ottnavigator.c ? (studio.scillarium.ottnavigator.c) cVar : null;
                if (cVar2 != null) {
                    d4 d4Var2 = new d4();
                    jh.j jVar = d4Var.f30236l0;
                    if (jVar == null) {
                        jVar = null;
                    }
                    d4Var2.f30240q0 = jVar;
                    cc.r rVar = cc.r.f5602a;
                    cVar2.l0("vod", d4Var2, false, new jd.a());
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public d4() {
        String strY = kg.g3.f26760u4.y(true);
        boolean z10 = kotlin.jvm.internal.l.a(strY, "hor") || kotlin.jvm.internal.l.a(strY, "vert");
        this.f30237m0 = z10;
        cc.n nVar = vh.p.f35950a;
        this.f30238n0 = !vh.p.i() && z10 && kg.f3.f26634v.a();
        this.o0 = new jh.c0();
        this.f30239p0 = new cc.n(new ah.u3(this, 7));
    }

    public static void V(d4 d4Var, jh.j jVar, jh.j jVar2, int i10) {
        if ((i10 & 1) != 0) {
            ah.e2.f761a.getClass();
            jVar = ah.e2.f768h.f741b;
        }
        if ((i10 & 2) != 0) {
            jVar2 = null;
        }
        d4Var.U(jVar, jVar2, false);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:193:0x0390  */
    /* JADX WARN: Code duplicated, block: B:198:0x03b2  */
    /* JADX WARN: Code duplicated, block: B:211:0x03d0  */
    /* JADX WARN: Code duplicated, block: B:213:0x03d4  */
    /* JADX WARN: Code duplicated, block: B:217:0x03de  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // androidx.fragment.app.c
    @SuppressLint({"SetTextI18n"})
    public final void H(View view) {
        int i10;
        mh.p<jh.j> pVar;
        mh.p<jh.j> pVar2;
        int dimensionPixelSize;
        int iHashCode;
        boolean z10 = kg.a.f26494a;
        this.V = (IconWithText) view.findViewById(R.id.filter_by_genres);
        this.W = (IconWithText) view.findViewById(R.id.vod_search);
        this.X = (IconWithText) view.findViewById(R.id.vod_sort);
        this.Y = (IconWithText) view.findViewById(R.id.vod_config);
        this.Z = (TextView) view.findViewById(R.id.vod_dir_name);
        this.f30225a0 = (TextView) view.findViewById(R.id.vod_path_to_dir);
        this.f30231g0 = view.findViewById(R.id.vod_dir_list_holder);
        this.f30232h0 = (RecyclerView) view.findViewById(R.id.vod_dir_list);
        int i11 = 1;
        String strY = kg.g3.f26760u4.y(true);
        RecyclerView recyclerView = (RecyclerView) view.findViewById(kotlin.jvm.internal.l.a(strY, "hor") ? R.id.vod_list_hor : kotlin.jvm.internal.l.a(strY, "vert") ? R.id.vod_list_vert : R.id.vod_list);
        this.f30229e0 = recyclerView;
        int i12 = 0;
        recyclerView.setVisibility(0);
        this.f30228d0 = (ImageView) view.findViewById(R.id.vod_list_bg);
        this.f30234j0 = view.findViewById(R.id.background_cover);
        View viewFindViewById = view.findViewById(R.id.vod_list_bgcl_drop);
        if (viewFindViewById != null) {
            boolean z11 = vh.m1.f35931a;
            viewFindViewById.setBackground(new ColorDrawable(vh.m1.c(R.attr.bg_normal, L())));
            viewFindViewById.setAlpha(0.3f);
        } else {
            viewFindViewById = null;
        }
        this.f30235k0 = viewFindViewById;
        boolean z12 = this.f30237m0;
        this.f30227c0 = z12 ? (TextView) view.findViewById(R.id.item_counter_hor) : null;
        ShowDescriptionView showDescriptionView = (ShowDescriptionView) view.findViewById(z12 ? R.id.item_desc_hor : R.id.item_desc_r);
        this.f30226b0 = showDescriptionView;
        showDescriptionView.setVisibility(0);
        ShowDescriptionView showDescriptionView2 = this.f30226b0;
        if (showDescriptionView2 == null) {
            showDescriptionView2 = null;
        }
        ShowDescriptionView.h(showDescriptionView2, false, 1);
        if (z12) {
            ShowDescriptionView showDescriptionView3 = this.f30226b0;
            if (showDescriptionView3 == null) {
                showDescriptionView3 = null;
            }
            showDescriptionView3.setPosterAllowed(false);
            ShowDescriptionView showDescriptionView4 = this.f30226b0;
            if (showDescriptionView4 == null) {
                showDescriptionView4 = null;
            }
            showDescriptionView4.setPosterAllowedAlways(false);
        }
        ShowDescriptionView showDescriptionView5 = this.f30226b0;
        if (showDescriptionView5 == null) {
            showDescriptionView5 = null;
        }
        showDescriptionView5.c(false);
        int i13 = 8;
        if (!z12) {
            ShowDescriptionView showDescriptionView6 = this.f30226b0;
            if (showDescriptionView6 == null) {
                showDescriptionView6 = null;
            }
            String strY2 = kg.g3.f26782y4.y(true);
            showDescriptionView6.setVisibility((!kotlin.jvm.internal.l.a(strY2, XmlConsts.XML_SA_YES) && (kotlin.jvm.internal.l.a(strY2, XmlConsts.XML_SA_NO) || vh.m1.p(null))) ? 8 : 0);
        }
        IconWithText iconWithText = this.V;
        if (iconWithText == null) {
            iconWithText = null;
        }
        iconWithText.m471setIconQDZElBA(103);
        boolean z13 = vh.m1.f35931a;
        if (!vh.m1.p(null)) {
            IconWithText iconWithText2 = this.V;
            if (iconWithText2 == null) {
                iconWithText2 = null;
            }
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            iconWithText2.a(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_categories), true);
        }
        IconWithText iconWithText3 = this.V;
        if (iconWithText3 == null) {
            iconWithText3 = null;
        }
        vh.m1.a(iconWithText3);
        IconWithText iconWithText4 = this.V;
        if (iconWithText4 == null) {
            iconWithText4 = null;
        }
        int i14 = 2;
        iconWithText4.setOnClickListener(new jg.f1(this, i14));
        IconWithText iconWithText5 = this.V;
        if (iconWithText5 == null) {
            iconWithText5 = null;
        }
        iconWithText5.setVisibility(8);
        IconWithText iconWithText6 = this.W;
        if (iconWithText6 == null) {
            iconWithText6 = null;
        }
        iconWithText6.m471setIconQDZElBA(69);
        if (!vh.m1.p(null)) {
            IconWithText iconWithText7 = this.W;
            if (iconWithText7 == null) {
                iconWithText7 = null;
            }
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            iconWithText7.a(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_search), true);
        }
        IconWithText iconWithText8 = this.W;
        if (iconWithText8 == null) {
            iconWithText8 = null;
        }
        vh.m1.a(iconWithText8);
        IconWithText iconWithText9 = this.W;
        if (iconWithText9 == null) {
            iconWithText9 = null;
        }
        iconWithText9.setOnClickListener(new y3(this, i12));
        IconWithText iconWithText10 = this.X;
        if (iconWithText10 == null) {
            iconWithText10 = null;
        }
        iconWithText10.m471setIconQDZElBA(102);
        if (!vh.m1.p(null)) {
            IconWithText iconWithText11 = this.X;
            if (iconWithText11 == null) {
                iconWithText11 = null;
            }
            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
            iconWithText11.a(studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_sort_order), true);
        }
        IconWithText iconWithText12 = this.X;
        if (iconWithText12 == null) {
            iconWithText12 = null;
        }
        new k4(this, "sort", iconWithText12);
        IconWithText iconWithText13 = this.Y;
        if (iconWithText13 == null) {
            iconWithText13 = null;
        }
        iconWithText13.m471setIconQDZElBA(73);
        if (!vh.m1.p(null)) {
            IconWithText iconWithText14 = this.Y;
            if (iconWithText14 == null) {
                iconWithText14 = null;
            }
            studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
            iconWithText14.a(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings), true);
        }
        IconWithText iconWithText15 = this.Y;
        if (iconWithText15 == null) {
            iconWithText15 = null;
        }
        new k4(this, "cfg", iconWithText15);
        TextView textView = this.Z;
        if (textView == null) {
            textView = null;
        }
        vh.m1.a(textView);
        TextView textView2 = this.Z;
        if (textView2 == null) {
            textView2 = null;
        }
        textView2.setOnClickListener(new com.google.android.material.textfield.a(this, i14));
        TextView textView3 = this.Z;
        if (textView3 == null) {
            textView3 = null;
        }
        IconWithText iconWithText16 = this.W;
        if (iconWithText16 == null) {
            iconWithText16 = null;
        }
        IconWithText iconWithText17 = this.X;
        if (iconWithText17 == null) {
            iconWithText17 = null;
        }
        IconWithText iconWithText18 = this.Y;
        if (iconWithText18 == null) {
            iconWithText18 = null;
        }
        for (View view2 : wc.m.y(textView3, iconWithText16, iconWithText17, iconWithText18)) {
            String strY3 = kg.g3.f26760u4.y(true);
            view2.setNextFocusDownId(kotlin.jvm.internal.l.a(strY3, "hor") ? R.id.vod_list_hor : kotlin.jvm.internal.l.a(strY3, "vert") ? R.id.vod_list_vert : -1);
            boolean z14 = kg.a.f26494a;
        }
        if (((Boolean) this.f30239p0.getValue()).booleanValue()) {
            RecyclerView recyclerView2 = this.f30232h0;
            mh.p<jh.j> pVar3 = new mh.p(recyclerView2 == null ? null : recyclerView2, new b(), null, new View.OnKeyListener() { // from class: oh.z3
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view3, int i15, KeyEvent keyEvent) {
                    jh.j jVar;
                    jh.j jVar2;
                    if (keyEvent.getAction() != 0) {
                        return false;
                    }
                    if (keyEvent.getRepeatCount() < 2) {
                        int repeatCount = keyEvent.getRepeatCount();
                        d4 d4Var = this.f30732a;
                        if (repeatCount == 1) {
                            if (!vh.k0.f35915a.contains(Integer.valueOf(i15))) {
                                return false;
                            }
                            mh.p<jh.j> pVar4 = d4Var.f30233i0;
                            if (pVar4 != null && (jVar2 = (jh.j) pVar4.h()) != null) {
                                FragmentActivity fragmentActivityK = d4Var.K();
                                jh.j jVar3 = d4Var.f30236l0;
                                u3.b(fragmentActivityK, jVar2, jVar3 == null ? null : jVar3, false, new gh.k(d4Var, 7), 8);
                                return true;
                            }
                        } else if (i15 == 82) {
                            mh.p<jh.j> pVar5 = d4Var.f30233i0;
                            if (pVar5 != null && (jVar = (jh.j) pVar5.h()) != null) {
                                FragmentActivity fragmentActivityK2 = d4Var.K();
                                jh.j jVar4 = d4Var.f30236l0;
                                u3.b(fragmentActivityK2, jVar, jVar4 == null ? null : jVar4, false, new x3(d4Var, 0), 8);
                                return true;
                            }
                        } else if (7 > i15 || i15 >= 17) {
                            return false;
                        }
                    } else if (vh.k0.f35916b.contains(Integer.valueOf(i15))) {
                        return false;
                    }
                    return true;
                }
            }, new gh.h(this, i13), null, null, 0, 0, 2020);
            this.f30233i0 = pVar3;
            pVar3.j(2, false);
            cc.r rVar = cc.r.f5602a;
        } else {
            View view3 = this.f30231g0;
            if (view3 == null) {
                view3 = null;
            }
            view3.setVisibility(8);
            cc.r rVar2 = cc.r.f5602a;
        }
        String strY4 = kg.g3.f26760u4.y(true);
        RecyclerView recyclerView3 = this.f30229e0;
        RecyclerView recyclerView4 = recyclerView3 == null ? null : recyclerView3;
        a aVar = new a();
        jg.p pVar4 = new jg.p(this, i11);
        ah.k4 k4Var = new ah.k4(this, 7);
        kg.h2 h2Var = new kg.h2(29);
        int i15 = (strY4 == null || ((iHashCode = strY4.hashCode()) == -1367604476 ? !strY4.equals("card_s") : !(iHashCode == 3046160 ? strY4.equals("card") : iHashCode == 3616049 && strY4.equals("vert")))) ? 1 : 0;
        if (strY4 == null) {
            i10 = 0;
        } else {
            int iHashCode2 = strY4.hashCode();
            if (iHashCode2 != -1367604476) {
                if (iHashCode2 != 3046160) {
                    if (iHashCode2 == 3616049 && strY4.equals("vert")) {
                        dimensionPixelSize = m().getDimensionPixelSize(R.dimen.vod_card_w_hor);
                        i10 = dimensionPixelSize;
                    } else {
                        i10 = 0;
                    }
                } else if (strY4.equals("card")) {
                    dimensionPixelSize = m().getDimensionPixelSize(R.dimen.vod_card_w);
                    i10 = dimensionPixelSize;
                } else {
                    i10 = 0;
                }
            } else if (strY4.equals("card_s")) {
                dimensionPixelSize = m().getDimensionPixelSize(R.dimen.vod_card_w_small);
                i10 = dimensionPixelSize;
            } else {
                i10 = 0;
            }
        }
        mh.p<jh.j> pVar5 = new mh.p(recyclerView4, aVar, null, pVar4, k4Var, null, h2Var, i15, i10, 228);
        this.f30230f0 = pVar5;
        this.f30229e0 = pVar5.f28489k;
        if (strY4 != null) {
            switch (strY4.hashCode()) {
                case -1367604476:
                    if (strY4.equals("card_s")) {
                        pVar2 = this.f30230f0;
                        if (pVar2 == null) {
                            pVar2 = null;
                        }
                        pVar2.j(4, false);
                    } else {
                        pVar = this.f30230f0;
                        if (pVar == null) {
                            pVar = null;
                        }
                        pVar.j(2, false);
                    }
                    break;
                case 103499:
                    if (strY4.equals("hor")) {
                        pVar2 = this.f30230f0;
                        if (pVar2 == null) {
                            pVar2 = null;
                        }
                        pVar2.j(4, false);
                    } else {
                        pVar = this.f30230f0;
                        if (pVar == null) {
                            pVar = null;
                        }
                        pVar.j(2, false);
                    }
                    break;
                case 3046160:
                    if (strY4.equals("card")) {
                        pVar2 = this.f30230f0;
                        if (pVar2 == null) {
                            pVar2 = null;
                        }
                        pVar2.j(4, false);
                    } else {
                        pVar = this.f30230f0;
                        if (pVar == null) {
                            pVar = null;
                        }
                        pVar.j(2, false);
                    }
                    break;
                case 3616049:
                    if (strY4.equals("vert")) {
                        pVar2 = this.f30230f0;
                        if (pVar2 == null) {
                            pVar2 = null;
                        }
                        pVar2.j(4, false);
                    } else {
                        pVar = this.f30230f0;
                        if (pVar == null) {
                            pVar = null;
                        }
                        pVar.j(2, false);
                    }
                    break;
                default:
                    pVar = this.f30230f0;
                    if (pVar == null) {
                        pVar = null;
                    }
                    pVar.j(2, false);
                    break;
            }
        } else {
            pVar = this.f30230f0;
            if (pVar == null) {
                pVar = null;
            }
            pVar.j(2, false);
        }
        jh.j jVar = this.f30240q0;
        if (jVar == null) {
            ah.e2.f761a.getClass();
            d5 d5Var = ah.e2.f768h;
            boolean z15 = kg.a.f26494a;
            d5Var.getClass();
            jVar = d5Var.f741b;
        }
        V(this, jVar, null, 6);
    }

    @Override // lh.b
    public final String P() {
        return "vod";
    }

    @Override // lh.b
    public final boolean Q() {
        return false;
    }

    @Override // lh.b
    public final int R() {
        return R.layout.vod_screen;
    }

    @Override // lh.b
    public final boolean S() {
        return T();
    }

    public final boolean T() {
        jh.j jVar = this.f30236l0;
        if (jVar == null) {
            jVar = null;
        }
        ah.e2.f761a.getClass();
        if (kotlin.jvm.internal.l.a(jVar, ah.e2.f768h.f741b)) {
            androidx.fragment.app.c cVar = this.f2824w;
            studio.scillarium.ottnavigator.c cVar2 = cVar instanceof studio.scillarium.ottnavigator.c ? (studio.scillarium.ottnavigator.c) cVar : null;
            if (cVar2 != null) {
                cVar2.Y();
                return true;
            }
        }
        jh.j jVar2 = this.f30236l0;
        jh.j jVar3 = (jVar2 == null ? null : jVar2).f25965a;
        if (jVar3 == null) {
            return false;
        }
        U(jVar3, jVar2 != null ? jVar2 : null, true);
        return true;
    }

    public final void U(jh.j jVar, jh.j jVar2, boolean z10) {
        ng.j jVar3 = jVar.f25966b;
        if (jVar3 == ng.j.f29089o) {
            if (z10) {
                jh.j jVar4 = jVar.f25965a;
                if (jVar4 == null) {
                    ah.e2.f761a.getClass();
                    jVar4 = ah.e2.f768h.f741b;
                }
                U(jVar4, jVar2, true);
                return;
            }
            String str = jVar.f25975l;
            if (str == null) {
                W(jVar, jVar2);
                return;
            } else {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_search), false, null, 14).q(K(), null, new a4(this, jVar, str, jVar2));
                return;
            }
        }
        if (jVar3 != ng.j.f29080e) {
            if (!kotlin.jvm.internal.l.a(jVar.f25978o, Boolean.TRUE)) {
                W(jVar, jVar2);
                return;
            } else {
                cc.n nVar = ah.x3.f1092a;
                ah.x3.e(1, K(), new jh.v(this, jVar, jVar2, 3));
                return;
            }
        }
        String str2 = jVar.f25975l;
        if (str2 != null) {
            ah.e2.f(ah.e2.f761a, new kg.t0(xc.n.X(str2, new String[]{"/"}, 0, 6), jVar, new sh.x(d()), this, 1));
        }
    }

    public final void W(jh.j jVar, jh.j jVar2) {
        FragmentActivity fragmentActivityD = d();
        if (fragmentActivityD == null) {
            return;
        }
        sh.x xVar = new sh.x(fragmentActivityD);
        this.f30236l0 = jVar;
        TextView textView = this.Z;
        if (textView == null) {
            textView = null;
        }
        textView.setText(jVar.f25967c.f22868a);
        TextView textView2 = this.f30225a0;
        if (textView2 == null) {
            textView2 = null;
        }
        jh.j jVar3 = this.f30236l0;
        if (jVar3 == null) {
            jVar3 = null;
        }
        LinkedList linkedListL = jVar3.l();
        ArrayList arrayList = new ArrayList();
        Iterator it = linkedListL.iterator();
        while (it.hasNext()) {
            String strE = ag.h0.E(((jh.j) it.next()).f25967c.f22868a);
            if (strE != null) {
                arrayList.add(strE);
            }
        }
        textView2.setText(dc.s.h0(arrayList, " » ", null, null, null, 62));
        mh.p<jh.j> pVar = this.f30230f0;
        mh.p<jh.j> pVar2 = pVar != null ? pVar : null;
        List<T> list = pVar2.f28487h;
        int size = list.size();
        list.clear();
        pVar2.f28488i.notifyItemRangeRemoved(0, size);
        ah.e2.f(ah.e2.f761a, new jh.h(jVar, this, xVar, jVar2, 3));
    }

    public final void X(boolean z10) {
        if (z10) {
            jh.j jVar = this.f30236l0;
            if (jVar == null) {
                jVar = null;
            }
            V(this, jVar, null, 6);
            return;
        }
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        l lVar = new l();
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(lVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(lVar, jLongValue);
        }
    }

    public final void Y(jh.j jVar) {
        String str;
        fg.c cVar;
        if (jVar == null || (str = jVar.f25973i) == null) {
            str = (jVar == null || (cVar = jVar.f25967c) == null) ? null : cVar.f22882p;
            if (str == null) {
                jh.j jVar2 = this.f30236l0;
                str = (jVar2 == null ? null : jVar2).f25973i;
                if (str == null) {
                    if (jVar2 == null) {
                        jVar2 = null;
                    }
                    str = jVar2.f25967c.f22882p;
                }
            }
        }
        if (kotlin.jvm.internal.l.a(str, this.f30242s0)) {
            return;
        }
        this.f30242s0 = str;
        if (str == null) {
            ImageView imageView = this.f30228d0;
            (imageView != null ? imageView : null).setVisibility(8);
            View view = this.f30234j0;
            if (view != null) {
                view.setVisibility(8);
            }
            View view2 = this.f30235k0;
            if (view2 != null) {
                view2.setVisibility(0);
                return;
            }
            return;
        }
        ImageView imageView2 = this.f30228d0;
        if (imageView2 == null) {
            imageView2 = null;
        }
        Uri uri = Uri.parse(str);
        y2.d dVarA = y2.a.a(imageView2.getContext());
        h3.g.a aVar = new h3.g.a(imageView2.getContext());
        aVar.f23766c = uri;
        aVar.d(imageView2);
        aVar.b(true);
        aVar.f23769f = m3.b.a(dc.k.C(new k3.b[]{new lh.d()}));
        dVarA.a(aVar.a());
        View view3 = this.f30234j0;
        if (view3 != null) {
            view3.setVisibility(0);
        }
        ImageView imageView3 = this.f30228d0;
        (imageView3 != null ? imageView3 : null).setVisibility(0);
        View view4 = this.f30235k0;
        if (view4 != null) {
            view4.setVisibility(8);
        }
    }
}
