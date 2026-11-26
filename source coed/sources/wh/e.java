package wh;

import ah.l4;
import ah.u1;
import android.app.Activity;
import android.os.Handler;
import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import oh.d1;
import oh.y2;
import sh.a3;
import studio.scillarium.ottnavigator.R;
import vh.j1;
import vh.m1;
import wh.e.c;
import wh.e.d;

/* JADX INFO: loaded from: classes4.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f36444a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.a<cc.r> f36445b;

    public static final class a implements pc.a<cc.r> {
        public a() {
        }

        @Override // pc.a
        public final Object invoke() {
            e.this.b();
            return cc.r.f5602a;
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ boolean f36447a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ e f36448b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f36449c;

        public b(boolean z10, e eVar, String str) {
            this.f36447a = z10;
            this.f36448b = eVar;
            this.f36449c = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                boolean z10 = this.f36447a;
                e eVar = this.f36448b;
                if (z10) {
                    p0.a.f36525b.e(this.f36449c);
                } else {
                    boolean z11 = m1.f35931a;
                    Activity activity = eVar.f36444a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password_does_not_match);
                    ah.a.f(6695854014464L, xa.j.f36808a);
                    m1.B(activity, string, null);
                }
                eVar.b();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class c implements pc.a<cc.r> {
        public c() {
        }

        @Override // pc.a
        public final Object invoke() {
            e.this.b();
            return cc.r.f5602a;
        }
    }

    public static final class d implements pc.a<cc.r> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ t0.d f36452b;

        public d(t0.d dVar) {
            this.f36452b = dVar;
        }

        @Override // pc.a
        public final Object invoke() {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename);
            ah.a.f(6451040878592L, xa.j.f36808a);
            a3 a3Var = new a3(string, false, null, 6);
            t0.d dVar = this.f36452b;
            a3.p(a3Var, dVar.f36552b, 2);
            e eVar = e.this;
            a3Var.q(eVar.f36444a, new a0(eVar), new d0(eVar, dVar));
            return cc.r.f5602a;
        }
    }

    /* JADX INFO: renamed from: wh.e$e, reason: collision with other inner class name */
    public static final class C0386e implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ t0.d f36453a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ e f36454b;

        public C0386e(e eVar, t0.d dVar) {
            this.f36453a = dVar;
            this.f36454b = eVar;
        }

        @Override // pc.a
        public final Object invoke() {
            String str = this.f36453a.f36551a;
            f0 f0Var = new f0(this.f36454b);
            t0 t0Var = wh.a.f36431a;
            u1 u1Var = new u1(f0Var, 18);
            String[] strArr = xa.j.f36808a;
            ah.a.f(1924145348608L, strArr);
            ah.a.f(1954210119680L, strArr);
            ag.g0.d(new l4(10, str, u1Var));
            return cc.r.f5602a;
        }
    }

    public static final class f<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return com.google.android.gms.common.api.internal.n.b(Integer.valueOf(((t0.d) t10).f36553c), Integer.valueOf(((t0.d) t11).f36553c));
        }
    }

    public static final class g implements Runnable {
        public g() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                e.this.b();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class h implements Runnable {
        public h() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                e.this.b();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class i implements Runnable {
        public i() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                t0 t0Var = wh.a.f36431a;
                if (wh.a.f36431a != null) {
                    e.this.b();
                    cc.r rVar = cc.r.f5602a;
                } else {
                    e eVar = e.this;
                    new k0(eVar.f36444a, eVar.f36445b, eVar.new a());
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public e(Activity activity, pc.a<cc.r> aVar) {
        ah.a.f(6923487281152L, xa.j.f36808a);
        this.f36444a = activity;
        this.f36445b = aVar;
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        i iVar = new i();
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(iVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(iVar, jLongValue);
        }
    }

    public final void a(String str, String str2, String str3) {
        String strH0;
        String strH1;
        sh.h hVar;
        sh.h hVar2 = new sh.h(p0.a.f36524a.c(), new wh.b(this, 1), 4);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password);
        String[] strArr = xa.j.f36808a;
        ah.a.f(8087423418368L, strArr);
        String strH2 = null;
        if (str != null) {
            ArrayList arrayList = new ArrayList(str.length());
            for (int i10 = 0; i10 < str.length(); i10++) {
                str.charAt(i10);
                arrayList.add('*');
            }
            strH0 = dc.s.h0(arrayList, ah.a.f(8151847927808L, strArr), null, null, null, 62);
        } else {
            strH0 = null;
        }
        sh.h.d(hVar2, string, strH0, null, false, false, null, null, null, null, null, null, false, null, null, false, new d1(this, str2, str3, 6), 65532);
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_password);
        ah.a.f(8160437862400L, strArr);
        hVar2.i(string2);
        String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password);
        ah.a.f(8229157339136L, strArr);
        if (str2 != null) {
            ArrayList arrayList2 = new ArrayList(str2.length());
            for (int i11 = 0; i11 < str2.length(); i11++) {
                str2.charAt(i11);
                arrayList2.add('*');
            }
            strH1 = dc.s.h0(arrayList2, ah.a.f(8293581848576L, strArr), null, null, null, 62);
        } else {
            strH1 = null;
        }
        sh.h.d(hVar2, string3, strH1, null, false, false, null, null, null, null, null, null, false, null, null, false, new ag.i(this, str, str3, 10), 65532);
        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
        String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password);
        ah.a.f(8302171783168L, strArr);
        if (str3 != null) {
            ArrayList arrayList3 = new ArrayList(str3.length());
            for (int i12 = 0; i12 < str3.length(); i12++) {
                str3.charAt(i12);
                arrayList3.add('*');
            }
            strH2 = dc.s.h0(arrayList3, ah.a.f(8366596292608L, strArr), null, null, null, 62);
        }
        sh.h.d(hVar2, string4, strH2, null, false, false, null, null, null, null, null, null, false, null, null, false, new lh.f(this, str, str2, 5), 65532);
        String strE = ag.h0.E(str);
        String strE2 = ag.h0.E(str2);
        String strE3 = ag.h0.E(str3);
        if (strE == null || strE2 == null || strE3 == null) {
            hVar = hVar2;
        } else {
            studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
            String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_password);
            ah.a.f(8375186227200L, strArr);
            sh.h.d(hVar2, string5, null, null, false, false, new gg.a(42), null, null, null, null, null, false, null, null, false, new kg.u0(strE2, strE3, this, strE, str2, 1), 65502);
            hVar = hVar2;
        }
        hVar.g(this.f36444a);
    }

    /* JADX WARN: Code duplicated, block: B:102:0x05f7  */
    /* JADX WARN: Code duplicated, block: B:103:0x063d  */
    /* JADX WARN: Code duplicated, block: B:114:0x0567 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:23:0x010c  */
    /* JADX WARN: Code duplicated, block: B:83:0x0540  */
    /* JADX WARN: Code duplicated, block: B:86:0x0555  */
    /* JADX WARN: Code duplicated, block: B:94:0x0571  */
    /* JADX WARN: Code duplicated, block: B:97:0x058f  */
    /* JADX WARN: Code duplicated, block: B:98:0x0599  */
    /* JADX WARN: Multi-variable type inference failed */
    public final void b() {
        String[] strArr;
        String str;
        String str2;
        gg.a aVar;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        String str11;
        String str12;
        String str13;
        sh.h hVar;
        t0 t0Var;
        sh.h hVar2;
        String[] strArr2;
        Iterator<T> it;
        Object next;
        t0.d dVar;
        String str14;
        gg.a aVar2;
        String str15;
        String strC;
        String str16;
        e eVar = this;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium);
        String[] strArr3 = xa.j.f36808a;
        ah.a.f(6944962117632L, strArr3);
        sh.h hVar3 = new sh.h(string, eVar.f36445b, 4);
        t0 t0Var2 = wh.a.f36431a;
        t0 t0Var3 = wh.a.f36431a;
        if (t0Var3 != null) {
            cc.n nVar = vh.b0.f35783a;
            String strF = vh.k.f();
            ah.a.f(7009386627072L, strArr3);
            String strA = vh.b0.a(strF);
            String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_login);
            ah.a.f(7073811136512L, strArr3);
            sh.h.h(hVar3, a9.b.c(string2, ": ", p0.a.f36524a.c()), null, 2);
            yg.c.f37210d.getClass();
            String strF2 = ah.a.f(yg.c.a.a().f37217b ? 7138235645952L : 7151120547840L, strArr3);
            sh.h.h(hVar3, a9.b.c(strF2, " ", strA), null, 2);
            hVar3.f32809f = ah.a.f(7164005449728L, strArr3);
            s0 s0Var = p0.f36523a;
            int i10 = 9;
            if ((s0Var != null ? s0Var : null).f36533b) {
                if (s0Var == null) {
                    s0Var = null;
                }
                uc.f fVar = s0Var.f36534c;
                int i11 = fVar.f34756a;
                int i12 = fVar.f34757b;
                int i13 = t0Var3.f36541c;
                if (i11 > i13 || i13 > i12) {
                    strArr = strArr3;
                    str = strA;
                    str2 = strF2;
                    aVar = null;
                    str3 = " ";
                } else {
                    String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_toggle_btn_buy_add);
                    ah.a.f(7176890351616L, strArr3);
                    gg.a aVar3 = new gg.a(41);
                    gg.a aVar4 = new gg.a(22);
                    jg.q0 q0Var = new jg.q0(i10, t0Var3, eVar);
                    aVar = null;
                    strArr = strArr3;
                    str3 = " ";
                    str = strA;
                    str2 = strF2;
                    sh.h.d(hVar3, string3, null, null, false, false, aVar3, null, aVar4, null, null, null, false, null, null, false, q0Var, 65374);
                }
            } else {
                strArr = strArr3;
                str = strA;
                str2 = strF2;
                aVar = null;
                str3 = " ";
            }
            int size = t0Var3.f36540b.size() + t0Var3.f36543e;
            int i14 = t0Var3.f36541c;
            String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.unique_devices);
            ah.a.f(7245609828352L, strArr);
            StringBuilder sb2 = new StringBuilder();
            sb2.append(size);
            sb2.append("/");
            sb2.append(i14);
            String str17 = str3;
            sb2.append(str17);
            sb2.append(string4);
            hVar3.i(sb2.toString());
            List<t0.d> list = t0Var3.f36540b;
            int i15 = 3;
            if ((list instanceof Collection) && list.isEmpty()) {
                String str18 = str;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_activate);
                ah.a.f(7314329305088L, strArr);
                String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.current_device);
                ah.a.f(7383048781824L, strArr);
                str6 = " (";
                str4 = "/";
                str5 = ")";
                sh.h.d(hVar3, v8.d(string5, " (", string6, ")"), str18, null, false, false, new gg.a(86), null, null, null, null, null, false, null, null, false, new y2(t0Var3, str18, this, i15), 65500);
                str7 = str18;
            } else {
                Iterator<T> it2 = list.iterator();
                while (true) {
                    if (it2.hasNext()) {
                        String str19 = str;
                        if (kotlin.jvm.internal.l.a(((t0.d) it2.next()).f36551a, str19)) {
                            str4 = "/";
                            str5 = ")";
                            str6 = " (";
                            str7 = str19;
                        } else {
                            str = str19;
                        }
                    } else {
                        String str110 = str;
                        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                        String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_activate);
                        ah.a.f(7314329305088L, strArr);
                        String string8 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.current_device);
                        ah.a.f(7383048781824L, strArr);
                        str6 = " (";
                        str4 = "/";
                        str5 = ")";
                        sh.h.d(hVar3, v8.d(string7, " (", string8, ")"), str110, null, false, false, new gg.a(86), null, null, null, null, null, false, null, null, false, new y2(t0Var3, str110, this, i15), 65500);
                        str7 = str110;
                    }
                }
            }
            for (final t0.d dVar2 : dc.s.p0(dc.s.r0(t0Var3.f36540b, new f()))) {
                final boolean zA = kotlin.jvm.internal.l.a(str7, dVar2.f36551a);
                String strH0 = dc.s.h0(dc.k.v(new String[]{dVar2.f36552b, dVar2.f36551a}), null, null, null, null, 63);
                Activity activity = this.f36444a;
                cc.n nVar2 = ag.g0.f588c;
                String strE = androidx.appcompat.app.s.e("📆 ", ((System.currentTimeMillis() + ag.g0.f586a) - (((long) dVar2.f36553c) * 1000)) / ag.h0.r(1), " days ago");
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String string9 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_source_enabled);
                String[] strArr4 = strArr;
                ah.a.f(7451768258560L, strArr4);
                String strH1 = dc.s.h0(Arrays.asList(strE, string9), ah.a.f(7516192768000L, strArr4), null, null, null, 62);
                if (zA) {
                    String string10 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.current_device);
                    ah.a.f(7529077669888L, strArr4);
                    String str20 = str2;
                    str15 = str17;
                    str16 = str20;
                    strC = a9.b.c(str20, str15, string10);
                } else {
                    str15 = str17;
                    strC = aVar;
                    str16 = str2;
                }
                String strF3 = ah.a.f(7593502179328L, strArr4);
                boolean z10 = m1.f35931a;
                strArr = strArr4;
                str2 = str16;
                sh.h.d(hVar3, strH0, m1.r(dc.k.v(new String[]{strH1, strC}), strF3, m1.c(R.attr.fg_highlight, activity), m1.c(R.attr.bg_light, activity), null, new uc.f(1, 1, 1), 112), null, false, false, new gg.a(zA ? 20 : 87), null, null, null, null, null, false, null, null, false, new pc.a() { // from class: wh.c
                    @Override // pc.a
                    public final Object invoke() {
                        String[] strArr5;
                        e eVar2 = this.f36437a;
                        Activity activity2 = eVar2.f36444a;
                        t0.d dVar3 = dVar2;
                        sh.h hVar4 = new sh.h(dc.s.h0(dc.k.v(new String[]{dVar3.f36552b, dVar3.f36551a}), null, null, null, null, 63), (pc.a) null, 6);
                        hVar4.f32805b = true;
                        hVar4.f32815m = eVar2.new c();
                        boolean z11 = zA;
                        String[] strArr6 = xa.j.f36808a;
                        if (z11) {
                            studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                            String string11 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename);
                            ah.a.f(8813272891392L, strArr6);
                            strArr5 = strArr6;
                            sh.h.d(hVar4, string11, null, null, false, false, null, 1108, null, null, null, null, false, null, null, false, eVar2.new d(dVar3), 65470);
                        } else {
                            strArr5 = strArr6;
                        }
                        studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                        String string12 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc);
                        ah.a.f(8881992368128L, strArr5);
                        sh.h.d(hVar4, string12, null, null, false, false, null, 2533, null, null, null, null, false, null, null, false, new e.C0386e(eVar2, dVar3), 65470);
                        hVar4.g(activity2);
                        return cc.r.f5602a;
                    }
                }, 65500);
                str17 = str15;
                str7 = str7;
                this = this;
            }
            String str21 = str7;
            String[] strArr5 = strArr;
            studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
            String string11 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider);
            ah.a.f(7812545511424L, strArr5);
            int size2 = t0Var3.f36545g.size();
            int i16 = t0Var3.f36541c;
            StringBuilder sb3 = new StringBuilder("☁ ");
            sb3.append(string11);
            String str22 = str6;
            sb3.append(str22);
            sb3.append(size2);
            String str23 = str4;
            sb3.append(str23);
            sb3.append(i16);
            String str24 = str5;
            sb3.append(str24);
            hVar3.i(sb3.toString());
            og.a0 a0Var = og.a0.f29882a;
            Object obj = og.a0.f29883b;
            if (((Collection) obj).isEmpty() || t0Var3.f36545g.size() >= t0Var3.f36541c) {
                str8 = str22;
                str9 = str23;
                str10 = "📆 ";
                str11 = str24;
            } else {
                String string12 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_add_provider);
                ah.a.f(7881264988160L, strArr5);
                str8 = str22;
                str10 = "📆 ";
                str11 = str24;
                str9 = str23;
                sh.h.d(hVar3, string12, null, null, false, false, null, 358, new gg.a(22), null, null, null, false, null, null, false, new d1(this, obj, t0Var3, 7), 65342);
            }
            List<t0.b> list2 = t0Var3.f36545g;
            final fh.a0 a0Var2 = new fh.a0(3);
            for (t0.b bVar6 : dc.s.r0(list2, new Comparator() { // from class: wh.d
                @Override // java.util.Comparator
                public final int compare(Object obj2, Object obj3) {
                    return ((Number) a0Var2.invoke(obj2, obj3)).intValue();
                }
            })) {
                sh.h.d(hVar3, bVar6.f36549a, null, null, false, false, null, 353, null, null, null, null, false, null, null, false, new ah.v(9, this, bVar6), 65470);
            }
            List list3 = t0Var3.f36546h;
            int i17 = t0Var3.f36541c;
            if (list3 == null) {
                list3 = dc.u.f21755a;
            }
            List list4 = list3;
            studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
            String string13 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_section_backup);
            ah.a.f(7949984464896L, strArr5);
            hVar3.i("💾 " + string13 + str8 + list4.size() + str9 + i17 + str11);
            if (list4.size() >= i17) {
                List list5 = list4;
                if (!(list5 instanceof Collection) || !list5.isEmpty()) {
                    Iterator it3 = list5.iterator();
                    while (true) {
                        if (it3.hasNext()) {
                            str12 = str21;
                            if (!kotlin.jvm.internal.l.a(((t0.a) it3.next()).f36547a, str12)) {
                                str21 = str12;
                            }
                        }
                    }
                }
                str13 = str21;
                hVar = hVar3;
                for (t0.a aVar5 : dc.s.r0(list4, new oh.t(2))) {
                    it = t0Var3.f36540b.iterator();
                    do {
                        if (it.hasNext()) {
                            next = aVar;
                            break;
                        }
                        next = it.next();
                    } while (!kotlin.jvm.internal.l.a(((t0.d) next).f36551a, aVar5.f36547a));
                    dVar = (t0.d) next;
                    if (dVar != null || (str14 = dVar.f36552b) == null) {
                        str14 = aVar5.f36547a;
                    }
                    String strB = j1.b(aVar5.f36548b * 1000);
                    String str25 = str10;
                    String strE2 = androidx.appcompat.widget.y.e(str25, strB);
                    if (kotlin.jvm.internal.l.a(aVar5.f36547a, str13)) {
                        aVar2 = new gg.a(67);
                    } else {
                        aVar2 = aVar;
                    }
                    String str26 = str13;
                    oh.h hVar4 = new oh.h(this, str14, strB, aVar5, 2);
                    String str27 = str14;
                    sh.h hVar5 = hVar;
                    str10 = str25;
                    sh.h.d(hVar5, str27, strE2, null, false, false, null, 215, aVar2, null, null, null, false, null, null, false, hVar4, 65340);
                    hVar = hVar5;
                    str13 = str26;
                    t0Var3 = t0Var3;
                }
                t0Var = t0Var3;
                hVar2 = hVar;
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String string14 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
                ah.a.f(7606387081216L, strArr5);
                hVar2.i(string14);
                if (t0Var.f36542d) {
                    strArr2 = strArr5;
                } else {
                    String string15 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_password);
                    ah.a.f(7675106557952L, strArr5);
                    strArr2 = strArr5;
                    sh.h.d(hVar2, string15, null, null, false, false, new gg.a(42), null, new gg.a(24), null, null, null, false, null, null, false, new dh.h(this, 17), 65374);
                    hVar2 = hVar2;
                }
                String string16 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.logout);
                ah.a.f(7743826034688L, strArr2);
                sh.h hVar6 = hVar2;
                sh.h.d(hVar6, string16, null, null, false, false, new gg.a(84), null, null, null, null, null, false, null, null, false, new dh.i(this, 14), 65502);
                hVar3 = hVar6;
                eVar = this;
            } else {
                str12 = str21;
            }
            studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
            String string17 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_data);
            ah.a.f(8018703941632L, strArr5);
            str13 = str12;
            sh.h.d(hVar3, string17, null, null, false, false, null, 216, null, null, null, null, false, null, null, false, new og.h0(13, str12, this), 65470);
            hVar = hVar3;
            while (r18.hasNext()) {
                it = t0Var3.f36540b.iterator();
                do {
                    if (it.hasNext()) {
                        next = aVar;
                        break;
                    }
                    next = it.next();
                } while (!kotlin.jvm.internal.l.a(((t0.d) next).f36551a, aVar5.f36547a));
                dVar = (t0.d) next;
                if (dVar != null) {
                    str14 = aVar5.f36547a;
                } else {
                    str14 = aVar5.f36547a;
                }
                String strB2 = j1.b(aVar5.f36548b * 1000);
                String str28 = str10;
                String strE3 = androidx.appcompat.widget.y.e(str28, strB2);
                if (kotlin.jvm.internal.l.a(aVar5.f36547a, str13)) {
                    aVar2 = new gg.a(67);
                } else {
                    aVar2 = aVar;
                }
                String str29 = str13;
                oh.h hVar7 = new oh.h(this, str14, strB2, aVar5, 2);
                String str210 = str14;
                sh.h hVar8 = hVar;
                str10 = str28;
                sh.h.d(hVar8, str210, strE3, null, false, false, null, 215, aVar2, null, null, null, false, null, null, false, hVar7, 65340);
                hVar = hVar8;
                str13 = str29;
                t0Var3 = t0Var3;
            }
            t0Var = t0Var3;
            hVar2 = hVar;
            studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
            String string18 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            ah.a.f(7606387081216L, strArr5);
            hVar2.i(string18);
            if (t0Var.f36542d) {
                String string19 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_password);
                ah.a.f(7675106557952L, strArr5);
                strArr2 = strArr5;
                sh.h.d(hVar2, string19, null, null, false, false, new gg.a(42), null, new gg.a(24), null, null, null, false, null, null, false, new dh.h(this, 17), 65374);
                hVar2 = hVar2;
            } else {
                strArr2 = strArr5;
            }
            String string110 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.logout);
            ah.a.f(7743826034688L, strArr2);
            sh.h hVar9 = hVar2;
            sh.h.d(hVar9, string110, null, null, false, false, new gg.a(84), null, null, null, null, null, false, null, null, false, new dh.i(this, 14), 65502);
            hVar3 = hVar9;
            eVar = this;
        }
        hVar3.g(eVar.f36444a);
    }
}
