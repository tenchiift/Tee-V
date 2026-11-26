package ah;

import android.app.Activity;
import android.content.Context;
import androidx.fragment.app.FragmentActivity;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class b3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static CopyOnWriteArrayList<dg.a> f659a = new CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static dg.a f660b = new dg.a("default", 0, 24, true);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final boolean f661c = kg.v0.a.f26947k;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f662d = 8;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int f663e = 2084;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final cc.n f664f = new cc.n(new z(1));

    public static final class a<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return com.google.android.gms.common.api.internal.n.b((String) ((cc.j) t10).f5588a, (String) ((cc.j) t11).f5588a);
        }
    }

    public static final class b implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f665a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ pc.a<cc.r> f666b;

        public b(Activity activity, pc.a<cc.r> aVar) {
            this.f665a = activity;
            this.f666b = aVar;
        }

        @Override // pc.a
        public final Object invoke() {
            CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
            b3.h(this.f665a, this.f666b);
            return cc.r.f5602a;
        }
    }

    public static final class c implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ dg.a f667a;

        public c(dg.a aVar) {
            this.f667a = aVar;
        }

        @Override // pc.a
        public final Object invoke() {
            CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
            b3.i(this.f667a, new q2(0));
            return cc.r.f5602a;
        }
    }

    public static final class d implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ dg.a f668a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f669b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ pc.a<cc.r> f670c;

        public d(Activity activity, dg.a aVar, pc.a aVar2) {
            this.f668a = aVar;
            this.f669b = activity;
            this.f670c = aVar2;
        }

        @Override // pc.a
        public final Object invoke() {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            sh.a3 a3Var = new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename), false, null, 14);
            dg.a aVar = this.f668a;
            sh.a3.p(a3Var, aVar.f21824b, 2);
            pc.a<cc.r> aVar2 = this.f670c;
            Activity activity = this.f669b;
            a3Var.q(activity, null, new c3(activity, aVar, aVar2));
            return cc.r.f5602a;
        }
    }

    public static final class e implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f671a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ dg.a f672b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ pc.a<cc.r> f673c;

        public e(Activity activity, dg.a aVar, pc.a<cc.r> aVar2) {
            this.f671a = activity;
            this.f672b = aVar;
            this.f673c = aVar2;
        }

        @Override // pc.a
        public final Object invoke() {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_image);
            Activity activity = this.f671a;
            dg.a aVar = this.f672b;
            pc.a<cc.r> aVar2 = this.f673c;
            sh.h hVar = new sh.h(string, new d3(activity, aVar, aVar2), 4);
            for (Map.Entry entry : ((Map) b3.f664f.getValue()).entrySet()) {
                String str = (String) entry.getKey();
                sh.h.d(hVar, str, null, null, kotlin.jvm.internal.l.a(aVar.f21826d, str), false, null, Integer.valueOf(((Number) entry.getValue()).intValue()), null, null, null, null, false, null, null, false, new e3(aVar, str, activity, aVar2), 65462);
                activity = activity;
                aVar = aVar;
                aVar2 = aVar2;
            }
            hVar.g(activity);
            return cc.r.f5602a;
        }
    }

    public static final class f implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ dg.a f674a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f675b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ pc.a<cc.r> f676c;

        public f(Activity activity, dg.a aVar, pc.a aVar2) {
            this.f674a = aVar;
            this.f675b = activity;
            this.f676c = aVar2;
        }

        @Override // pc.a
        public final Object invoke() {
            sh.a3 a3Var = new sh.a3("PIN", true, null, 12);
            dg.a aVar = this.f674a;
            sh.a3.p(a3Var, aVar.f21827e, 2);
            Activity activity = this.f675b;
            pc.a<cc.r> aVar2 = this.f676c;
            a3Var.q(activity, new f3(activity, aVar, aVar2), new g3(activity, aVar, aVar2));
            return cc.r.f5602a;
        }
    }

    public static final class g implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f677a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ dg.a f678b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ pc.a<cc.r> f679c;

        public g(Activity activity, dg.a aVar, pc.a<cc.r> aVar2) {
            this.f677a = activity;
            this.f678b = aVar;
            this.f679c = aVar2;
        }

        @Override // pc.a
        public final Object invoke() {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_delete);
            Activity activity = this.f677a;
            dg.a aVar = this.f678b;
            pc.a<cc.r> aVar2 = this.f679c;
            sh.h.a.a(this.f677a, string, null, null, null, new h3(activity, aVar, aVar2), new i3(activity, aVar, aVar2), 28);
            return cc.r.f5602a;
        }
    }

    public static final class h implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ dg.a f680a;

        public h(dg.a aVar) {
            this.f680a = aVar;
        }

        @Override // pc.a
        public final Object invoke() {
            Context context = cg.k.f5863a;
            String strValueOf = String.valueOf(this.f680a.f21823a);
            ag.z<String, cg.z> zVar = cg.z.f5923m;
            for (cg.z zVar2 : cg.z.a.a(new z2(2))) {
                cg.k.k(zVar2, cg.k.d(zVar2, strValueOf), null);
            }
            cg.k.f5865c.a();
            return cc.r.f5602a;
        }
    }

    public static final class i implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f681a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ pc.a<cc.r> f682b;

        public i(Activity activity, pc.a<cc.r> aVar) {
            this.f681a = activity;
            this.f682b = aVar;
        }

        @Override // pc.a
        public final Object invoke() {
            CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
            b3.h(this.f681a, this.f682b);
            return cc.r.f5602a;
        }
    }

    public static final class j<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            String lowerCase = ((dg.a) t10).f21824b;
            if (lowerCase.length() != 0) {
                lowerCase = lowerCase.toLowerCase(Locale.getDefault());
            }
            String lowerCase2 = ((dg.a) t11).f21824b;
            if (lowerCase2.length() != 0) {
                lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
            }
            return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
        }
    }

    public static final class k implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f683a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ dg.a f684b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ pc.a f685c;

        public k(Activity activity, dg.a aVar, pc.a aVar2) {
            this.f683a = activity;
            this.f684b = aVar;
            this.f685c = aVar2;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
                b3.f(this.f683a, this.f684b, this.f685c);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class l implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ pc.a f686a;

        public l(pc.a aVar) {
            this.f686a = aVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f686a.invoke();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static boolean a() {
        return f659a.size() > 1;
    }

    public static int b(dg.a aVar) {
        if (aVar.f21828f) {
            return f662d;
        }
        Integer num = (Integer) ((Map) f664f.getValue()).get(aVar.f21826d);
        return num != null ? num.intValue() : f663e;
    }

    public static void c() {
        cg.u uVar;
        dg.a next;
        if (!f661c) {
            f659a = new CopyOnWriteArrayList<>(Collections.singletonList(f660b));
            return;
        }
        cg.l lVar = cg.l.f5877n;
        lVar.getClass();
        cg.w wVarB = cg.k.b(lVar, null);
        int i10 = 0;
        if (wVarB == null || (uVar = (cg.u) wVarB.f5920d) == null) {
            uVar = new cg.u(Collections.singletonList(new dg.a("default", 0, 24, true)));
        }
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = new CopyOnWriteArrayList<>(uVar.f5909b);
        f659a = copyOnWriteArrayList;
        Iterator<dg.a> it = copyOnWriteArrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!next.f21825c);
        dg.a aVar = next;
        if (aVar == null && (aVar = (dg.a) dc.s.c0(f659a)) == null) {
            aVar = new dg.a("default", 0, 24, true);
        }
        Context context = cg.k.f5863a;
        cg.k.f5866d = aVar.f21828f ? null : String.valueOf(aVar.f21823a);
        cg.k.f5864b.evictAll();
        cg.k.f5865c.a();
        f660b = aVar;
        if (a()) {
            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList2 = d1.f732a;
            d1.b(new w2(i10));
        }
    }

    public static boolean d(og.a0.a aVar) {
        String strE = ag.h0.E(aVar.f29897m.d("prf"));
        if (strE == null) {
            return true;
        }
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = f659a;
        if (copyOnWriteArrayList != null && copyOnWriteArrayList.isEmpty()) {
            return true;
        }
        Iterator<dg.a> it = copyOnWriteArrayList.iterator();
        while (it.hasNext()) {
            if (kotlin.jvm.internal.l.a(String.valueOf(it.next().f21823a), strE)) {
                return strE.equals(String.valueOf(f660b.f21823a));
            }
        }
        return true;
    }

    public static void e(dg.a aVar) {
        if (!f661c || aVar.f21828f) {
            return;
        }
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = f659a;
        ArrayList arrayList = new ArrayList();
        for (dg.a aVar2 : copyOnWriteArrayList) {
            if (aVar2.f21823a != aVar.f21823a) {
                arrayList.add(aVar2);
            }
        }
        f659a = new CopyOnWriteArrayList<>(dc.s.m0(arrayList, aVar));
        cg.l.f5877n.a(new cg.w((fg.c) null, (Map) null, new cg.u(dc.s.x0(f659a)), 7));
    }

    public static void f(Activity activity, dg.a aVar, pc.a aVar2) {
        String str = aVar.f21824b;
        boolean z10 = aVar.f21828f;
        sh.h hVar = new sh.h(str, (pc.a) null, 6);
        hVar.f32805b = true;
        hVar.f32815m = new b(activity, aVar2);
        if (!aVar.f21825c) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_activate), null, null, false, false, null, null, null, null, null, Boolean.FALSE, false, null, null, false, new c(aVar), 64510);
        }
        if (!z10) {
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename), null, null, false, true, null, 1108, null, null, null, null, false, null, null, false, new d(activity, aVar, aVar2), 65454);
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_image), null, null, false, true, null, Integer.valueOf(b(aVar)), null, null, null, null, false, null, null, false, new e(activity, aVar, aVar2), 65454);
            sh.h.d(hVar, "PIN", aVar.f21827e == null ? studio.scillarium.ottnavigator.b.a.a().getString(R.string.no) : studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes), null, false, true, new gg.a(40), null, null, null, null, null, false, null, null, false, new f(activity, aVar, aVar2), 65484);
        }
        if (!z10 && !aVar.f21825c) {
            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_delete), null, null, false, true, null, 1665, null, null, null, null, false, null, null, false, new g(activity, aVar, aVar2), 65454);
        }
        if (!z10 && !aVar.f21825c) {
            studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.copy_settings_to_this_profile), null, null, false, false, new gg.a(38), null, null, null, null, null, false, null, null, false, new h(aVar), 65502);
        }
        hVar.f32817o = new i(activity, aVar2);
        hVar.g(activity);
    }

    public static void g(FragmentActivity fragmentActivity) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_profiles), true, (pc.a) new f0(fragmentActivity, 1));
        int i10 = 0;
        for (dg.a aVar : dc.s.r0(dc.s.x0(f659a), new k3(i10))) {
            sh.h.d(hVar, aVar.f21824b, null, null, aVar.f21825c, false, null, Integer.valueOf(b(aVar)), null, null, null, null, false, null, null, false, new t2(i10, aVar, fragmentActivity), 65462);
            i10 = 0;
        }
        hVar.g(fragmentActivity);
    }

    public static void h(Activity activity, pc.a aVar) {
        int i10;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_profiles), aVar, 4);
        Iterator it = dc.s.r0(dc.s.x0(f659a), new j()).iterator();
        while (true) {
            i10 = 0;
            if (!it.hasNext()) {
                break;
            }
            dg.a aVar2 = (dg.a) it.next();
            sh.h.d(hVar, aVar2.f21824b, null, null, aVar2.f21825c, true, null, Integer.valueOf(b(aVar2)), null, null, null, null, false, null, null, false, new x2(aVar2, activity, aVar, i10), 65446);
        }
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        int i11 = 0;
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.add_new_item), null, null, false, true, null, 1794, null, null, null, null, false, null, null, false, new y2(i10, activity, aVar), 65454);
        hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings));
        cc.n nVar = vh.p.f35950a;
        if (!vh.p.i() && a()) {
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ext_player_chooser), null, new z2(i11), false, false, null, null, null, null, null, Boolean.valueOf(kg.f3.R.a()), false, null, null, false, new a3(i11), 64506);
        }
        hVar.g(activity);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void i(dg.a aVar, pc.a aVar2) {
        Object[] objArr;
        if (f661c) {
            Iterator<dg.a> it = f659a.iterator();
            while (true) {
                boolean z10 = false;
                objArr = 0;
                if (!it.hasNext()) {
                    break;
                }
                dg.a next = it.next();
                if (next.f21823a == aVar.f21823a) {
                    z10 = true;
                }
                next.f21825c = z10;
            }
            cg.l.f5877n.a(new cg.w((fg.c) null, (Map) null, new cg.u(dc.s.x0(f659a)), 7));
            f660b = aVar;
            Context context = cg.k.f5863a;
            cg.k.f5866d = aVar.f21828f ? null : String.valueOf(aVar.f21823a);
            cg.k.f5864b.evictAll();
            cg.k.f5865c.a();
            CopyOnWriteArrayList<studio.scillarium.ottnavigator.a.C0347a.C0348a> copyOnWriteArrayList = studio.scillarium.ottnavigator.a.C0347a.f33457a;
            studio.scillarium.ottnavigator.a.C0347a.f33457a.clear();
            ag.g0.d(new r2((Object) aVar2, (int) (objArr == true ? 1 : 0)));
        }
    }
}
