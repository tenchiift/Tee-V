package mg;

import ag.a0;
import ag.g0;
import ah.a1;
import ah.c0;
import ah.d0;
import ah.e2;
import ah.f0;
import ah.k4;
import ah.l5;
import ah.r2;
import ah.u1;
import ah.v2;
import ah.y0;
import ah.z4;
import android.app.Activity;
import android.os.Handler;
import java.io.IOException;
import java.util.Locale;
import kg.b0;
import kotlin.jvm.internal.w;
import sh.a3;
import sh.b2;
import sh.x;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f28375a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f28376b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f28377c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f28378d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final pc.a<cc.r> f28379e;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f28381b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f28382c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f28383d;

        public a(Activity activity, String str, String str2) {
            this.f28381b = activity;
            this.f28382c = str;
            this.f28383d = str2;
        }

        @Override // java.lang.Runnable
        public final void run() {
            String str = this.f28383d;
            String str2 = this.f28382c;
            Activity activity = this.f28381b;
            h hVar = h.this;
            try {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar2 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.restore_state), hVar.f28379e, 4);
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted), null, null, false, false, new gg.a(53), null, null, null, null, null, false, null, null, false, hVar.new b(activity, str2, str), 65502);
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider), null, null, false, false, new gg.a(25), null, null, null, null, null, false, null, null, false, hVar.new c(activity, str2, str), 65502);
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider) + " (" + studio.scillarium.ottnavigator.b.a.a().getString(R.string.merge_data) + ")", null, null, false, false, new gg.a(83), null, null, null, null, null, false, null, null, false, hVar.new d(activity, str2, str), 65502);
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings), null, null, false, false, new gg.a(72), null, null, null, null, null, false, null, null, false, hVar.new e(activity, str2, str), 65502);
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_act_prop_channel), null, null, false, false, new gg.a(73), null, null, null, null, null, false, null, null, false, hVar.new f(activity, str2, str), 65502);
                hVar2.g(activity);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class b implements pc.a<cc.r> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f28385b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f28386c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f28387d;

        public b(Activity activity, String str, String str2) {
            this.f28385b = activity;
            this.f28386c = str;
            this.f28387d = str2;
        }

        @Override // pc.a
        public final Object invoke() {
            o oVar = new o(120);
            h.a(this.f28385b, this.f28386c, this.f28387d, h.this, oVar);
            return cc.r.f5602a;
        }
    }

    public static final class c implements pc.a<cc.r> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f28389b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f28390c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f28391d;

        public c(Activity activity, String str, String str2) {
            this.f28389b = activity;
            this.f28390c = str;
            this.f28391d = str2;
        }

        @Override // pc.a
        public final Object invoke() {
            o oVar = new o(126);
            h.a(this.f28389b, this.f28390c, this.f28391d, h.this, oVar);
            return cc.r.f5602a;
        }
    }

    public static final class d implements pc.a<cc.r> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f28393b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f28394c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f28395d;

        public d(Activity activity, String str, String str2) {
            this.f28393b = activity;
            this.f28394c = str;
            this.f28395d = str2;
        }

        @Override // pc.a
        public final Object invoke() {
            o oVar = new o(118);
            h.a(this.f28393b, this.f28394c, this.f28395d, h.this, oVar);
            return cc.r.f5602a;
        }
    }

    public static final class e implements pc.a<cc.r> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f28397b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f28398c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f28399d;

        public e(Activity activity, String str, String str2) {
            this.f28397b = activity;
            this.f28398c = str;
            this.f28399d = str2;
        }

        @Override // pc.a
        public final Object invoke() {
            o oVar = new o(125);
            h.a(this.f28397b, this.f28398c, this.f28399d, h.this, oVar);
            return cc.r.f5602a;
        }
    }

    public static final class f implements pc.a<cc.r> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f28401b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f28402c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f28403d;

        public f(Activity activity, String str, String str2) {
            this.f28401b = activity;
            this.f28402c = str;
            this.f28403d = str2;
        }

        @Override // pc.a
        public final Object invoke() {
            o oVar = new o(123);
            h.a(this.f28401b, this.f28402c, this.f28403d, h.this, oVar);
            return cc.r.f5602a;
        }
    }

    public static final class g implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ x f28404a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ String f28405b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Activity f28406c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ h f28407d;

        public g(x xVar, String str, Activity activity, h hVar) {
            this.f28404a = xVar;
            this.f28405b = str;
            this.f28406c = activity;
            this.f28407d = hVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f28404a.b();
                String str = this.f28405b;
                Activity activity = this.f28406c;
                if (str == null) {
                    boolean z10 = m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred), null);
                    return;
                }
                h hVar = this.f28407d;
                if (hVar.f28376b) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    new b2(studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_info), str, true).m(activity);
                } else if (hVar.f28377c && str.equals("200")) {
                    boolean z11 = m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.action_complete), null);
                } else {
                    boolean z12 = m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred), null);
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public h(Activity activity, String str, pc.a aVar, int i10) {
        boolean z10 = (i10 & 2) == 0;
        boolean z11 = (i10 & 4) == 0;
        str = (i10 & 8) != 0 ? null : str;
        aVar = (i10 & 16) != 0 ? null : aVar;
        this.f28375a = activity;
        this.f28376b = z10;
        this.f28377c = z11;
        this.f28378d = str;
        this.f28379e = aVar;
    }

    public static final void a(final Activity activity, final String str, final String str2, final h hVar, final o oVar) {
        hVar.getClass();
        final z4 z4Var = new z4(2, oVar, activity);
        e2.f(e2.f761a, new pc.a() { // from class: mg.g
            @Override // pc.a
            public final Object invoke() throws IOException {
                int i10;
                r rVar = new r();
                String str3 = str;
                o oVar2 = oVar;
                String str4 = str2;
                int iB = rVar.b(str3, oVar2, str4);
                if (iB != 0) {
                    Activity activity2 = activity;
                    if (iB != 2) {
                        if (iB != 3) {
                            boolean z10 = m1.f35931a;
                            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                            i10 = R.string.error_occurred;
                        } else {
                            boolean z11 = m1.f35931a;
                            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                            i10 = R.string.password_does_not_match;
                        }
                        a3.c.e(i10, activity2, null);
                    } else {
                        cc.n nVar = g0.f588c;
                        Integer num = -1;
                        long jLongValue = num.longValue();
                        m mVar = new m(activity2, str3, str4, hVar, oVar2);
                        if (jLongValue <= 0) {
                            ((Handler) g0.f588c.getValue()).post(mVar);
                        } else {
                            ((Handler) g0.f588c.getValue()).postDelayed(mVar, jLongValue);
                        }
                    }
                } else {
                    z4Var.invoke();
                }
                return cc.r.f5602a;
            }
        });
    }

    public final void b(Activity activity, n nVar) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        Integer num = 10;
        sh.h.a.a(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ask_add_pwd_to_protect_data), null, null, new a0((long) (num.doubleValue() * 1000)), new b0(this, activity, nVar, 2), new lh.u(activity, this, nVar, 1), 12);
    }

    public final void c(Activity activity, String str, String str2, x xVar) {
        xVar.b();
        if (str2 == null) {
            boolean z10 = m1.f35931a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            a3.c.e(R.string.error_occurred, activity, null);
            return;
        }
        cc.n nVar = g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        a aVar = new a(activity, str2, str);
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(aVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
        }
    }

    public final void d(Activity activity, String str, x xVar) {
        cc.n nVar = g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        g gVar = new g(xVar, str, activity, this);
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(gVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(gVar, jLongValue);
        }
    }

    public final void e() {
        String string;
        if (this.f28376b) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_section_backup);
        } else {
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_url);
        }
        new a3(string, false, null, 6).q(this.f28375a, null, new jh.e(this, 1));
    }

    public final void f(final boolean z10) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_data);
        if (string.length() > 0) {
            StringBuilder sb2 = new StringBuilder();
            char cCharAt = string.charAt(0);
            string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
        }
        sh.h hVar = new sh.h(string, new u1(this, 6), 4);
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted);
        if (string2.length() > 0) {
            StringBuilder sb3 = new StringBuilder();
            char cCharAt2 = string2.charAt(0);
            string2 = a0.g.e(sb3, Character.isLowerCase(cCharAt2) ? a4.c.q(cCharAt2, Locale.getDefault()) : String.valueOf(cCharAt2), string2, 1);
        }
        sh.h.d(hVar, string2, null, null, false, false, new gg.a(53), null, null, null, null, null, false, null, null, false, new y0(this, 7), 65502);
        String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider_all);
        if (string3.length() > 0) {
            StringBuilder sb4 = new StringBuilder();
            char cCharAt3 = string3.charAt(0);
            string3 = a0.g.e(sb4, Character.isLowerCase(cCharAt3) ? a4.c.q(cCharAt3, Locale.getDefault()) : String.valueOf(cCharAt3), string3, 1);
        }
        sh.h.d(hVar, string3, null, null, false, false, new gg.a(52), null, null, null, null, null, false, null, null, false, new l5(this, 7), 65502);
        String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
        if (string4.length() > 0) {
            StringBuilder sb5 = new StringBuilder();
            char cCharAt4 = string4.charAt(0);
            string4 = a0.g.e(sb5, Character.isLowerCase(cCharAt4) ? a4.c.q(cCharAt4, Locale.getDefault()) : String.valueOf(cCharAt4), string4, 1);
        }
        sh.h.d(hVar, string4, null, null, false, false, new gg.a(75), null, null, null, null, null, false, null, null, false, new a1(this, 7), 65502);
        String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
        if (string5.length() > 0) {
            StringBuilder sb6 = new StringBuilder();
            char cCharAt5 = string5.charAt(0);
            string5 = a0.g.e(sb6, Character.isLowerCase(cCharAt5) ? a4.c.q(cCharAt5, Locale.getDefault()) : String.valueOf(cCharAt5), string5, 1);
        }
        sh.h.d(hVar, a9.b.c(string5, " + ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_act_prop_channel)), null, null, false, false, new gg.a(75), null, null, null, null, null, false, null, null, false, new r2(this, 5), 65502);
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider_multiple), null, null, false, false, new gg.a(73), null, null, null, null, null, false, null, null, false, new pc.a() { // from class: mg.f
            @Override // pc.a
            public final Object invoke() {
                final h hVar2 = this.f28367a;
                final boolean z11 = z10;
                final Activity activity = hVar2.f28375a;
                final w wVar = new w();
                final w wVar2 = new w();
                final w wVar3 = new w();
                final w wVar4 = new w();
                final w wVar5 = new w();
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                int i10 = 4;
                sh.h hVar3 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_data), new pc.a() { // from class: mg.a
                    @Override // pc.a
                    public final Object invoke() {
                        hVar2.f(z11);
                        return cc.r.f5602a;
                    }
                }, 4);
                String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider);
                if (string6.length() > 0) {
                    StringBuilder sb7 = new StringBuilder();
                    char cCharAt6 = string6.charAt(0);
                    string6 = a0.g.e(sb7, Character.isLowerCase(cCharAt6) ? a4.c.q(cCharAt6, Locale.getDefault()) : String.valueOf(cCharAt6), string6, 1);
                }
                int i11 = 0;
                sh.h.d(hVar3, string6, null, new jg.w(wVar, 2), false, false, null, null, null, null, null, Boolean.valueOf(wVar.f27027a), false, null, null, false, new r2(wVar, i10), 64506);
                String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
                if (string7.length() > 0) {
                    StringBuilder sb8 = new StringBuilder();
                    char cCharAt7 = string7.charAt(0);
                    string7 = a0.g.e(sb8, Character.isLowerCase(cCharAt7) ? a4.c.q(cCharAt7, Locale.getDefault()) : String.valueOf(cCharAt7), string7, 1);
                }
                sh.h.d(hVar3, string7, null, new c0(wVar2, 3), false, false, null, null, null, null, null, Boolean.valueOf(wVar2.f27027a), false, null, null, false, new d0(wVar2, 5), 64506);
                String string8 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_act_prop_channel);
                if (string8.length() > 0) {
                    StringBuilder sb9 = new StringBuilder();
                    char cCharAt8 = string8.charAt(0);
                    string8 = a0.g.e(sb9, Character.isLowerCase(cCharAt8) ? a4.c.q(cCharAt8, Locale.getDefault()) : String.valueOf(cCharAt8), string8, 1);
                }
                sh.h.d(hVar3, string8, null, new gh.h(wVar3, 6), false, false, null, null, null, null, null, Boolean.valueOf(wVar3.f27027a), false, null, null, false, new f0(wVar3, 8), 64506);
                if ((jg.a.f25653b & 128) == 128) {
                    String string9 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library);
                    if (string9.length() > 0) {
                        StringBuilder sb10 = new StringBuilder();
                        char cCharAt9 = string9.charAt(0);
                        string9 = a0.g.e(sb10, Character.isLowerCase(cCharAt9) ? a4.c.q(cCharAt9, Locale.getDefault()) : String.valueOf(cCharAt9), string9, 1);
                    }
                    sh.h.d(hVar3, string9, null, new k4(wVar4, 4), false, false, null, null, null, null, null, Boolean.valueOf(wVar4.f27027a), false, null, null, false, new v2(wVar4, 6), 64506);
                }
                if (z11) {
                    sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_delete_backup_after_restore), null, new c(wVar5, i11), false, false, null, null, null, null, null, Boolean.valueOf(wVar5.f27027a), false, null, null, false, new y0(wVar5, 6), 64506);
                }
                String string10 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider_select_apply);
                if (string10.length() > 0) {
                    StringBuilder sb11 = new StringBuilder();
                    char cCharAt10 = string10.charAt(0);
                    string10 = a0.g.e(sb11, Character.isLowerCase(cCharAt10) ? a4.c.q(cCharAt10, Locale.getDefault()) : String.valueOf(cCharAt10), string10, 1);
                }
                sh.h.d(hVar3, string10, null, null, false, false, new gg.a(75), null, null, null, null, null, false, null, null, false, new pc.a() { // from class: mg.b
                    @Override // pc.a
                    public final Object invoke() {
                        hVar2.b(activity, new n(wVar.f27027a, wVar4.f27027a, wVar2.f27027a, wVar3.f27027a, wVar5.f27027a, 16));
                        return cc.r.f5602a;
                    }
                }, 65502);
                hVar3.g(activity);
                return cc.r.f5602a;
            }
        }, 65502);
        hVar.g(this.f28375a);
    }
}
