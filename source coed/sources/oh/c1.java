package oh;

import ah.b5;
import ah.w4;
import android.app.Activity;
import android.net.Uri;
import android.os.Handler;
import com.huawei.openalliance.ad.ppskit.am;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class c1 {

    public static final class a implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ng.e f30161a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f30162b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ pc.a<cc.r> f30163c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ pc.l<ng.e, cc.r> f30164d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ pc.l<sh.h, cc.r> f30165e;

        /* JADX WARN: Multi-variable type inference failed */
        public a(ng.e eVar, Activity activity, pc.a<cc.r> aVar, pc.l<? super ng.e, cc.r> lVar, pc.l<? super sh.h, cc.r> lVar2) {
            this.f30161a = eVar;
            this.f30162b = activity;
            this.f30163c = aVar;
            this.f30164d = lVar;
            this.f30165e = lVar2;
        }

        @Override // pc.a
        public final Object invoke() {
            ng.e eVar = this.f30161a;
            ah.m1 m1VarQ = eVar.q();
            m1VarQ.getClass();
            m1VarQ.f903l = null;
            cc.r rVar = cc.r.f5602a;
            ah.e2.f761a.getClass();
            ah.v1 v1Var = ah.e2.f769i;
            v1Var.getClass();
            cc.n nVar = ag.g0.f588c;
            v1Var.f1057f.a();
            eVar.b("if", null);
            c1.a(this.f30162b, eVar, this.f30163c, this.f30164d, this.f30165e);
            return cc.r.f5602a;
        }
    }

    public static final class b implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ng.e f30166a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ vh.y.a f30167b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Activity f30168c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ pc.a<cc.r> f30169d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ pc.l<ng.e, cc.r> f30170e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ pc.l<sh.h, cc.r> f30171f;

        /* JADX WARN: Multi-variable type inference failed */
        public b(ng.e eVar, vh.y.a aVar, Activity activity, pc.a<cc.r> aVar2, pc.l<? super ng.e, cc.r> lVar, pc.l<? super sh.h, cc.r> lVar2) {
            this.f30166a = eVar;
            this.f30167b = aVar;
            this.f30168c = activity;
            this.f30169d = aVar2;
            this.f30170e = lVar;
            this.f30171f = lVar2;
        }

        @Override // pc.a
        public final Object invoke() {
            ng.e eVar = this.f30166a;
            ah.m1 m1VarQ = eVar.q();
            m1VarQ.getClass();
            vh.y.a aVar = this.f30167b;
            m1VarQ.f903l = aVar.f36021a;
            cc.r rVar = cc.r.f5602a;
            ah.e2.f761a.getClass();
            ah.v1 v1Var = ah.e2.f769i;
            v1Var.getClass();
            cc.n nVar = ag.g0.f588c;
            v1Var.f1057f.a();
            String string = aVar.f36023c;
            if (string == null) {
                Uri uri = aVar.f36024d;
                string = uri != null ? uri.toString() : null;
            }
            eVar.b("if", string);
            c1.a(this.f30168c, eVar, this.f30169d, this.f30170e, this.f30171f);
            return cc.r.f5602a;
        }
    }

    public static final class c implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ng.e f30172a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ vh.y.a f30173b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Activity f30174c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ pc.a<cc.r> f30175d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ pc.l<ng.e, cc.r> f30176e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ pc.l<sh.h, cc.r> f30177f;

        /* JADX WARN: Multi-variable type inference failed */
        public c(ng.e eVar, vh.y.a aVar, Activity activity, pc.a<cc.r> aVar2, pc.l<? super ng.e, cc.r> lVar, pc.l<? super sh.h, cc.r> lVar2) {
            this.f30172a = eVar;
            this.f30173b = aVar;
            this.f30174c = activity;
            this.f30175d = aVar2;
            this.f30176e = lVar;
            this.f30177f = lVar2;
        }

        @Override // pc.a
        public final Object invoke() {
            ng.e eVar = this.f30172a;
            ah.m1 m1VarQ = eVar.q();
            m1VarQ.getClass();
            vh.y.a aVar = this.f30173b;
            m1VarQ.f903l = aVar.f36021a;
            cc.r rVar = cc.r.f5602a;
            ah.e2.f761a.getClass();
            ah.v1 v1Var = ah.e2.f769i;
            v1Var.getClass();
            cc.n nVar = ag.g0.f588c;
            v1Var.f1057f.a();
            String string = aVar.f36023c;
            if (string == null) {
                Uri uri = aVar.f36024d;
                string = uri != null ? uri.toString() : null;
            }
            eVar.b("if", string);
            c1.a(this.f30174c, eVar, this.f30175d, this.f30176e, this.f30177f);
            return cc.r.f5602a;
        }
    }

    public static final class d implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ng.e f30178a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f30179b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ pc.a<cc.r> f30180c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ pc.l<ng.e, cc.r> f30181d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ pc.l<sh.h, cc.r> f30182e;

        /* JADX WARN: Multi-variable type inference failed */
        public d(ng.e eVar, Activity activity, pc.a<cc.r> aVar, pc.l<? super ng.e, cc.r> lVar, pc.l<? super sh.h, cc.r> lVar2) {
            this.f30178a = eVar;
            this.f30179b = activity;
            this.f30180c = aVar;
            this.f30181d = lVar;
            this.f30182e = lVar2;
        }

        @Override // pc.a
        public final Object invoke() {
            c1.a(this.f30179b, this.f30178a, this.f30180c, this.f30181d, this.f30182e);
            return cc.r.f5602a;
        }
    }

    public static final class e implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ng.e f30183a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f30184b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ pc.a f30185c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ pc.l f30186d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ pc.l f30187e;

        public e(ng.e eVar, Activity activity, pc.a aVar, pc.l lVar, pc.l lVar2) {
            this.f30183a = eVar;
            this.f30184b = activity;
            this.f30185c = aVar;
            this.f30186d = lVar;
            this.f30187e = lVar2;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                c1.a(this.f30184b, this.f30183a, this.f30185c, this.f30186d, this.f30187e);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class f implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ah.m1 f30188a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ng.e f30189b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ List f30190c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ Activity f30191d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ pc.a f30192e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ pc.l f30193f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final /* synthetic */ pc.l f30194g;

        public f(ah.m1 m1Var, ng.e eVar, List list, Activity activity, pc.a aVar, pc.l lVar, pc.l lVar2) {
            this.f30188a = m1Var;
            this.f30189b = eVar;
            this.f30190c = list;
            this.f30191d = activity;
            this.f30192e = aVar;
            this.f30193f = lVar;
            this.f30194g = lVar2;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public final void run() {
            int i10;
            String str = null;
            try {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_man_map_to_logo), new d(this.f30189b, this.f30191d, this.f30192e, this.f30193f, this.f30194g), 4);
                if (this.f30188a.f903l != null) {
                    try {
                        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.remove), null, null, false, false, null, 447, null, null, null, null, false, null, null, false, new a(this.f30189b, this.f30191d, this.f30192e, this.f30193f, this.f30194g), 65470);
                    } catch (Exception e10) {
                        e = e10;
                        ag.g0.b(e, str);
                        return;
                    }
                }
                String lowerCase = this.f30189b.f29045c;
                if (lowerCase.length() != 0) {
                    lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                }
                int length = lowerCase.length();
                List<vh.y.a> list = this.f30190c;
                boolean z10 = true;
                if (length >= 3) {
                    b5.i.a(3, 3);
                    int length2 = lowerCase.length();
                    ArrayList arrayList = new ArrayList((length2 / 3) + (length2 % 3 == 0 ? 0 : 1));
                    int i11 = 0;
                    while (i11 >= 0 && i11 < length2) {
                        int i12 = i11 + 3;
                        arrayList.add(lowerCase.subSequence(i11, (i12 < 0 || i12 > length2) ? length2 : i12).toString());
                        i11 = i12;
                    }
                    ArrayList arrayList2 = new ArrayList();
                    for (vh.y.a aVar : list) {
                        if (arrayList.isEmpty()) {
                            i10 = 0;
                        } else {
                            int size = arrayList.size();
                            i10 = 0;
                            int i13 = 0;
                            while (i13 < size) {
                                Object obj = arrayList.get(i13);
                                i13++;
                                if (xc.n.y(aVar.f36021a, (String) obj, true) && (i10 = i10 + 1) < 0) {
                                    dc.l.M();
                                    throw null;
                                }
                            }
                        }
                        cc.j jVar = i10 >= 1 ? new cc.j(aVar, Integer.valueOf(i10)) : null;
                        if (jVar != null) {
                            arrayList2.add(jVar);
                        }
                    }
                    if (arrayList2.isEmpty()) {
                        arrayList2 = null;
                    }
                    if (arrayList2 != null) {
                        for (cc.j jVar2 : dc.s.s0(dc.s.r0(arrayList2, new h()), 20)) {
                            vh.y.a aVar2 = (vh.y.a) jVar2.f5588a;
                            int iIntValue = ((Number) jVar2.f5589b).intValue();
                            sh.h.d(hVar, aVar2.f36021a, iIntValue + "/" + arrayList.size(), null, false, false, null, null, null, null, null, null, xc.l.w(lowerCase, aVar2.f36022b, z10), null, null, false, new b(this.f30189b, aVar2, this.f30191d, this.f30192e, this.f30193f, this.f30194g), 63484);
                            list = list;
                            arrayList = arrayList;
                            z10 = true;
                        }
                    }
                }
                for (vh.y.a aVar3 : list) {
                    sh.h.d(hVar, aVar3.f36021a, null, null, false, false, null, null, null, null, null, null, xc.l.w(lowerCase, aVar3.f36022b, true), null, null, false, new c(this.f30189b, aVar3, this.f30191d, this.f30192e, this.f30193f, this.f30194g), 63486);
                }
                hVar.g(this.f30191d);
            } catch (Exception e11) {
                e = e11;
                str = null;
            }
        }
    }

    public static final class g<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            String str = ((vh.y.a) t10).f36021a;
            Locale locale = Locale.ROOT;
            return com.google.android.gms.common.api.internal.n.b(str.toLowerCase(locale), ((vh.y.a) t11).f36021a.toLowerCase(locale));
        }
    }

    public static final class h<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return com.google.android.gms.common.api.internal.n.b((Integer) ((cc.j) t11).f5589b, (Integer) ((cc.j) t10).f5589b);
        }
    }

    /* JADX WARN: Code duplicated, block: B:105:0x047d  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v10, types: [java.lang.CharSequence] */
    /* JADX WARN: Type inference failed for: r10v11 */
    /* JADX WARN: Type inference failed for: r10v13 */
    /* JADX WARN: Type inference failed for: r10v14, types: [java.lang.CharSequence] */
    /* JADX WARN: Type inference failed for: r10v15 */
    /* JADX WARN: Type inference failed for: r10v16 */
    /* JADX WARN: Type inference failed for: r10v17, types: [java.lang.CharSequence] */
    /* JADX WARN: Type inference failed for: r10v18 */
    /* JADX WARN: Type inference failed for: r10v9 */
    public static void a(final Activity activity, final ng.e eVar, final pc.a aVar, final pc.l lVar, final pc.l lVar2) {
        boolean zL;
        int i10;
        ah.v1 v1Var;
        ng.c cVar;
        int i11;
        ng.c cVar2;
        sh.h hVar;
        int i12;
        ng.c cVar3;
        int i13;
        final pc.a aVar2;
        final ng.e eVar2;
        final Activity activity2;
        Activity activity3;
        ng.e eVar3;
        pc.l lVar3;
        og.m mVarA;
        String str;
        if (eVar != null) {
            Boolean bool = ah.p0.f956a;
            int i14 = 1;
            if (bool != null) {
                zL = bool.booleanValue();
            } else {
                zL = kg.g3.f26666e0.l(true);
                ah.p0.f956a = Boolean.valueOf(zL);
            }
            if (zL) {
                return;
            }
            if (eVar.r()) {
                cc.n nVar = ah.x3.f1092a;
                if (ah.x3.c(1)) {
                    ah.x3.e(1, activity, new pc.a() { // from class: oh.m0
                        @Override // pc.a
                        public final Object invoke() {
                            c1.a(activity, eVar, aVar, lVar, lVar2);
                            return cc.r.f5602a;
                        }
                    });
                    return;
                }
            }
            final ng.e eVar4 = eVar;
            int i15 = 6;
            sh.h hVar2 = new sh.h(eVar4.f29045c, (pc.a) null, i15);
            int iT = (int) kg.g3.f26778y0.t(true);
            ah.m1 m1VarQ = eVar4.q();
            ah.e2.f761a.getClass();
            ah.v1 v1Var2 = ah.e2.f769i;
            v1Var2.getClass();
            boolean zH = ah.v1.h(eVar4);
            Boolean bool2 = m1VarQ.f910s;
            Boolean bool3 = Boolean.TRUE;
            boolean zA = kotlin.jvm.internal.l.a(bool2, bool3);
            boolean zA2 = kotlin.jvm.internal.l.a(m1VarQ.f899g, bool3);
            if (zH) {
                sh.h.h(hVar2, null, Integer.valueOf(R.string.ch_manage_status_favorite), 1);
            }
            if (zA) {
                sh.h.h(hVar2, null, Integer.valueOf(R.string.ch_manage_status_hidden), 1);
            }
            if (zA2) {
                sh.h.h(hVar2, null, Integer.valueOf(R.string.ch_manage_status_child), 1);
            }
            if (kotlin.jvm.internal.l.a(m1VarQ.j, bool3)) {
                sh.h.h(hVar2, null, Integer.valueOf(R.string.access_restricted), 1);
            }
            og.a0 a0Var = og.a0.f29882a;
            if (og.a0.h() && iT >= 0 && !kg.g3.f26745s0.l(true) && (mVarA = og.a0.a(eVar4)) != null) {
                og.a0.a aVar3 = mVarA.f30064a;
                if (aVar3 == null) {
                    aVar3 = null;
                }
                if (aVar3 != null && (str = aVar3.f29889d) != null) {
                    sh.h.h(hVar2, str, null, 2);
                }
            }
            if (((int) kg.g3.P0.t(true)) >= 0) {
                if (zH) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_off_details), null, null, false, false, new gg.a(99), null, null, null, null, null, false, null, null, false, new b5(8, activity, eVar4), 65502);
                } else {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_on_details), null, null, false, false, new gg.a(100), null, null, null, null, null, false, null, null, false, new l0(activity, eVar4), 65502);
                }
            }
            if (iT < 0 || !eVar4.f29052k || studio.scillarium.ottnavigator.a.f33453f || !((activity instanceof MainActivity) || (activity instanceof PlayerActivity))) {
                i10 = iT;
                v1Var = v1Var2;
                cVar = null;
                i11 = 2;
            } else {
                i10 = iT;
                ng.h hVarU = ah.i0.u(ah.e2.f765e, eVar4, false, 0L, 6);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_timeshift_on_details);
                i15 = 6;
                String strR = hVarU.r();
                gg.a aVar4 = new gg.a(79);
                jh.z zVar = new jh.z(activity, eVar4, hVarU, 2);
                v1Var = v1Var2;
                cVar = null;
                i11 = 2;
                sh.h.d(hVar2, string, strR, null, false, false, aVar4, null, null, null, null, null, false, null, null, false, zVar, 65500);
            }
            if (i10 >= 0 && lVar != null) {
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_rearrange), studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_sort_order), null, false, true, null, 1211, null, null, null, null, false, null, null, false, new kg.o0(activity, lVar, eVar4, i11), 65452);
            }
            if (i10 >= 0 && kg.g3.f26698k0.p() != 4) {
                ah.e2.f764d.getClass();
                if (ah.p2.e(eVar4) == 4) {
                    studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                    sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_use_internal), null, null, false, false, null, 970, null, null, null, null, false, null, null, false, new w4(i14, activity, eVar4), 65470);
                }
            }
            if (i10 >= 0) {
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                i12 = 2;
                hVar = hVar2;
                i15 = 6;
                cVar2 = cVar;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_man_restrict_access), studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc), null, false, false, null, 1742, null, null, null, null, false, null, null, false, new pc.a() { // from class: oh.i0
                    /* JADX WARN: Code duplicated, block: B:9:0x0048  */
                    @Override // pc.a
                    public final Object invoke() {
                        Activity activity4 = activity;
                        r0 r0Var = new r0(0, activity4, eVar4, aVar, lVar, lVar2);
                        if (kg.g3.Y.l(true)) {
                            studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                            if (studio.scillarium.ottnavigator.b.a.a().l()) {
                                cc.n nVar2 = ah.x3.f1092a;
                                if (ah.x3.c(2)) {
                                    boolean z10 = vh.m1.f35931a;
                                    vh.m1.B(activity4, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                                    ah.x3.d(activity4, 2, true, new ng.a(r0Var, 1));
                                } else {
                                    r0Var.invoke();
                                }
                            } else {
                                r0Var.invoke();
                            }
                        } else {
                            r0Var.invoke();
                        }
                        return cc.r.f5602a;
                    }
                }, 65468);
            } else {
                cVar2 = cVar;
                hVar = hVar2;
                i12 = 2;
            }
            if (i10 < 0 || vh.c0.f35792a || (vh.c0.f35793b && zH)) {
                eVar4 = eVar4;
                eVar4 = eVar4;
                cVar3 = cVar2;
                i13 = 4;
            } else {
                eVar4 = eVar4;
                final int iJ = ah.v1.j(v1Var, eVar4, cVar2, i15);
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_opt_change_number);
                ?? ValueOf = iJ > 0 ? String.valueOf(iJ) : cVar2;
                final ng.e eVar5 = eVar4;
                eVar4 = eVar5;
                cVar3 = cVar2;
                i13 = 4;
                sh.h.d(hVar, string2, ValueOf, null, false, true, null, 927, null, null, null, null, false, null, null, false, new pc.a() { // from class: oh.j0
                    /* JADX WARN: Code duplicated, block: B:9:0x0049  */
                    @Override // pc.a
                    public final Object invoke() {
                        final int i16 = iJ;
                        final Activity activity4 = activity;
                        final ng.e eVar6 = eVar5;
                        final pc.a aVar5 = aVar;
                        final pc.l lVar4 = lVar;
                        final pc.l lVar5 = lVar2;
                        pc.a aVar6 = new pc.a() { // from class: oh.q0
                            @Override // pc.a
                            public final Object invoke() {
                                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                                sh.a3 a3Var = new sh.a3(com.applovin.impl.mediation.ads.d.c(R.string.ch_opt_change_number, " (0, 1-9999)"), true, null, 12);
                                StringBuilder sb2 = new StringBuilder();
                                sb2.append(i16);
                                String string3 = sb2.toString();
                                if (string3 != null) {
                                    a3Var.f32690h = string3.toString();
                                    a3Var.f32691i = string3.toString();
                                }
                                a3Var.j = am.f13887bg;
                                final ng.e eVar7 = eVar6;
                                final Activity activity5 = activity4;
                                final pc.a aVar7 = aVar5;
                                final pc.l lVar6 = lVar4;
                                final pc.l lVar7 = lVar5;
                                a3Var.q(activity5, null, new pc.l() { // from class: oh.s0
                                    @Override // pc.l
                                    public final Object invoke(Object obj) {
                                        Integer numN = xc.k.n(10, (String) obj);
                                        final int iIntValue = numN != null ? numN.intValue() : 0;
                                        ah.e2.f761a.getClass();
                                        ah.v1 v1Var3 = ah.e2.f769i;
                                        final ng.e eVar8 = eVar7;
                                        ng.c cVar4 = eVar8.f29048f;
                                        v1Var3.getClass();
                                        ng.e eVarE = ah.v1.e(iIntValue, false, cVar4);
                                        final Activity activity6 = activity5;
                                        final pc.a aVar8 = aVar7;
                                        final pc.l lVar8 = lVar6;
                                        final pc.l lVar9 = lVar7;
                                        if (eVarE == null || eVarE.equals(eVar8)) {
                                            v1Var3.n(iIntValue, eVar8);
                                            c1.a(activity6, eVar8, aVar8, lVar8, lVar9);
                                        } else {
                                            studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                                            sh.h hVar3 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.number_already_taken), new r0(1, activity6, eVar8, aVar8, lVar8, lVar9), 4);
                                            sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_opt_change_number), eVar8.displayName() + " = " + iIntValue, null, false, false, null, null, null, null, null, null, false, null, null, false, new pc.a() { // from class: oh.y0
                                                @Override // pc.a
                                                public final Object invoke() {
                                                    ah.e2.f761a.getClass();
                                                    ah.v1 v1Var4 = ah.e2.f769i;
                                                    int i17 = iIntValue;
                                                    ng.e eVar9 = eVar8;
                                                    v1Var4.n(i17, eVar9);
                                                    c1.a(activity6, eVar9, aVar8, lVar8, lVar9);
                                                    return cc.r.f5602a;
                                                }
                                            }, 65532);
                                            sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(android.R.string.cancel), eVarE.displayName() + " = " + iIntValue, null, false, false, null, null, null, null, null, null, false, null, null, false, new h0(eVar8, activity6, aVar8, lVar8, lVar9), 65532);
                                            hVar3.g(activity6);
                                        }
                                        return cc.r.f5602a;
                                    }
                                });
                                return cc.r.f5602a;
                            }
                        };
                        if (kg.g3.Y.l(true)) {
                            studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                            if (studio.scillarium.ottnavigator.b.a.a().l()) {
                                cc.n nVar2 = ah.x3.f1092a;
                                if (ah.x3.c(2)) {
                                    boolean z10 = vh.m1.f35931a;
                                    vh.m1.B(activity4, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                                    ah.x3.d(activity4, 2, true, new ng.a(aVar6, 1));
                                } else {
                                    aVar6.invoke();
                                }
                            } else {
                                aVar6.invoke();
                            }
                        } else {
                            aVar6.invoke();
                        }
                        return cc.r.f5602a;
                    }
                }, 65452);
            }
            if (i10 >= 0) {
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_move_cat);
                ng.c cVar4 = eVar4.f29048f;
                ?? r10 = cVar4 != null ? cVar4.f29018b : cVar3;
                aVar2 = aVar;
                eVar2 = eVar4;
                activity2 = activity;
                cVar3 = cVar3;
                sh.h.d(hVar, string3, r10, null, false, true, null, 593, null, null, null, null, false, null, null, false, new k0(activity2, eVar2, aVar2, lVar, lVar2), 65452);
            } else {
                aVar2 = aVar;
                eVar2 = eVar4;
                activity2 = activity;
            }
            if (i10 > 0) {
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename), null, null, false, false, null, 1108, null, null, null, null, false, null, null, false, new r(activity2, eVar2, aVar2), 65470);
            }
            if (i10 >= 0) {
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_tags);
                String strH0 = dc.s.h0(eVar2.q().b(), ", ", null, null, null, 62);
                sh.h.d(hVar, string4, strH0.length() > 0 ? strH0 : cVar3, null, false, true, null, 1272, null, null, null, null, false, null, null, false, new jh.z(activity2, eVar2, aVar2, 3), 65452);
            }
            if (i10 >= 0) {
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                cVar3 = cVar3;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_epg), null, null, false, false, null, 1264, null, null, null, null, false, null, null, false, new pc.a() { // from class: oh.w0
                    /* JADX WARN: Code duplicated, block: B:9:0x0047  */
                    @Override // pc.a
                    public final Object invoke() {
                        final ng.e eVar6 = eVar2;
                        final Activity activity4 = activity2;
                        final pc.a aVar5 = aVar2;
                        final pc.l lVar4 = lVar;
                        final pc.l lVar5 = lVar2;
                        pc.a aVar6 = new pc.a() { // from class: oh.n0
                            @Override // pc.a
                            public final Object invoke() {
                                c1.c(activity4, eVar6, aVar5, lVar4, lVar5);
                                return cc.r.f5602a;
                            }
                        };
                        if (kg.g3.Y.l(true)) {
                            studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                            if (studio.scillarium.ottnavigator.b.a.a().l()) {
                                cc.n nVar2 = ah.x3.f1092a;
                                if (ah.x3.c(2)) {
                                    boolean z10 = vh.m1.f35931a;
                                    vh.m1.B(activity4, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                                    ah.x3.d(activity4, 2, true, new ng.a(aVar6, 1));
                                } else {
                                    aVar6.invoke();
                                }
                            } else {
                                aVar6.invoke();
                            }
                        } else {
                            aVar6.invoke();
                        }
                        return cc.r.f5602a;
                    }
                }, 65470);
            }
            if (i10 >= 0) {
                ah.r0.b bVar12 = ah.r0.f995a;
                List listC = ah.r0.c(eVar);
                if (listC != null) {
                    final List listX0 = dc.s.x0(vh.c0.f(listC, cVar3));
                    studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                    String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_another_media_source);
                    pc.a aVar5 = new pc.a() { // from class: oh.a1
                        @Override // pc.a
                        public final Object invoke() {
                            studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                            String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_another_media_source);
                            ng.e eVar6 = eVar;
                            Activity activity4 = activity;
                            pc.a aVar6 = aVar;
                            sh.h hVar3 = new sh.h(string6, new j(eVar6, activity4, aVar6, lVar, lVar2), 4);
                            sh.h.h(hVar3, eVar6.displayName(), null, 2);
                            for (ng.e eVar7 : listX0) {
                                sh.h.d(hVar3, eVar7.displayName(), null, null, false, false, null, null, null, null, null, Boolean.valueOf(eVar7.equals(eVar6)), false, new l0(eVar7, activity4), null, false, new cg.d(eVar6, eVar7, aVar6, 6), 60414);
                                activity4 = activity4;
                                aVar6 = aVar6;
                                eVar6 = eVar6;
                            }
                            hVar3.g(activity4);
                            return cc.r.f5602a;
                        }
                    };
                    eVar3 = eVar;
                    activity3 = activity;
                    lVar3 = lVar2;
                    i13 = 4;
                    sh.h.d(hVar, string5, null, null, false, true, null, 398, null, null, null, null, false, null, null, false, aVar5, 65454);
                } else {
                    activity3 = activity;
                    eVar3 = eVar;
                    lVar3 = lVar2;
                }
            } else {
                activity3 = activity;
                eVar3 = eVar;
                lVar3 = lVar2;
            }
            if (i10 >= 0) {
                cc.n nVar2 = ah.x3.f1092a;
                if (!ah.x3.c(i12) || !kg.g3.Y.l(true)) {
                    studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_start_this_ch_on_start), null, new ah.c0(eVar3, i13), false, true, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(eVar3.f29043a, kg.f3.f26627o.c())), false, null, null, false, new ah.d0(eVar3, 9), 64490);
                }
            }
            ArrayList arrayListV = dc.k.v(new String[]{kg.f3.f26616i.c(), kg.f3.j.c(), kg.f3.f26619k.c()});
            studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_on_main_screen), null, null, false, true, null, null, null, null, null, Boolean.valueOf(arrayListV.contains(eVar3.f29043a)), false, null, null, false, new t0(activity3, eVar3, i14), 64494);
            if (lVar3 != null) {
                lVar3.invoke(hVar);
            }
            hVar.g(activity3);
        }
    }

    public static /* synthetic */ void b(ng.e eVar, Activity activity, ah.v vVar, mg.s sVar, n2 n2Var, int i10) {
        if ((i10 & 4) != 0) {
            vVar = null;
        }
        if ((i10 & 8) != 0) {
            sVar = null;
        }
        if ((i10 & 16) != 0) {
            n2Var = null;
        }
        a(activity, eVar, vVar, sVar, n2Var);
    }

    public static void c(final Activity activity, final ng.e eVar, final pc.a aVar, final pc.l lVar, final pc.l lVar2) {
        boolean zL;
        ah.m1 m1Var;
        final Activity activity2;
        ag.a0 a0Var;
        if (eVar != null) {
            Boolean bool = ah.p0.f956a;
            if (bool != null) {
                zL = bool.booleanValue();
            } else {
                zL = kg.g3.f26666e0.l(true);
                ah.p0.f956a = Boolean.valueOf(zL);
            }
            if (zL) {
                return;
            }
            sh.h hVar = new sh.h(eVar.f29045c, new k0(eVar, activity, aVar, lVar, lVar2), 4);
            ah.m1 m1VarQ = eVar.q();
            if (!studio.scillarium.ottnavigator.a.f33453f) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.map_channel_to_epg), null, null, false, false, null, 1910, null, null, null, null, false, null, null, false, new t0(activity, eVar, 0), 65470);
            }
            if (kg.f3.f26626n0.a()) {
                Integer num = m1VarQ.f904m;
                String strA = null;
                if (num == null || num.intValue() == 0) {
                    a0Var = null;
                } else {
                    a0Var = new uc.f(-12, 12, 1).a(num.intValue()) ? new ag.a0(ag.h0.s(num)) : new ag.a0((long) (num.doubleValue() * 1000));
                }
                if (a0Var != null) {
                    ag.x<SimpleDateFormat> xVar = vh.n.f35940a;
                    strA = vh.n.a(a0Var.f565a);
                }
                String str = strA;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                final ag.a0 a0Var2 = a0Var;
                m1Var = m1VarQ;
                sh.h.d(hVar, com.applovin.impl.mediation.ads.d.c(R.string.cfg_time_shift_from_utc, " (TZ)"), str, null, false, true, null, 2387, null, null, null, null, false, null, null, false, new pc.a() { // from class: oh.u0
                    @Override // pc.a
                    public final Object invoke() {
                        final ng.e eVar2 = eVar;
                        String str2 = eVar2.f29045c;
                        final Activity activity3 = activity;
                        final pc.a aVar2 = aVar;
                        final pc.l lVar3 = lVar;
                        final pc.l lVar4 = lVar2;
                        hh.f0.a(activity3, a0Var2, str2, new pc.a() { // from class: oh.z0
                            @Override // pc.a
                            public final Object invoke() {
                                c1.c(activity3, eVar2, aVar2, lVar3, lVar4);
                                return cc.r.f5602a;
                            }
                        }, new pc.p() { // from class: oh.b1
                            @Override // pc.p
                            public final Object invoke(Object obj, Object obj2) {
                                Integer numValueOf;
                                Integer num2 = (Integer) obj;
                                int iIntValue = num2.intValue();
                                Integer num3 = (Integer) obj2;
                                int iIntValue2 = num3.intValue();
                                if (iIntValue == 0 && iIntValue2 == 0) {
                                    numValueOf = null;
                                } else if (iIntValue < 0) {
                                    numValueOf = Integer.valueOf((int) ((ag.h0.s(num2) - ag.h0.t(num3)) / 1000));
                                } else {
                                    numValueOf = Integer.valueOf((int) ((ag.h0.t(num3) + ag.h0.s(num2)) / 1000));
                                }
                                ah.e2.f761a.getClass();
                                ah.v0 v0Var = ah.e2.f766f;
                                ng.e eVar3 = eVar2;
                                List listSingletonList = Collections.singletonList(eVar3);
                                v0Var.getClass();
                                ah.v0.e(listSingletonList, numValueOf);
                                c1.a(activity3, eVar3, aVar2, lVar3, lVar4);
                                return cc.r.f5602a;
                            }
                        });
                        return cc.r.f5602a;
                    }
                }, 65452);
            } else {
                m1Var = m1VarQ;
            }
            if (kg.a.f26494a) {
                final String strY = kg.g3.f26667e1.y(true);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                activity2 = activity;
                final ah.m1 m1Var2 = m1Var;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_man_map_to_logo), m1Var.f903l, null, false, false, null, 595, null, null, null, null, false, null, null, false, new pc.a() { // from class: oh.v0
                    @Override // pc.a
                    public final Object invoke() {
                        ah.e2 e2Var = ah.e2.f761a;
                        final String str2 = strY;
                        final Activity activity3 = activity2;
                        final ng.e eVar2 = eVar;
                        final pc.a aVar2 = aVar;
                        final pc.l lVar3 = lVar;
                        final pc.l lVar4 = lVar2;
                        final ah.m1 m1Var3 = m1Var2;
                        ah.e2.f(e2Var, new pc.a() { // from class: oh.x0
                            @Override // pc.a
                            public final Object invoke() {
                                Integer num2 = -1;
                                Activity activity4 = activity3;
                                List listR0 = dc.s.r0(vh.y.e(activity4, str2), new c1.g());
                                boolean zIsEmpty = listR0.isEmpty();
                                ng.e eVar3 = eVar2;
                                pc.a aVar3 = aVar2;
                                pc.l lVar5 = lVar3;
                                pc.l lVar6 = lVar4;
                                if (!zIsEmpty) {
                                    cc.n nVar = ag.g0.f588c;
                                    long jLongValue = num2.longValue();
                                    c1.f fVar = new c1.f(m1Var3, eVar3, listR0, activity4, aVar3, lVar5, lVar6);
                                    if (jLongValue <= 0) {
                                        ((Handler) ag.g0.f588c.getValue()).post(fVar);
                                    } else {
                                        ((Handler) ag.g0.f588c.getValue()).postDelayed(fVar, jLongValue);
                                    }
                                    return cc.r.f5602a;
                                }
                                boolean z10 = vh.m1.f35931a;
                                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                                a3.c.e(R.string.error_search_nothing_found, activity4, null);
                                cc.n nVar2 = ag.g0.f588c;
                                long jLongValue2 = num2.longValue();
                                c1.e eVar4 = new c1.e(eVar3, activity4, aVar3, lVar5, lVar6);
                                if (jLongValue2 <= 0) {
                                    ((Handler) ag.g0.f588c.getValue()).post(eVar4);
                                } else {
                                    ((Handler) ag.g0.f588c.getValue()).postDelayed(eVar4, jLongValue2);
                                }
                                return cc.r.f5602a;
                            }
                        });
                        return cc.r.f5602a;
                    }
                }, 65468);
            } else {
                activity2 = activity;
            }
            hVar.g(activity2);
        }
    }

    public static void d(Activity activity, ng.e eVar, pc.a aVar, pc.l lVar, pc.l lVar2) {
        h0 h0Var = new h0(activity, eVar, aVar, lVar, lVar2);
        if (kg.g3.Y.l(true)) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l()) {
                cc.n nVar = ah.x3.f1092a;
                if (ah.x3.c(2)) {
                    boolean z10 = vh.m1.f35931a;
                    vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                    ah.x3.d(activity, 2, true, new ng.a(h0Var, 1));
                    return;
                }
            }
        }
        h0Var.invoke();
    }
}
