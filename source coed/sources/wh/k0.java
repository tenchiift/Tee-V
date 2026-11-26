package wh;

import ah.a1;
import ah.q1;
import ah.v2;
import ah.y0;
import android.app.Activity;
import android.os.Handler;
import java.util.ArrayList;
import oh.d1;
import sh.a3;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class k0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f36490a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.a<cc.r> f36491b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final wh.e.a f36492c;

    public static final class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                k0.this.f36492c.invoke();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            k0 k0Var = k0.this;
            try {
                boolean z10 = m1.f35931a;
                m1.B(k0Var.f36490a, ah.a.f(9740985827328L, xa.j.f36808a), null);
                k0Var.b();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class c implements Runnable {
        public c() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                k0.this.f36492c.invoke();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ String f36497b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f36498c;

        public d(String str, String str2) {
            this.f36497b = str;
            this.f36498c = str2;
        }

        @Override // java.lang.Runnable
        public final void run() {
            k0 k0Var = k0.this;
            try {
                boolean z10 = m1.f35931a;
                Activity activity = k0Var.f36490a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.login_or_password_incorrect);
                String[] strArr = xa.j.f36808a;
                ah.a.f(6519760355328L, strArr);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_is_case_sensitive);
                ah.a.f(6588479832064L, strArr);
                m1.B(activity, string + " (" + string2 + ")", null);
                k0Var.a(this.f36497b, this.f36498c, null, false);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class e implements Runnable {
        public e() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                k0.this.f36492c.invoke();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class f implements Runnable {
        public f() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            k0 k0Var = k0.this;
            try {
                boolean z10 = m1.f35931a;
                Activity activity = k0Var.f36490a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.login_or_password_incorrect);
                String[] strArr = xa.j.f36808a;
                ah.a.f(6764573491200L, strArr);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_is_case_sensitive);
                ah.a.f(6833292967936L, strArr);
                m1.B(activity, string + " (" + string2 + ")", null);
                k0Var.b();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public k0(Activity activity, pc.a aVar, wh.e.a aVar2) {
        String[] strArr = xa.j.f36808a;
        ah.a.f(4909147619328L, strArr);
        ah.a.f(4926327488512L, strArr);
        this.f36490a = activity;
        this.f36491b = aVar;
        this.f36492c = aVar2;
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        l0 l0Var = new l0(this);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(l0Var);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(l0Var, jLongValue);
        }
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0138  */
    public final void a(final String str, final String str2, final String str3, final boolean z10) {
        String string;
        String strC;
        String str4;
        String string2;
        String[] strArr = xa.j.f36808a;
        if (z10) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_register);
            ah.a.f(5467493367808L, strArr);
        } else {
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_login);
            ah.a.f(5536212844544L, strArr);
        }
        String str5 = string;
        sh.h hVar = new sh.h(str5, new ah.d0(this, 17), 4);
        s0 s0Var = p0.f36523a;
        String strH0 = null;
        if (s0Var == null) {
            s0Var = null;
        }
        if (!s0Var.f36532a) {
            strC = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_login);
            ah.a.f(5604932321280L, strArr);
        } else if (z10) {
            strC = studio.scillarium.ottnavigator.b.a.a().getString(R.string.email_address);
            ah.a.f(5673651798016L, strArr);
        } else {
            String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.email_address);
            ah.a.f(5742371274752L, strArr);
            String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_login);
            ah.a.f(5811090751488L, strArr);
            strC = a9.b.c(string3, " / ", string4);
        }
        final String str6 = strC;
        if (str == null) {
            String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_is_case_sensitive);
            ah.a.f(5879810228224L, strArr);
            str4 = string5;
        } else {
            str4 = str;
        }
        sh.h.d(hVar, str6, str4, null, false, false, null, null, null, null, null, null, false, null, null, false, new pc.a() { // from class: wh.i0
            @Override // pc.a
            public final Object invoke() {
                a3 a3Var = new a3(str6, false, null, 14);
                a3.p(a3Var, str, 2);
                final k0 k0Var = this;
                Activity activity = k0Var.f36490a;
                q1 q1Var = new q1(k0Var, 11);
                final boolean z11 = z10;
                final String str7 = str2;
                final String str8 = str3;
                a3Var.q(activity, q1Var, new pc.l() { // from class: wh.h0
                    @Override // pc.l
                    public final Object invoke(Object obj) {
                        ah.a.f(6158983102464L, xa.j.f36808a);
                        k0Var.a((String) obj, str7, str8, z11);
                        return cc.r.f5602a;
                    }
                });
                return cc.r.f5602a;
            }
        }, 65532);
        String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password);
        ah.a.f(5948529704960L, strArr);
        if (str2 != null) {
            ArrayList arrayList = new ArrayList(str2.length());
            for (int i10 = 0; i10 < str2.length(); i10++) {
                str2.charAt(i10);
                arrayList.add('*');
            }
            string2 = dc.s.h0(arrayList, ah.a.f(6012954214400L, strArr), null, null, null, 62);
            if (string2 == null) {
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_is_case_sensitive);
                ah.a.f(6021544148992L, strArr);
            }
        } else {
            studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
            string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_is_case_sensitive);
            ah.a.f(6021544148992L, strArr);
        }
        sh.h.d(hVar, string6, string2, null, false, false, null, null, null, null, null, null, false, null, null, false, new nh.r(this, z10, str, str3), 65532);
        if (z10) {
            studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
            String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password);
            ah.a.f(6090263625728L, strArr);
            if (str3 != null) {
                ArrayList arrayList2 = new ArrayList(str3.length());
                for (int i11 = 0; i11 < str3.length(); i11++) {
                    str3.charAt(i11);
                    arrayList2.add('*');
                }
                strH0 = dc.s.h0(arrayList2, ah.a.f(6154688135168L, strArr), null, null, null, 62);
            }
            sh.h.d(hVar, string7, strH0, null, false, false, null, null, null, null, null, null, false, null, null, false, new jh.u(this, str, str2, 5), 65532);
        }
        final String strE = ag.h0.E(str);
        final String strE2 = ag.h0.E(str2);
        final String strE3 = ag.h0.E(str3);
        Activity activity = this.f36490a;
        if (strE != null && strE2 != null && (strE3 != null || !z10)) {
            boolean z11 = m1.f35931a;
            sh.h.d(hVar, m1.r(dc.k.v(new String[]{str5, strE}), " ", m1.c(R.attr.fg_highlight, activity), m1.c(R.attr.bg_light, activity), null, new uc.f(1, 1, 1), 112), null, null, false, false, new gg.a(82), null, null, null, null, null, false, null, null, false, new pc.a() { // from class: wh.j0
                @Override // pc.a
                public final Object invoke() {
                    boolean z12 = z10;
                    String str7 = strE2;
                    String str8 = strE3;
                    k0 k0Var = this;
                    String str9 = strE;
                    String[] strArr2 = xa.j.f36808a;
                    if (!z12) {
                        a.b(str9, str7, new m0(str9, str7, new dh.i(k0Var, 15), new d1(k0Var, str9, str7, 8)));
                    } else {
                        if (!str7.equals(str8)) {
                            boolean z13 = m1.f35931a;
                            Activity activity2 = k0Var.f36490a;
                            studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                            String string8 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password_does_not_match);
                            ah.a.f(6339371728896L, strArr2);
                            m1.B(activity2, string8, null);
                            k0Var.a(str9, str7, str8, true);
                            return cc.r.f5602a;
                        }
                        jh.x xVar = new jh.x(str9, str7, k0Var, 2);
                        t0 t0Var = a.f36431a;
                        ah.b0 b0Var = new ah.b0(xVar, 9);
                        ah.a.f(1726576852992L, strArr2);
                        ah.a.f(1752346656768L, strArr2);
                        ah.a.f(1791001362432L, strArr2);
                        ag.g0.d(new d1(str9, str7, b0Var, 5));
                    }
                    return cc.r.f5602a;
                }
            }, 65502);
        }
        hVar.g(activity);
    }

    public final void b() {
        s0 s0Var;
        String[] strArr;
        Activity activity;
        int i10;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_login);
        String[] strArr2 = xa.j.f36808a;
        ah.a.f(4977867096064L, strArr2);
        sh.h hVar = new sh.h(string, this.f36491b, 4);
        s0 s0Var2 = p0.f36523a;
        if (s0Var2 == null) {
            s0Var2 = null;
        }
        if (s0Var2.f36532a) {
            og.a0 a0Var = og.a0.f29882a;
            if (!og.a0.e()) {
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider_select_type_intro1);
                ah.a.f(5046586572800L, strArr2);
                sh.h.h(hVar, string2, null, 2);
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider_select_type_intro2);
                ah.a.f(5115306049536L, strArr2);
                sh.h.h(hVar, string3, null, 2);
                hVar.f32809f = ah.a.f(5179730558976L, strArr2);
            }
        }
        String strC = p0.a.f36524a.c();
        int i11 = 15;
        Activity activity2 = this.f36490a;
        if (strC != null) {
            String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_login);
            ah.a.f(5192615460864L, strArr2);
            boolean z10 = m1.f35931a;
            CharSequence charSequenceR = m1.r(dc.k.v(new String[]{string4, strC}), " ", m1.c(R.attr.fg_highlight, activity2), m1.c(R.attr.bg_light, activity2), null, new uc.f(1, 1, 1), 112);
            gg.a aVar = new gg.a(82);
            v2 v2Var = new v2(this, i11);
            s0Var = null;
            strArr = strArr2;
            activity = activity2;
            i10 = R.string.btn_login;
            sh.h.d(hVar, charSequenceR, null, null, false, false, aVar, null, null, null, null, null, false, null, null, false, v2Var, 65502);
        } else {
            s0Var = null;
            strArr = strArr2;
            activity = activity2;
            i10 = R.string.btn_login;
        }
        String string5 = studio.scillarium.ottnavigator.b.a.a().getString(i10);
        String[] strArr3 = strArr;
        ah.a.f(5261334937600L, strArr3);
        sh.h.d(hVar, string5, null, null, false, false, new gg.a(83), null, new gg.a(24), null, null, null, false, null, null, false, new y0(this, 16), 65374);
        s0 s0Var3 = p0.f36523a;
        if (s0Var3 == null) {
            s0Var3 = s0Var;
        }
        if (s0Var3.f36532a) {
            String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_register);
            ah.a.f(5330054414336L, strArr3);
            String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_account_for_manage_premium);
            ah.a.f(5398773891072L, strArr3);
            sh.h.d(hVar, string6, string7, null, false, false, new gg.a(81), null, new gg.a(24), null, null, null, false, null, null, false, new a1(this, 15), 65372);
        }
        hVar.g(activity);
    }
}
