package sh;

import ah.b5;
import ah.k5;
import ah.l5;
import ah.q5;
import android.app.Activity;
import android.app.PictureInPictureParams;
import android.os.Build;
import android.util.Rational;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.applovin.impl.v8;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.constant.ag;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Semaphore;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.ChannelIconView;

/* JADX INFO: loaded from: classes4.dex */
public final class q1 extends sh.d {
    public static c j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final cc.n f33158k = new cc.n(new gh.j(13));

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final nh.u f33159e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final cc.n f33160f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final cc.n f33161g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public mh.p<Object> f33162h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f33163i;

    public static final class a {

        /* JADX INFO: renamed from: sh.q1$a$a, reason: collision with other inner class name */
        public static final class C0345a implements pc.a<cc.r> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ Activity f33164a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ fg.c f33165b;

            public C0345a(Activity activity, fg.c cVar) {
                this.f33164a = activity;
                this.f33165b = cVar;
            }

            @Override // pc.a
            public final Object invoke() {
                cc.n nVar = ag.g0.f588c;
                ag.g0.d(new p1(this.f33164a, this.f33165b));
                return cc.r.f5602a;
            }
        }

        public static final class b implements pc.a<cc.r> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ Activity f33166a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ fg.c f33167b;

            public b(Activity activity, fg.c cVar) {
                this.f33166a = activity;
                this.f33167b = cVar;
            }

            @Override // pc.a
            public final Object invoke() {
                Activity activity = this.f33166a;
                if (activity instanceof PlayerActivity) {
                    nh.u uVar = ((PlayerActivity) activity).f33401o;
                    ng.h hVar = (uVar != null ? uVar : null).f29192d;
                    String str = hVar != null ? hVar.f29064a : null;
                    if (uVar == null) {
                        uVar = null;
                    }
                    ng.h hVar2 = uVar.f29192d;
                    String str2 = str + "/" + (hVar2 != null ? Long.valueOf(hVar2.u()) : null);
                    fg.c cVar = this.f33167b;
                    if (kotlin.jvm.internal.l.a(str2, cVar.f22876i + "/" + cVar.f22874g)) {
                        PlayerActivity playerActivity = (PlayerActivity) this.f33166a;
                        nh.u uVar2 = playerActivity.f33401o;
                        if (uVar2 == null) {
                            uVar2 = null;
                        }
                        long j = uVar2.f29194f;
                        og.i0 i0Var = playerActivity.f33405s;
                        if (i0Var == null) {
                            i0Var = null;
                        }
                        k5.d(null, this.f33167b, null, Integer.valueOf((int) ((i0Var.f() + j) / 1000)), 5);
                    }
                }
                ah.e2 e2Var = ah.e2.f761a;
                e2Var.getClass();
                q5 q5Var = ah.e2.f767g;
                fg.c cVar2 = this.f33167b;
                q5Var.getClass();
                ah.e2.f(e2Var, new l5(cVar2, q5Var));
                return cc.r.f5602a;
            }
        }

        public static final class c implements pc.a<cc.r> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ Activity f33168a;

            public c(Activity activity) {
                this.f33168a = activity;
            }

            @Override // pc.a
            public final Object invoke() {
                Activity activity = this.f33168a;
                if (activity instanceof PlayerActivity) {
                    nh.u uVar = ((PlayerActivity) activity).f33401o;
                    if (uVar == null) {
                        uVar = null;
                    }
                    new q1(uVar).y();
                }
                return cc.r.f5602a;
            }
        }

        public static cc.o a() {
            Object next;
            Iterator<T> it = a2.f32686a.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!kotlin.jvm.internal.l.a(((cc.o) next).f5598a, kg.g3.f26652b1.y(true)));
            cc.o oVar = (cc.o) next;
            return oVar == null ? (cc.o) dc.s.b0(a2.f32686a) : oVar;
        }

        public static void b(Activity activity, fg.c cVar) {
            if (cVar == null) {
                return;
            }
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_manage_epg), (pc.a) null, 6);
            hVar.f32805b = true;
            sh.h.h(hVar, cVar.f22868a, null, 2);
            og.a0 a0Var = og.a0.f29882a;
            if (og.a0.f() && (activity instanceof PlayerActivity)) {
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.future_show_sheet_search_title), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new C0345a(activity, cVar), 65534);
            }
            if (og.a0.f()) {
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_menu_add_to_cont_watching), null, null, false, true, null, null, null, null, null, null, false, null, null, false, new b(activity, cVar), 65518);
            }
            hVar.f32817o = new c(activity);
            hVar.g(activity);
        }

        public static LinkedHashMap c() {
            ah.e2.f761a.getClass();
            ah.e2.f764d.getClass();
            String strI = ah.p2.i(am.bi);
            Iterable iterableW = strI != null ? xc.n.W(strI, new char[]{','}, 6) : dc.u.f21755a;
            int iC = dc.a0.c(dc.m.O(iterableW));
            if (iC < 16) {
                iC = 16;
            }
            LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
            Iterator it = iterableW.iterator();
            while (it.hasNext()) {
                List listW = xc.n.W((String) it.next(), new char[]{':'}, 6);
                linkedHashMap.put((String) listW.get(0), Integer.valueOf(Integer.parseInt((String) listW.get(1))));
            }
            return linkedHashMap;
        }
    }

    public static final class b extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ChannelIconView f33169b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f33170c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f33171d;

        public b(View view) {
            super(view);
            this.f33169b = (ChannelIconView) view.findViewById(R.id.menu_item_icon);
            this.f33170c = (TextView) view.findViewById(R.id.menu_item_title);
            this.f33171d = (TextView) view.findViewById(R.id.menu_item_details);
        }
    }

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'l' uses external variables
    	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:160)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class c {

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public static final c f33172l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public static final c f33173m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public static final c f33174n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public static final c f33175o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public static final /* synthetic */ c[] f33176p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public static final /* synthetic */ jc.a f33177q;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f33178a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final pc.a<String> f33179b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f33180c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f33181d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final boolean f33182e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final pc.l<nh.u, Boolean> f33183f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final pc.l<nh.u, cc.o<Object, String, String>> f33184g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final pc.l<nh.u, cc.r> f33185h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final pc.p<nh.u, q1, cc.r> f33186i;
        public final pc.l<nh.u, Boolean> j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final fh.f0 f33187k;

        static {
            int i10 = 29;
            c cVar = new c("SELECT_ANOTHER", 0, "1", new ag.d(17), 0, null, new kg.b2(i10), new og.p(10), null, new kg.j2(i10), 1324);
            f33172l = cVar;
            int i11 = 3;
            final int i12 = 0;
            final int i13 = 2;
            c cVar2 = new c("PAUSE", 1, "2", new bg.b(10), Integer.MIN_VALUE, new kg.m2(i10), new g1(i11), new v1(i12), null, new pc.l() { // from class: sh.r1
                @Override // pc.l
                public final Object invoke(Object obj) {
                    nh.u uVar = (nh.u) obj;
                    switch (i13) {
                        case 0:
                            return Boolean.valueOf(uVar.e());
                        case 1:
                            return new cc.o(2317, null, null);
                        default:
                            return Boolean.valueOf(uVar.f29190b.f29052k);
                    }
                }
            }, 1304);
            f33173m = cVar2;
            c cVar3 = new c("TIMETABLE", 2, "3", new ag.e0(15), 0, null, new kg.e2(i10), new oh.v3(i13), null, new h1(i13), 1324);
            int i14 = 18;
            int i15 = 4;
            int i16 = 5;
            c cVar4 = new c("PARAMETERS", 3, "4", new ah.m0(i14), 0, null, new og.q(4), null, new fh.v(i16), null, 1708);
            f33174n = cVar4;
            final int i17 = 1;
            c cVar5 = new c("TIMESHIFT", 4, "5", new ah.l(16), 0, null, new x1(i12), new t1(i17), null, new oh.v3(i17), 1340);
            int i18 = 28;
            c cVar6 = new c("LAST_CHANNEL", 5, "6", new ah.q0(17), 0, null, new og.w(i11), null, null, new kg.j2(i18), 1444);
            f33175o = cVar6;
            int i19 = 14;
            int i20 = 11;
            c[] cVarArr = {cVar, cVar2, cVar3, cVar4, cVar5, cVar6, new c("TO_LIVE", 6, "7", new ah.r1(i19), 0, null, new g1(i17), new kg.c2(i10), null, new pc.l() { // from class: sh.r1
                @Override // pc.l
                public final Object invoke(Object obj) {
                    nh.u uVar = (nh.u) obj;
                    switch (i12) {
                        case 0:
                            return Boolean.valueOf(uVar.e());
                        case 1:
                            return new cc.o(2317, null, null);
                        default:
                            return Boolean.valueOf(uVar.f29190b.f29052k);
                    }
                }
            }, 1324), new c("PIP", 7, "8", new ag.e0(i19), 0, null, new h1(i17), new og.q(3), null, new og.y(i16), 1332), new c("TV_GUIDE", 8, "9", new cg.y(i20), 0, null, new og.z(i16), new lh.m(6), null, new c1(i17), 1324), new c("SETTINGS", 9, "10", new gh.j(i19), NetworkUtil.UNAVAILABLE, null, new og.u(i11), null, new fh.x(i13), null, 1720), new c("CHANGE_SOURCE", 10, "ch-src", new ah.q0(i14), 0, null, new og.w(i15), new kg.m2(i18), null, new g1(i13), 1332), new c("FIND", 11, "find", new ah.w(17), 0, null, new pc.l() { // from class: sh.r1
                @Override // pc.l
                public final Object invoke(Object obj) {
                    nh.u uVar = (nh.u) obj;
                    switch (i17) {
                        case 0:
                            return Boolean.valueOf(uVar.e());
                        case 1:
                            return new cc.o(2317, null, null);
                        default:
                            return Boolean.valueOf(uVar.f29190b.f29052k);
                    }
                }
            }, new kg.z1(i18), null, new s1(i12), 1340), new c("SIMILAR", 12, "similar", new ah.x1(12), 0, null, new og.p(i20), new og.y(6), null, new oh.r1(i13), 1332), new c("Movies", 13, "movies", new bg.c(13), 0, null, new c1(i13), new og.t(i13), null, new og.u(i15), 1340), new c("Series", 14, "series", new ah.l(15), 0, null, new t1(i12), new og.w(5), null, new u1(i12), 1340)};
            f33176p = cVarArr;
            f33177q = new jc.a(cVarArr);
        }

        public c() {
            throw null;
        }

        public c(String str, int i10, String str2, pc.a aVar, int i11, kg.m2 m2Var, pc.l lVar, pc.l lVar2, pc.p pVar, pc.l lVar3, int i12) {
            i11 = (i12 & 4) != 0 ? 0 : i11;
            boolean z10 = (i12 & 8) == 0;
            boolean z11 = (i12 & 16) == 0;
            pc.l<nh.u, Boolean> h1Var = (i12 & 32) != 0 ? new h1(3) : m2Var;
            lVar2 = (i12 & 128) != 0 ? null : lVar2;
            pVar = (i12 & 256) != 0 ? null : pVar;
            lVar3 = (i12 & 512) != 0 ? new og.p(12) : lVar3;
            fh.f0 f0Var = new fh.f0(1);
            super(str, i10);
            this.f33178a = str2;
            this.f33179b = aVar;
            this.f33180c = i11;
            this.f33181d = z10;
            this.f33182e = z11;
            this.f33183f = h1Var;
            this.f33184g = lVar;
            this.f33185h = lVar2;
            this.f33186i = pVar;
            this.j = lVar3;
            this.f33187k = f0Var;
        }

        public static c valueOf(String str) {
            return (c) Enum.valueOf(c.class, str);
        }

        public static c[] values() {
            return (c[]) f33176p.clone();
        }
    }

    public final class d implements mh.b<b, Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f33188a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f33189b;

        /* JADX WARN: Multi-variable type inference failed */
        public d() {
            c cVar = q1.j;
            this.f33188a = ((Number) ((cc.j) a.a().f5599b).f5589b).intValue();
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // mh.b
        public final void a(RecyclerView.d0 d0Var, Object obj) {
            final boolean z10;
            b bVar = (b) d0Var;
            final c cVar = obj instanceof c ? (c) obj : null;
            final ng.e eVar = obj instanceof ng.e ? (ng.e) obj : null;
            if (cVar != null) {
                z10 = cVar.f33181d;
            } else {
                z10 = eVar != null;
            }
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l() || !z10) {
                TextView textView = bVar.f33170c;
                textView.setPaintFlags(textView.getPaintFlags() & (-17));
            } else {
                TextView textView2 = bVar.f33170c;
                textView2.setPaintFlags(textView2.getPaintFlags() | 16);
            }
            final q1 q1Var = q1.this;
            if (cVar != null) {
                cc.o oVar = (cc.o) cVar.f33184g.invoke(q1Var.f33159e);
                A a10 = oVar.f5598a;
                CharSequence charSequence = (String) oVar.f5599b;
                String str = (String) oVar.f5600c;
                if (a10 instanceof Integer) {
                    bVar.f33169b.a(((Number) a10).intValue());
                } else if (a10 instanceof gg.a) {
                    bVar.f33169b.d(((gg.a) a10).f23529a);
                }
                TextView textView3 = bVar.f33170c;
                if (charSequence == null) {
                    charSequence = (CharSequence) cVar.f33179b.invoke();
                }
                textView3.setText(charSequence);
                bVar.f33171d.setText(str);
            } else if (eVar != null) {
                bVar.f33169b.c(eVar);
                bVar.f33170c.setText(eVar.displayName());
                bVar.f33171d.setText("");
            }
            bVar.itemView.setOnClickListener(new View.OnClickListener() { // from class: sh.y1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    String str2;
                    q1 q1Var2 = q1Var;
                    nh.u uVar = q1Var2.f33159e;
                    cc.n nVar = ag.g0.f588c;
                    if (this.f33363a.f33189b + ((long) 2000) < System.currentTimeMillis() + ag.g0.f586a) {
                        q1.c cVar2 = q1.j;
                        q1.c cVar3 = cVar;
                        q1.c cVar4 = cVar3 == null ? q1.c.f33175o : cVar3;
                        q1.j = cVar4;
                        LinkedHashMap linkedHashMap = new LinkedHashMap(q1.a.c());
                        String str3 = cVar4.f33178a;
                        Integer num = (Integer) linkedHashMap.get(str3);
                        linkedHashMap.put(str3, Integer.valueOf((num != null ? num.intValue() : 0) + 1));
                        ah.e2.f761a.getClass();
                        ah.p2 p2Var = ah.e2.f764d;
                        ArrayList arrayList = new ArrayList(linkedHashMap.size());
                        for (Map.Entry entry : linkedHashMap.entrySet()) {
                            arrayList.add(entry.getKey() + ":" + entry.getValue());
                        }
                        String strH0 = dc.s.h0(arrayList, ",", null, null, null, 62);
                        p2Var.getClass();
                        cg.k.l(am.bi, strH0);
                        boolean z11 = z10;
                        if (z11) {
                            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                            if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                                boolean z12 = vh.m1.f35931a;
                                vh.m1.B(uVar.f29189a, studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium), null);
                                return;
                            }
                        }
                        if (z11) {
                            ah.e2.f761a.getClass();
                            if (ah.e2.f770k) {
                                nh.f0 f0Var = uVar.f29189a.I;
                                if (f0Var == null) {
                                    f0Var = null;
                                }
                                if (f0Var.f29125c > 3000) {
                                    return;
                                }
                            }
                        }
                        boolean zBooleanValue = cVar3 != null ? ((Boolean) cVar3.f33183f.invoke(uVar)).booleanValue() : false;
                        if (!zBooleanValue) {
                            w4 w4Var = q1Var2.f32751b;
                            if (w4Var == null) {
                                w4Var = null;
                            }
                            w4Var.dismiss();
                        }
                        if (cVar3 != null) {
                            pc.l<nh.u, cc.r> lVar = cVar3.f33185h;
                            if (lVar != null) {
                                lVar.invoke(uVar);
                            }
                            pc.p<nh.u, q1, cc.r> pVar = cVar3.f33186i;
                            if (pVar != null) {
                                pVar.invoke(uVar, q1Var2);
                            }
                        } else {
                            ng.e eVar2 = eVar;
                            if (eVar2 != null) {
                                PlayerActivity playerActivity = uVar.f29189a;
                                ng.c cVar5 = (ng.c) ng.b.f29014c.getValue();
                                if (cVar5 != null) {
                                    str2 = cVar5.f29019c;
                                } else {
                                    ng.c cVar6 = eVar2.f29048f;
                                    str2 = cVar6 != null ? cVar6.f29019c : null;
                                }
                                PlayerActivity.B(playerActivity, 0, null, eVar2, new Bread(str2, eVar2.f29043a), 0, 0L, false, 112);
                            }
                        }
                        if (zBooleanValue) {
                            mh.p<Object> pVar2 = q1Var2.f33162h;
                            mh.p<Object> pVar3 = pVar2 != null ? pVar2 : null;
                            pVar3.f28488i.notifyDataSetChanged();
                            pVar3.f28489k.invalidate();
                        }
                    }
                }
            });
            bVar.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: sh.z1
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    q1 q1Var2 = q1Var;
                    nh.u uVar = q1Var2.f33159e;
                    cc.n nVar = ag.g0.f588c;
                    this.f33378a.f33189b = System.currentTimeMillis() + ag.g0.f586a;
                    q1.c cVar2 = cVar;
                    if (cVar2 != null) {
                        cVar2.f33187k.invoke(uVar, q1Var2);
                        return true;
                    }
                    ng.e eVar2 = eVar;
                    if (eVar2 == null) {
                        return true;
                    }
                    oh.c1.b(eVar2, uVar.f29189a, null, null, null, 28);
                    return true;
                }
            });
        }

        @Override // mh.b
        public final int b() {
            return this.f33188a;
        }

        @Override // mh.b
        public final RecyclerView.d0 c(View view) {
            if (kg.g3.f26665d4.l(true)) {
                view.findViewById(R.id.menu_item_holder).setBackgroundResource(R.drawable.item_bg_selector_glass);
            }
            return new b(view);
        }

        @Override // mh.b
        public final /* bridge */ /* synthetic */ void d(RecyclerView.d0 d0Var) {
        }
    }

    public static final /* synthetic */ class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f33191a;

        static {
            int[] iArr = new int[kg.e3.values().length];
            try {
                iArr[kg.e3.Q.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            f33191a = iArr;
        }
    }

    public static final class f<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return com.google.android.gms.common.api.internal.n.b((String) ((c) t10).f33179b.invoke(), (String) ((c) t11).f33179b.invoke());
        }
    }

    public static final class g implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f33193b;

        public g(Activity activity) {
            this.f33193b = activity;
        }

        @Override // java.lang.Runnable
        public final void run() {
            Activity activity = this.f33193b;
            q1 q1Var = q1.this;
            try {
                q1Var.m(activity);
                q1Var.p(activity);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class h implements pc.a<cc.r> {
        public h() {
        }

        @Override // pc.a
        public final Object invoke() {
            q1.this.E(null);
            return cc.r.f5602a;
        }
    }

    public static final class i implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ q1 f33195a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ boolean f33196b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ int f33197c;

        public i(int i10, q1 q1Var, boolean z10) {
            this.f33195a = q1Var;
            this.f33196b = z10;
            this.f33197c = i10;
        }

        @Override // pc.a
        public final Object invoke() {
            ah.m1 m1VarQ = this.f33195a.f33159e.f29190b.q();
            boolean z10 = this.f33196b;
            int i10 = this.f33197c;
            m1VarQ.getClass();
            if (z10) {
                m1VarQ.d(i10 == 100 ? null : Integer.valueOf(i10), "sx");
            } else {
                m1VarQ.d(i10 == 100 ? null : Integer.valueOf(i10), "sy");
            }
            cc.r rVar = cc.r.f5602a;
            ah.e2.f761a.getClass();
            ah.v1 v1Var = ah.e2.f769i;
            v1Var.getClass();
            cc.n nVar = ag.g0.f588c;
            v1Var.f1057f.a();
            og.i0 i0Var = this.f33195a.f33159e.f29189a.f33405s;
            (i0Var != null ? i0Var : null).a();
            this.f33195a.z(this.f33196b);
            return cc.r.f5602a;
        }
    }

    public q1(nh.u uVar) {
        super(1);
        this.f33159e = uVar;
        this.f33160f = new cc.n(new ah.d0(this, 14));
        this.f33161g = new cc.n(new ah.s(15));
    }

    public static String F(Integer num) {
        if (num == null) {
            int iT = (int) kg.g3.f26688i1.t(true);
            if (iT == -1) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.never), ")");
            }
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            return studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default) + " (" + iT + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.minutes) + ")";
        }
        if (num.intValue() == -1) {
            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
            return studio.scillarium.ottnavigator.b.a.a().getString(R.string.never);
        }
        int iIntValue = num.intValue() / 60;
        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours);
        int iIntValue2 = num.intValue() % 60;
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.minutes);
        StringBuilder sb2 = new StringBuilder();
        sb2.append(iIntValue);
        sb2.append(" ");
        sb2.append(string);
        sb2.append(", ");
        sb2.append(iIntValue2);
        return a0.a.c(sb2, " ", string2);
    }

    public static cc.r o(q1 q1Var) {
        try {
            og.i0 i0Var = q1Var.f33159e.f29189a.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            int i10 = i0Var.f30002g;
            og.i0 i0Var2 = q1Var.f33159e.f29189a.f33405s;
            if (i0Var2 == null) {
                i0Var2 = null;
            }
            int i11 = i0Var2.f30003h;
            PictureInPictureParams pictureInPictureParamsBuild = new PictureInPictureParams.Builder().setAspectRatio((i10 <= 0 || i11 <= 0) ? new Rational(16, 9) : new Rational(i10, i11)).build();
            if (Build.VERSION.SDK_INT >= 31) {
                q1Var.f33159e.f29189a.setPictureInPictureParams(pictureInPictureParamsBuild);
            }
            q1Var.f33159e.f29189a.enterPictureInPictureMode(pictureInPictureParamsBuild);
        } catch (Exception e10) {
            boolean z10 = vh.m1.f35931a;
            PlayerActivity playerActivity = q1Var.f33159e.f29189a;
            String message = e10.getMessage();
            if (message == null) {
                message = "Error encountered";
            }
            vh.m1.B(playerActivity, message, null);
        }
        return cc.r.f5602a;
    }

    public static List s() {
        String strC = kg.f3.f26638z.c();
        return strC != null ? xc.n.X(strC, new String[]{","}, 0, 6) : dc.u.f21755a;
    }

    public final void A() {
        og.b0.k("player", "scale");
        nh.u uVar = this.f33159e;
        Integer num = uVar.f29190b.q().f906o;
        int iIntValue = num != null ? num.intValue() : 100;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_resize_mode), new p0(this, 1), 4);
        Iterator it = Arrays.asList(50, 55, 60, 65, 70, 75, 80, 85, 90, 95, 100, 105, 110, 115, 120, 125, 130, 135, 140, 145, 150).iterator();
        while (it.hasNext()) {
            final int iIntValue2 = ((Number) it.next()).intValue();
            sh.h.d(hVar, v8.c(iIntValue2, "%"), null, null, false, false, null, null, null, null, null, Boolean.valueOf(iIntValue2 == iIntValue), iIntValue2 == iIntValue, null, null, false, new pc.a() { // from class: sh.j1
                @Override // pc.a
                public final Object invoke() {
                    q1 q1Var = this.f32927a;
                    int i10 = iIntValue2;
                    ah.m1 m1VarQ = q1Var.f33159e.f29190b.q();
                    m1VarQ.getClass();
                    m1VarQ.f906o = i10 == 100 ? null : Integer.valueOf(i10);
                    cc.r rVar = cc.r.f5602a;
                    ah.e2.f761a.getClass();
                    ah.v1 v1Var = ah.e2.f769i;
                    v1Var.getClass();
                    cc.n nVar = ag.g0.f588c;
                    v1Var.f1057f.a();
                    og.i0 i0Var = q1Var.f33159e.f29189a.f33405s;
                    (i0Var != null ? i0Var : null).a();
                    q1Var.A();
                    return cc.r.f5602a;
                }
            }, 62462);
        }
        hVar.g(uVar.f29189a);
    }

    public final void B(nh.u uVar) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        int i10 = 4;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.sleep_timer), new q0(this, 1), i10);
        for (Integer num : Arrays.asList(null, 10, 15, 20, 30, 45, 60, 90, 120, 150, 180, 210, Integer.valueOf(ct.f14579i), 270, 300, -1)) {
            sh.h.d(hVar, F(num), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(uVar.f29203p, num)), false, null, null, false, new ah.w0(i10, uVar, num), 64510);
            i10 = 4;
        }
        hVar.g(uVar.f29189a);
    }

    public final void C(final int i10, String str, final boolean z10) {
        og.b0.k("player", "track");
        ng.e eVar = this.f33159e.f29190b;
        boolean z11 = false;
        boolean z12 = i10 == 2;
        boolean z13 = i10 == 1;
        if (!z12 ? !(!z13 || eVar.a("bl-at") == null) : eVar.a("bl-vt") != null) {
            z11 = true;
        }
        og.i0 i0Var = this.f33159e.f29189a.f33405s;
        if (i0Var == null) {
            i0Var = null;
        }
        if (!(i0Var instanceof pg.m)) {
            v(i10, str, z10);
            return;
        }
        if (z11) {
            v(i10, str, z10);
            return;
        }
        pg.d dVar = ((pg.m) i0Var).f31042s;
        if (dVar != null) {
            pg.e.d dVar2 = new pg.e.d(dVar, i10);
            if (dVar2.b()) {
                dVar2.a(this.f33159e.f29189a, new pc.l() { // from class: sh.e1
                    @Override // pc.l
                    public final Object invoke(Object obj) {
                        qg.d dVar3 = (qg.d) obj;
                        q1 q1Var = this;
                        ah.m1 m1VarQ = q1Var.f33159e.f29190b.q();
                        int i11 = i10;
                        if (i11 == 1) {
                            m1VarQ.getClass();
                            m1VarQ.f896d = dVar3 != null ? Integer.valueOf(dVar3.f31816a) : null;
                            cc.r rVar = cc.r.f5602a;
                            ah.e2.f761a.getClass();
                            ah.v1 v1Var = ah.e2.f769i;
                            v1Var.getClass();
                            cc.n nVar = ag.g0.f588c;
                            v1Var.f1057f.a();
                        } else if (i11 == 2) {
                            m1VarQ.getClass();
                            m1VarQ.f(dVar3 != null ? Integer.valueOf(dVar3.f31816a) : null);
                            cc.r rVar2 = cc.r.f5602a;
                            ah.e2.f761a.getClass();
                            ah.v1 v1Var2 = ah.e2.f769i;
                            v1Var2.getClass();
                            cc.n nVar2 = ag.g0.f588c;
                            v1Var2.f1057f.a();
                        } else if (i11 == 3) {
                            m1VarQ.getClass();
                            m1VarQ.f898f = dVar3 != null ? Integer.valueOf(dVar3.f31816a) : null;
                            cc.r rVar3 = cc.r.f5602a;
                            ah.e2.f761a.getClass();
                            ah.v1 v1Var3 = ah.e2.f769i;
                            v1Var3.getClass();
                            cc.n nVar3 = ag.g0.f588c;
                            v1Var3.f1057f.a();
                        }
                        if (z10) {
                            q1Var.y();
                        }
                        return cc.r.f5602a;
                    }
                });
            } else if (z10) {
                y();
            }
        }
    }

    public final void D(pc.a<cc.r> aVar) {
        kg.g3 g3Var;
        String str;
        String str2;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks), aVar, 4);
        sh.h.h(hVar, this.f33159e.f29190b.displayName(), null, 2);
        nh.u uVar = this.f33159e;
        ng.e eVar = uVar.f29190b;
        og.i0 i0Var = uVar.f29189a.f33405s;
        if (i0Var == null) {
            i0Var = null;
        }
        List listO = ag.h0.o(i0Var.l(2), eVar, true);
        int i10 = 1;
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_video) + " (" + listO.size() + ")", ag.h0.E(dc.s.h0(listO, "\n", null, null, new kg.u1(29), 30)), null, false, false, null, 2328, null, null, null, null, false, null, null, false, new f1(this, 0), 65468);
        og.i0 i0Var2 = this.f33159e.f29189a.f33405s;
        if (i0Var2 == null) {
            i0Var2 = null;
        }
        List listO2 = ag.h0.o(i0Var2.l(1), eVar, false);
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_audio) + " (" + listO2.size() + ")", ag.h0.E(dc.s.h0(listO2, "\n", null, null, new g1(0), 30)), null, false, false, null, 1405, null, null, null, null, false, null, null, false, new y0(this, i10), 65468);
        kg.g3 g3Var2 = kg.g3.P3;
        if (((int) g3Var2.t(true)) >= 0) {
            og.i0 i0Var3 = this.f33159e.f29189a.f33405s;
            if (i0Var3 == null) {
                i0Var3 = null;
            }
            List<qg.d> listL = i0Var3.l(3);
            g3Var = g3Var2;
            str = ")";
            str2 = " (";
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_sub) + " (" + listL.size() + ")", ag.h0.E(dc.s.h0(listL, "\n", null, null, new kg.i2(29), 30)), null, false, false, null, 873, null, null, null, null, false, null, null, false, new a1(this, i10), 65468);
        } else {
            g3Var = g3Var2;
            str = ")";
            str2 = " (";
        }
        if (((int) kg.g3.f26778y0.t(true)) >= 0) {
            String str3 = str;
            String str4 = str2;
            sh.h.d(hVar, v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec), str4, studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec_details), str3), null, null, false, false, null, 1040, null, null, null, null, false, null, null, false, new ah.z0(9, this, aVar), 65470);
            hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_all_channels) + str4 + studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default) + str3);
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_sub), null, new h1(0), false, false, null, null, null, null, null, Boolean.valueOf(((int) g3Var.t(true)) > 0), false, null, null, false, new ah.x1(11), 64506);
            sh.h.d(hVar, v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.switch_audio_sw), str4, studio.scillarium.ottnavigator.b.a.a().getString(R.string.codecs_hardware), str3), null, new og.p(9), false, false, null, null, null, null, null, Boolean.valueOf(kg.g3.o0.l(true)), false, null, null, false, new ah.a3(15), 64506);
            hVar = hVar;
        }
        hVar.g(this.f33159e.f29189a);
    }

    public final void E(pc.a<cc.r> aVar) {
        int i10;
        String string;
        og.b0.k("player", "zoom");
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_title), aVar, 4);
        int i11 = 1;
        int i12 = 1;
        while (true) {
            i10 = 0;
            if (i12 >= 9) {
                break;
            }
            switch (i12) {
                case 1:
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_fit_details);
                    break;
                case 2:
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_fill_details);
                    break;
                case 3:
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_zoom_details);
                    break;
                case 4:
                    studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_zoom_in_details);
                    break;
                case 5:
                    string = "16:9";
                    break;
                case 6:
                    string = "21:9";
                    break;
                case 7:
                    string = "18:9";
                    break;
                case 8:
                    studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_zoom_shrink);
                    break;
                default:
                    studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_fit_details);
                    break;
            }
            String str = string;
            og.i0 i0Var = this.f33159e.f29189a.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            boolean z10 = i0Var.f30008n == i12;
            boolean z11 = vh.m1.f35931a;
            sh.h.d(hVar, str, null, null, z10, false, new gg.a(vh.m1.s(i12 - 1)), null, null, null, null, null, false, null, null, false, new rh.q(this, i12, aVar), 65494);
            i12++;
        }
        studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_resize_mode);
        Integer num = this.f33159e.f29190b.q().f906o;
        sh.h.d(hVar, string2, v8.c(num != null ? num.intValue() : 100, "%"), null, false, true, null, 1771, null, null, null, null, false, null, null, false, new w0(this, i11), 65452);
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.set_scale_x), null, null, false, true, null, 467, null, null, null, null, false, null, null, false, new i1(this, i10), 65454);
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.set_scale_x).replace('X', 'Y'), null, null, false, true, null, 467, null, null, null, null, false, null, null, false, new x0(this, i11), 65454);
        hVar.g(this.f33159e.f29189a);
    }

    @Override // sh.d
    public final boolean c() {
        cc.n nVar = ag.g0.f588c;
        return this.f33163i + ((long) ((int) kg.g3.f26759u3.t(true))) < System.currentTimeMillis() + ag.g0.f586a;
    }

    @Override // sh.d
    public final boolean f(kg.e3 e3Var) {
        return e3Var == kg.e3.M;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.player_menu_widget;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // sh.d
    public final void m(Activity activity) {
        super.m(activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        View viewFindViewById = w4Var.findViewById(R.id.click_catcher);
        int i10 = 2;
        if (viewFindViewById != null) {
            viewFindViewById.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.c(this, i10));
        }
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        RecyclerView recyclerView = (RecyclerView) w4Var2.findViewById(((Number) ((cc.j) a.a().f5599b).f5588a).intValue());
        recyclerView.setVisibility(0);
        mh.p<Object> pVar = new mh.p(recyclerView, new d(), null, new oh.o3(1, this, activity), null, null, new c1(0), 0, 0, 1780);
        this.f33162h = pVar;
        pVar.j(2, false);
        og.b0.k("player", "menu");
        r();
        mh.p<Object> pVar2 = this.f33162h;
        if (pVar2 == null) {
            pVar2 = null;
        }
        pVar2.e();
        boolean z10 = vh.m1.f35931a;
        mh.p<Object> pVar3 = this.f33162h;
        if (pVar3 == null) {
            pVar3 = null;
        }
        if (!vh.m1.p(pVar3.f28489k)) {
            mh.p<Object> pVar4 = this.f33162h;
            if (pVar4 == null) {
                pVar4 = null;
            }
            c cVar = j;
            if (cVar == null) {
                cVar = c.f33173m;
            }
            pVar4.f(cVar, null);
        }
        try {
            w4 w4Var3 = this.f32751b;
            if (w4Var3 == null) {
                w4Var3 = null;
            }
            w4Var3.show();
            l(Integer.valueOf((int) kg.g3.f26759u3.t(true)));
        } catch (WindowManager.BadTokenException e10) {
            ag.g0.b(e10, null);
        }
    }

    public final void p(Activity activity) {
        Object next;
        int i10;
        List listX;
        pc.a aVar;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_menu_type), (pc.a) null, 6);
        List listS = s();
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_menu_type);
        Iterator<T> it = a2.f32686a.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!kotlin.jvm.internal.l.a(((cc.o) next).f5598a, kg.g3.f26652b1.y(true)));
        cc.o oVar = (cc.o) next;
        sh.h.d(hVar, string, (oVar == null || (aVar = (pc.a) oVar.f5600c) == null) ? null : (String) aVar.invoke(), null, false, false, null, 1479, null, null, null, null, false, null, null, false, new og.h0(7, activity, this), 65468);
        if (!studio.scillarium.ottnavigator.a.f33453f && ((int) kg.g3.f26778y0.t(true)) >= 0 && ((int) kg.g3.f26674f3.t(true)) >= 0 && !listS.contains(c.f33175o.f33178a)) {
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            String strD = v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recent_channels), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.list_num_columns), ")");
            int iD = kg.f3.M.d();
            Object objValueOf = Integer.valueOf(iD);
            if (iD == 0) {
                objValueOf = null;
            }
            if (objValueOf == null) {
                objValueOf = studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default);
            }
            sh.h.d(hVar, strD, String.valueOf(objValueOf), null, false, false, new gg.a(66), null, null, null, null, null, false, null, null, false, new ah.z0(10, activity, this), 65500);
        }
        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
        hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_menu_item_visibility));
        String strB = kg.f3.f26638z.b();
        if (strB != null) {
            i10 = 6;
            listX = xc.n.X(strB, new String[]{","}, 0, 6);
        } else {
            i10 = 6;
            listX = dc.u.f21755a;
        }
        jc.a aVar2 = c.f33177q;
        ArrayList arrayList = new ArrayList();
        for (Object obj : aVar2) {
            if (!listX.contains(((c) obj).f33178a)) {
                arrayList.add(obj);
            }
        }
        for (c cVar : dc.s.r0(arrayList, new f())) {
            sh.h.d(hVar, (String) cVar.f33179b.invoke(), null, new oh.n2(2, this, cVar), false, true, null, null, null, null, null, Boolean.valueOf(!listS.contains(cVar.f33178a)), false, null, null, false, new ah.b1(i10, this, cVar), 64490);
            i10 = 6;
        }
        hVar.g(activity);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void q() {
        String str;
        nh.u uVar = this.f33159e;
        final PlayerActivity playerActivity = uVar.f29189a;
        ng.e eVar = uVar.f29190b;
        final ng.h hVar = uVar.f29192d;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        pc.a aVar = null;
        sh.h hVar2 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_another_media_source), aVar, 6);
        ah.r0.b bVar2 = ah.r0.f995a;
        List listC = ah.r0.c(eVar);
        if (listC == null) {
            return;
        }
        for (final ng.e eVar2 : dc.s.x0(vh.c0.f(listC, null))) {
            boolean z10 = !eVar2.f29052k && uVar.e();
            String str2 = eVar2.f29045c;
            og.a0.a aVarL = og.a0.l(eVar2);
            String strD = v8.d(str2, "  (", aVarL != null ? aVarL.f29889d : aVar, ")");
            ng.c cVar = eVar2.f29048f;
            String str3 = cVar != null ? cVar.f29018b : aVar;
            if (eVar2.f29052k) {
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_archive);
                cc.n nVar = ag.g0.f588c;
                str = " (" + string + " " + (((System.currentTimeMillis() + ag.g0.f586a) - eVar2.p()) / ((long) (3600000 * ((double) 1)))) + "h)";
            } else {
                str = "";
            }
            final boolean z11 = z10;
            sh.h.d(hVar2, strD, a9.a.d(str3, str), null, false, false, null, null, null, null, null, Boolean.valueOf(eVar2.equals(eVar)), false, new lh.r(7, eVar2, playerActivity), null, false, new pc.a() { // from class: sh.b1
                @Override // pc.a
                public final Object invoke() {
                    ng.c cVarG;
                    String str4;
                    q1 q1Var = this.f32710a;
                    ng.e eVar3 = eVar2;
                    boolean z12 = z11;
                    PlayerActivity playerActivity2 = playerActivity;
                    ng.h hVar3 = hVar;
                    ah.e2.f761a.getClass();
                    ah.e2.f765e.s(q1Var.f33159e.f29190b);
                    ah.r0.e(2, eVar3);
                    Bread bread = q1Var.f33159e.f29193e;
                    if (bread == null || (cVarG = bread.G()) == null) {
                        cVarG = eVar3.f29048f;
                    }
                    String str5 = null;
                    String str6 = null;
                    if (z12) {
                        ng.c cVar2 = cVarG;
                        if (cVar2 != null) {
                            str5 = cVar2.f29019c;
                        } else {
                            ng.c cVar3 = eVar3.f29048f;
                            if (cVar3 != null) {
                                str5 = cVar3.f29019c;
                            }
                        }
                        PlayerActivity.B(playerActivity2, 0, null, eVar3, new Bread(str5, eVar3.f29043a), 4, 0L, false, 96);
                    } else {
                        ng.c cVar4 = cVarG;
                        if (q1Var.f33159e.g()) {
                            if (cVar4 != null) {
                                str6 = cVar4.f29019c;
                            } else {
                                ng.c cVar5 = eVar3.f29048f;
                                if (cVar5 != null) {
                                    str6 = cVar5.f29019c;
                                }
                            }
                            PlayerActivity.B(playerActivity2, 0, null, eVar3, new Bread(str6, eVar3.f29043a), 4, 0L, false, 96);
                        } else {
                            if (cVar4 != null) {
                                str4 = cVar4.f29019c;
                            } else {
                                ng.c cVar6 = eVar3.f29048f;
                                str4 = cVar6 != null ? cVar6.f29019c : null;
                            }
                            Bread bread2 = new Bread(str4, eVar3.f29043a);
                            long j10 = q1Var.f33159e.f29194f;
                            og.i0 i0Var = playerActivity2.f33405s;
                            playerActivity2.C(eVar3, hVar3, bread2, (i0Var != null ? i0Var : null).f() + j10, true);
                        }
                    }
                    return cc.r.f5602a;
                }
            }, 60412);
            aVar = null;
        }
        hVar2.g(playerActivity);
    }

    /* JADX WARN: Code duplicated, block: B:102:0x01f2  */
    /* JADX WARN: Code duplicated, block: B:114:0x0218  */
    /* JADX WARN: Code duplicated, block: B:11:0x0025  */
    /* JADX WARN: Code duplicated, block: B:40:0x00c9  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Multi-variable type inference failed */
    public final void r() {
        boolean z10;
        nh.u uVar;
        ng.e eVar;
        boolean zL;
        if (((int) kg.g3.f26778y0.t(true)) < 0) {
            z10 = true;
        } else {
            Boolean bool = ah.p0.f956a;
            if (bool != null) {
                zL = bool.booleanValue();
            } else {
                zL = kg.g3.f26666e0.l(true);
                ah.p0.f956a = Boolean.valueOf(zL);
            }
            if (zL) {
                z10 = true;
            } else {
                z10 = false;
            }
        }
        List listS = s();
        jc.a aVar = c.f33177q;
        ArrayList arrayList = new ArrayList();
        Iterator<E> it = aVar.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            uVar = this.f33159e;
            if (!zHasNext) {
                break;
            }
            Object next = it.next();
            c cVar = (c) next;
            if (cVar.f33181d) {
                boolean z11 = kg.a.f26494a;
            }
            if (((Boolean) cVar.j.invoke(uVar)).booleanValue() && (!z10 || cVar.f33182e)) {
                if (!listS.contains(cVar.f33178a)) {
                    arrayList.add(next);
                }
            }
        }
        final fh.e0 e0Var = new fh.e0(2);
        List listX0 = dc.s.x0(dc.s.r0(arrayList, new Comparator() { // from class: sh.m1
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return ((Number) e0Var.invoke(obj, obj2)).intValue();
            }
        }));
        int i10 = 3;
        if (listX0.isEmpty()) {
            listX0 = Arrays.asList(c.f33173m, c.f33172l, c.f33174n);
        }
        ArrayList arrayList2 = new ArrayList();
        arrayList2.addAll(listX0);
        int iIndexOf = arrayList2.indexOf(c.f33175o);
        int size = -1;
        if (iIndexOf != -1) {
            arrayList2.remove(iIndexOf);
            int iD = kg.f3.M.d();
            if (iD == 0) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                    i10 = 1;
                }
            } else if (iD != 1) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l()) {
                    i10 = iD;
                } else {
                    i10 = 1;
                }
            } else {
                i10 = 1;
            }
            ah.e2.f761a.getClass();
            List listL = ah.i0.l(ah.e2.f765e, (ng.c) ng.b.f29014c.getValue(), false, 62);
            ArrayList arrayList3 = new ArrayList();
            for (Object obj : listL) {
                if (!kotlin.jvm.internal.l.a((ng.e) obj, uVar.f29190b)) {
                    arrayList3.add(obj);
                }
            }
            List listS0 = dc.s.s0(arrayList3, i10);
            cc.j<ng.e, Bread> jVar = uVar.f29197i;
            if (jVar != null) {
                ng.e eVar2 = (ng.e) jVar.f5588a;
                if (uVar.f29190b.r() && eVar2.r() && ((eVar = (ng.e) dc.s.c0(listS0)) == null || !eVar.r())) {
                    listS0 = dc.s.l0(dc.s.s0(listS0, i10 - 1), Collections.singletonList(eVar2));
                }
            }
            arrayList2.addAll(iIndexOf, listS0);
        }
        mh.p<Object> pVar = this.f33162h;
        if (pVar == null) {
            pVar = null;
        }
        pVar.i(arrayList2);
        String str = (String) a.a().f5598a;
        switch (str.hashCode()) {
            case -1307902323:
                if (!str.equals("edgeb2")) {
                }
                mh.p<Object> pVar2 = this.f33162h;
                ((FrameLayout.LayoutParams) (pVar2 != null ? pVar2 : null).f28489k.getLayoutParams()).gravity = 8388691;
                break;
            case -1307902322:
                if (!str.equals("edgeb3")) {
                }
                mh.p<Object> pVar3 = this.f33162h;
                ((FrameLayout.LayoutParams) (pVar3 != null ? pVar3 : null).f28489k.getLayoutParams()).gravity = 8388691;
                break;
            case -1307901765:
                if (!str.equals("edget2")) {
                }
                mh.p<Object> pVar4 = this.f33162h;
                ((FrameLayout.LayoutParams) (pVar4 != null ? pVar4 : null).f28489k.getLayoutParams()).gravity = 8388659;
                break;
            case 3181382:
                if (str.equals("grid")) {
                    boolean z12 = vh.m1.f35931a;
                    int iIntValue = ((Number) vh.m1.v(uVar.f29189a).f5588a).intValue() - ((Number) this.f33161g.getValue()).intValue();
                    int iIntValue2 = ((Number) this.f33160f.getValue()).intValue();
                    mh.p<Object> pVar5 = this.f33162h;
                    int i11 = iIntValue2 + (pVar5 == null ? null : pVar5).f28483d;
                    if (pVar5 == null) {
                        pVar5 = null;
                    }
                    ViewGroup.LayoutParams layoutParams = pVar5.f28489k.getLayoutParams();
                    mh.p<Object> pVar6 = this.f33162h;
                    if (pVar6 == null) {
                        pVar6 = null;
                    }
                    if (pVar6.f28487h.size() < iIntValue / i11) {
                        mh.p<Object> pVar7 = this.f33162h;
                        size = (pVar7 != null ? pVar7 : null).f28487h.size() * i11;
                    }
                    layoutParams.width = size;
                    break;
                }
                break;
            case 96356933:
                if (!str.equals("edgeb")) {
                }
                mh.p<Object> pVar8 = this.f33162h;
                ((FrameLayout.LayoutParams) (pVar8 != null ? pVar8 : null).f28489k.getLayoutParams()).gravity = 8388691;
                break;
            case 96356951:
                if (!str.equals("edget")) {
                }
                mh.p<Object> pVar9 = this.f33162h;
                ((FrameLayout.LayoutParams) (pVar9 != null ? pVar9 : null).f28489k.getLayoutParams()).gravity = 8388659;
                break;
        }
    }

    public final void t() {
        int i10;
        og.i0 i0Var = this.f33159e.f29189a.f33405s;
        if (i0Var == null) {
            i0Var = null;
        }
        long jD = i0Var.d();
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.vp_audio_shift) + " : " + jD, new a1(this, 2), 4);
        Iterator it = Arrays.asList(-100L, -50L, Long.valueOf(-jD), 50L, 100L, -1000L, -800L, -600L, -400L, -200L, 200L, 400L, 600L, 800L, 1000L).iterator();
        while (it.hasNext()) {
            long jLongValue = ((Number) it.next()).longValue();
            final long j10 = jD + jLongValue;
            String strValueOf = String.valueOf(j10);
            if (jLongValue > 0) {
                i10 = 1045;
            } else {
                i10 = jLongValue < 0 ? 884 : 928;
            }
            sh.h.d(hVar, strValueOf, null, null, false, false, null, Integer.valueOf(i10), null, null, null, null, false, null, null, false, new pc.a() { // from class: sh.l1
                @Override // pc.a
                public final Object invoke() {
                    q1 q1Var = this.f32999a;
                    long j11 = j10;
                    og.i0 i0Var2 = q1Var.f33159e.f29189a.f33405s;
                    if (i0Var2 == null) {
                        i0Var2 = null;
                    }
                    if (!i0Var2.n() && j11 != 0) {
                        ah.m1 m1VarQ = q1Var.f33159e.f29190b.q();
                        m1VarQ.getClass();
                        m1VarQ.f895c = Integer.valueOf((int) j11);
                        cc.r rVar = cc.r.f5602a;
                        ah.e2.f761a.getClass();
                        ah.v1 v1Var = ah.e2.f769i;
                        v1Var.getClass();
                        cc.n nVar = ag.g0.f588c;
                        v1Var.f1057f.a();
                        og.i0.a.c(1, q1Var.f33159e, new gh.h(q1Var, 9));
                        return cc.r.f5602a;
                    }
                    i0Var2.F(j11);
                    ah.m1 m1VarQ2 = q1Var.f33159e.f29190b.q();
                    m1VarQ2.getClass();
                    m1VarQ2.f895c = j11 != 0 ? Integer.valueOf((int) j11) : null;
                    cc.r rVar2 = cc.r.f5602a;
                    ah.e2.f761a.getClass();
                    ah.v1 v1Var2 = ah.e2.f769i;
                    v1Var2.getClass();
                    cc.n nVar2 = ag.g0.f588c;
                    v1Var2.f1057f.a();
                    q1Var.t();
                    return cc.r.f5602a;
                }
            }, 65470);
        }
        hVar.g(this.f33159e.f29189a);
    }

    public final void u(pc.a<cc.r> aVar) {
        og.b0.k("player", "codecs");
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec), aVar, 4);
        og.i0 i0Var = this.f33159e.f29189a.f33405s;
        if (i0Var == null) {
            i0Var = null;
        }
        boolean z10 = i0Var instanceof pg.m;
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec_hard), null, null, z10, false, null, 1382, null, null, null, null, false, null, null, false, new x0(this, 0), 65462);
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hardware_codec_exo1), null, null, i0Var instanceof rg.g, false, null, 1382, null, null, null, null, false, null, null, false, new y0(this, 0), 65462);
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_codec_system), null, null, i0Var instanceof pg.w, false, null, 1382, null, null, null, null, false, null, null, false, new z0(this, 0), 65462);
        if (hg.b.b()) {
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec_vlc), null, null, i0Var instanceof zg.c, false, null, 1382, null, null, null, null, false, null, null, false, new a1(this, 0), 65462);
        }
        if (z10) {
            hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_audio));
            pg.m mVar = (pg.m) i0Var;
            sh.h.d(hVar, mVar.f31044v ? studio.scillarium.ottnavigator.b.a.a().getString(R.string.switch_audio_hw) : studio.scillarium.ottnavigator.b.a.a().getString(R.string.switch_audio_sw), null, null, false, false, null, 1405, null, null, null, null, false, null, null, false, new ah.z0(8, this, mVar), 65470);
            cc.n nVar = vh.p.f35950a;
            if (!vh.p.i() && !vh.m1.p(null)) {
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tunneling), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(mVar.f31045w, Boolean.TRUE)), false, null, null, false, new ah.w4(4, this, mVar), 64510);
            }
        }
        hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended));
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_codec_external), null, null, false, false, null, 1555, null, null, null, null, false, null, null, false, new ah.r2(this, 16), 65470);
        hVar.g(this.f33159e.f29189a);
    }

    public final void v(final int i10, String str, final boolean z10) {
        sh.h hVar = new sh.h(str, z10 ? new f1(this, 1) : null, 4);
        boolean z11 = i10 == 2;
        boolean z12 = i10 == 1;
        og.i0 i0Var = this.f33159e.f29189a.f33405s;
        List<qg.d> listL = (i0Var != null ? i0Var : null).l(i10);
        if (z11 || z12) {
            listL = ag.h0.o(listL, this.f33159e.f29190b, z11);
        }
        for (final qg.d dVar : listL) {
            sh.h.d(hVar, dVar.f31817b, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new pc.a() { // from class: sh.k1
                @Override // pc.a
                public final Object invoke() {
                    q1 q1Var = this.f32938a;
                    int i11 = i10;
                    qg.d dVar2 = dVar;
                    boolean z13 = z10;
                    og.i0 i0Var2 = q1Var.f33159e.f29189a.f33405s;
                    if (i0Var2 == null) {
                        i0Var2 = null;
                    }
                    i0Var2.E(i11, dVar2.f31816a);
                    ah.m1 m1VarQ = q1Var.f33159e.f29190b.q();
                    if (i11 == 1) {
                        m1VarQ.getClass();
                        m1VarQ.f896d = Integer.valueOf(dVar2.f31816a);
                        cc.r rVar = cc.r.f5602a;
                        ah.e2.f761a.getClass();
                        ah.v1 v1Var = ah.e2.f769i;
                        v1Var.getClass();
                        cc.n nVar = ag.g0.f588c;
                        v1Var.f1057f.a();
                    } else if (i11 == 2) {
                        m1VarQ.getClass();
                        m1VarQ.f(Integer.valueOf(dVar2.f31816a));
                        cc.r rVar2 = cc.r.f5602a;
                        ah.e2.f761a.getClass();
                        ah.v1 v1Var2 = ah.e2.f769i;
                        v1Var2.getClass();
                        cc.n nVar2 = ag.g0.f588c;
                        v1Var2.f1057f.a();
                    } else if (i11 == 3) {
                        m1VarQ.getClass();
                        m1VarQ.f898f = Integer.valueOf(dVar2.f31816a);
                        cc.r rVar3 = cc.r.f5602a;
                        ah.e2.f761a.getClass();
                        ah.v1 v1Var3 = ah.e2.f769i;
                        v1Var3.getClass();
                        cc.n nVar3 = ag.g0.f588c;
                        v1Var3.f1057f.a();
                    }
                    if (z13) {
                        q1Var.y();
                    }
                    return cc.r.f5602a;
                }
            }, 65534);
        }
        hVar.g(this.f33159e.f29189a);
    }

    public final void w(boolean z10) {
        int i10;
        PlayerActivity playerActivity;
        q1 q1Var;
        int i11;
        lh.v vVar;
        String string;
        String string2;
        String strDisplayName;
        if (z10) {
            og.b0.k("player", "pip");
        }
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_pip_title), (pc.a) null, 6);
        nh.u uVar = this.f33159e;
        PlayerActivity playerActivity2 = uVar.f29189a;
        PlayerActivity playerActivity3 = uVar.f29189a;
        lh.v vVar2 = (lh.v) playerActivity2.A.getValue();
        boolean zE = uVar.e();
        int i12 = 1;
        if (kg.v0.a.f26939b && kg.g3.G1.l(true) && !zE) {
            i10 = 1;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_open_in), null, null, false, true, null, 1266, null, null, null, null, false, null, null, false, new i1(this, i12), 65454);
        } else {
            i10 = 1;
        }
        if (vVar2.c()) {
            String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_pip_on_details);
            ng.e eVarB = vVar2.b();
            sh.h.d(hVar, string3, eVarB != null ? eVarB.displayName() : null, null, false, true, null, 1371, null, null, null, null, false, null, null, false, new r0(this, i10), 65452);
            hVar = hVar;
            if (uVar.g()) {
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_pip_swap_details);
                String strDisplayName2 = uVar.f29190b.displayName();
                ng.e eVarB2 = vVar2.b();
                if (eVarB2 == null || (strDisplayName = eVarB2.displayName()) == null) {
                    strDisplayName = "";
                }
                vVar = vVar2;
                sh.h.d(hVar, string4, a9.b.c(strDisplayName2, " ↭ ", strDisplayName), null, false, true, new gg.a(15), null, null, null, null, null, false, null, null, false, new ah.v2(vVar, 11), 65484);
            } else {
                vVar = vVar2;
            }
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_swap_pip_sound), null, null, false, true, null, 1405, null, null, null, null, false, null, null, false, new ch.f(vVar, 14), 65454);
            hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings));
            String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_pip_place);
            kg.g3.f26686i.getClass();
            Integer num = (Integer) ((Map) kg.g3.f26715n.getValue()).get(kg.g3.T1.y(true));
            if (num != null) {
                int iIntValue = num.intValue();
                string = iIntValue == 0 ? "" : studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
            } else {
                string = null;
            }
            sh.h.d(hVar, string5, string, null, false, true, null, 437, null, null, null, null, false, null, null, false, new ig.a(7, vVar, this), 65452);
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_pip_size), (CharSequence) ((Map) kg.g3.f26721o.getValue()).get(kg.g3.U1.y(true)), null, false, true, null, 1621, null, null, null, null, false, null, null, false, new jg.p0(6, vVar, this), 65452);
            String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_pip_codec);
            Integer num2 = (Integer) ((Map) kg.g3.f26732q.getValue()).get(kg.g3.S1.y(true));
            if (num2 != null) {
                int iIntValue2 = num2.intValue();
                string2 = iIntValue2 != 0 ? studio.scillarium.ottnavigator.b.a.a().getString(iIntValue2) : "";
            } else {
                string2 = null;
            }
            sh.h.d(hVar, string6, string2, null, false, false, new gg.a(72), null, null, null, null, null, false, null, null, false, new jg.q0(5, vVar, this), 65500);
            playerActivity = playerActivity3;
        } else {
            int i13 = 1;
            if (kg.g3.E1.l(true)) {
                if (zE) {
                    q1Var = this;
                    i11 = R.string.player_menu_pip_title;
                } else {
                    String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_pip_title);
                    v0 v0Var = new v0(this, i13);
                    q1Var = this;
                    i11 = R.string.player_menu_pip_title;
                    sh.h.d(hVar, string7, null, null, false, true, null, 1371, null, null, null, null, false, null, null, false, v0Var, 65454);
                    hVar = hVar;
                }
                if (Build.VERSION.SDK_INT >= 26 && playerActivity3.getPackageManager().hasSystemFeature("android.software.picture_in_picture")) {
                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_sys_pip), studio.scillarium.ottnavigator.b.a.a().getString(i11), null, false, true, null, 1364, null, null, null, null, false, null, null, false, new f1(q1Var, 2), 65452);
                }
            }
            playerActivity = playerActivity3;
        }
        hVar.g(playerActivity);
    }

    public final void x() {
        og.i0 i0Var = this.f33159e.f29189a.f33405s;
        if (i0Var == null) {
            i0Var = null;
        }
        i0Var.getClass();
        if (i0Var instanceof rg.g) {
            return;
        }
        og.b0.k("player", "speed");
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_playback_parameters_speed), new t0(this, 1), 4);
        for (int i10 = 0; i10 < 10; i10++) {
            final double d10 = kg.a3.f26516a[i10];
            sh.h.d(hVar, kg.a3.f26517b[i10], null, null, false, false, null, null, null, null, null, Boolean.valueOf(this.f33159e.f29201n == d10), false, null, null, false, new pc.a() { // from class: sh.d1
                @Override // pc.a
                public final Object invoke() {
                    q1 q1Var = this.f32757a;
                    double d11 = d10;
                    nh.u uVar = q1Var.f33159e;
                    uVar.f29201n = d11;
                    og.i0 i0Var2 = uVar.f29189a.f33405s;
                    if (i0Var2 == null) {
                        i0Var2 = null;
                    }
                    i0Var2.G(d11);
                    return cc.r.f5602a;
                }
            }, 64510);
        }
        hVar.g(this.f33159e.f29189a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void y() {
        String str;
        og.i0 i0Var;
        int i10;
        String string;
        og.b0.k("player", "properties");
        int i11 = 0;
        fg.c cVarM = this.f33159e.m(false);
        boolean z10 = ((int) kg.g3.f26778y0.t(true)) < 0;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_playback_parameters_title), (pc.a) null, 6);
        String str2 = this.f33159e.f29190b.f29045c;
        if (cVarM == null || (str = cVarM.f22868a) == null) {
            str = "";
        }
        String strC = a9.b.c(str2, "\n", str);
        int i12 = 2;
        sh.h.h(hVar, strC, null, 2);
        if (z10) {
            i0Var = null;
            i10 = 2;
        } else {
            String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_title);
            ah.e2.f761a.getClass();
            ah.p2 p2Var = ah.e2.f764d;
            ng.e eVar = this.f33159e.f29190b;
            p2Var.getClass();
            kg.g3.a aVar = kg.g3.f26686i;
            String strY = eVar.q().f905n;
            if (strY == null) {
                strY = kg.g3.f26679g3.y(true);
            }
            aVar.getClass();
            switch (kg.g3.a.l(strY)) {
                case 1:
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_fit_details);
                    break;
                case 2:
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_fill_details);
                    break;
                case 3:
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_zoom_details);
                    break;
                case 4:
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_zoom_in_details);
                    break;
                case 5:
                    string = "16:9";
                    break;
                case 6:
                    string = "21:9";
                    break;
                case 7:
                    string = "18:9";
                    break;
                case 8:
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_zoom_shrink);
                    break;
                default:
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_fit_details);
                    break;
            }
            r0 r0Var = new r0(this, i12);
            i0Var = null;
            String str3 = string;
            i10 = 2;
            sh.h.d(hVar, string2, str3, null, false, false, null, 1621, null, null, null, null, false, null, null, false, r0Var, 65468);
        }
        if (!z10 && this.f33159e.e()) {
            og.i0 i0Var2 = this.f33159e.f29189a.f33405s;
            if (i0Var2 == null) {
                i0Var2 = i0Var;
            }
            i0Var2.getClass();
            if (!(i0Var2 instanceof rg.g)) {
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_playback_parameters_speed);
                og.i0 i0Var3 = this.f33159e.f29189a.f33405s;
                if (i0Var3 == null) {
                    i0Var3 = i0Var;
                }
                sh.h.d(hVar, string3, String.valueOf(i0Var3.k()), null, false, true, null, 1220, null, null, null, null, false, null, null, false, new q0(this, 0), 65452);
            }
        }
        if (!z10) {
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec), studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec_details), null, false, false, null, 1040, null, null, null, null, false, null, null, false, new r0(this, i11), 65468);
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec_ext), null, null, false, false, null, 1555, null, null, null, null, false, null, null, false, new s0(this, i11), 65470);
        }
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks), null, null, false, false, null, 1876, null, null, null, null, false, null, null, false, new t0(this, 0), 65470);
        if (xg.d.b()) {
            fg.c cVar = this.f33159e.f29199l.f29133a;
            if (ag.h0.E(cVar != null ? cVar.f22868a : i0Var) != null) {
                sh.h.d(hVar, "OpenSubtitles", null, null, false, true, null, 473, null, null, null, null, false, null, null, false, new dh.g(this, 13), 65454);
            }
        }
        if (!z10 && !studio.scillarium.ottnavigator.a.f33453f && kg.v0.a.f26949m) {
            Semaphore semaphore = vh.h0.f35876a;
            vh.h0.e(hVar, this.f33159e.f29189a, new dh.h(this, 14), new u0(this, i11));
        }
        if (!z10) {
            og.i0 i0Var4 = this.f33159e.f29189a.f33405s;
            if (i0Var4 == null) {
                i0Var4 = i0Var;
            }
            if (i0Var4.p()) {
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.vp_audio_shift), studio.scillarium.ottnavigator.b.a.a().getString(R.string.vp_audio_shift_desc), null, false, false, null, 2286, null, null, null, null, false, null, null, false, new v0(this, i11), 65468);
            }
        }
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.sleep_timer), F(this.f33159e.f29203p), null, false, true, null, Integer.valueOf(ag.f13156ag), null, null, null, null, false, null, null, false, new w0(this, i11), 65452);
        if (!z10) {
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hud_short_bright), null, null, false, true, null, 222, null, null, null, null, false, null, null, false, new s0(this, i10), 65454);
        }
        if (!z10) {
            hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended));
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_manage_ch), this.f33159e.f29190b.f29045c, null, false, false, null, 2103, null, null, null, null, false, null, null, false, new p0(this, i11), 65468);
            if (cVarM != null) {
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_manage_epg), cVarM.f22868a, null, false, false, null, 1095, null, null, null, null, false, null, null, false, new b5(9, this, cVarM), 65468);
            }
        }
        hVar.g(this.f33159e.f29189a);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x003d  */
    /* JADX WARN: Type inference failed for: r5v11, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r5v3, types: [java.lang.Object, java.util.Map] */
    public final void z(boolean z10) {
        int iIntValue;
        og.b0.k("player", "scale" + (z10 ? 'x' : 'y'));
        nh.u uVar = this.f33159e;
        if (z10) {
            Integer num = (Integer) uVar.f29190b.q().u.get("sx");
            if (num != null) {
                iIntValue = num.intValue();
            } else {
                iIntValue = 100;
            }
        } else {
            Integer num2 = (Integer) uVar.f29190b.q().u.get("sy");
            if (num2 != null) {
                iIntValue = num2.intValue();
            } else {
                iIntValue = 100;
            }
        }
        PlayerActivity playerActivity = uVar.f29189a;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.set_scale_x).replace('X', z10 ? 'X' : 'Y'), (pc.a) null, 6);
        hVar.f32805b = true;
        hVar.f32815m = new h();
        Iterator it = Arrays.asList(50, 55, 60, 65, 70, 75, 80, 85, 90, 95, 100, 105, 110, 115, 120, 125, 130, 135, 140, 145, 150).iterator();
        while (it.hasNext()) {
            int iIntValue2 = ((Number) it.next()).intValue();
            sh.h.d(hVar, v8.c(iIntValue2, "%"), null, null, false, false, null, null, null, null, null, Boolean.valueOf(iIntValue2 == iIntValue), iIntValue2 == iIntValue, null, null, false, new i(iIntValue2, this, z10), 62462);
        }
        hVar.g(playerActivity);
    }
}
