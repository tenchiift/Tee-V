package ah;

import android.app.Activity;
import android.os.Handler;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class x3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static cc.n f1092a = new cc.n(new ag.d0(1));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final cc.n f1093b = new cc.n(new x1(1));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static cc.n f1094c = new cc.n(new s3(0));

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final cc.n f1095d = new cc.n(new e(4));

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static long f1096e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static long f1097f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static boolean f1098g;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ pc.a f1099a;

        public a(pc.a aVar) {
            this.f1099a = aVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f1099a.invoke();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f1100a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f1101b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ pc.a f1102c;

        public b(int i10, Activity activity, pc.a aVar) {
            this.f1100a = activity;
            this.f1101b = i10;
            this.f1102c = aVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                cc.n nVar = x3.f1092a;
                x3.g(this.f1101b + 1, this.f1100a, this.f1102c);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f1103a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f1104b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ pc.a f1105c;

        public c(int i10, Activity activity, pc.a aVar) {
            this.f1103a = activity;
            this.f1104b = i10;
            this.f1105c = aVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                cc.n nVar = x3.f1092a;
                x3.h(this.f1104b + 1, this.f1103a, this.f1105c);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static boolean a() {
        return (b() && !f1098g && kg.g3.f26690i3.l(true)) ? false : true;
    }

    public static boolean b() {
        return !kg.g3.W.r();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static boolean c(int i10) {
        cc.j jVar = i10 == 1 ? new cc.j(f1094c.getValue(), (String) f1095d.getValue()) : new cc.j(f1092a.getValue(), (String) f1093b.getValue());
        String str = (String) jVar.f5588a;
        String str2 = (String) jVar.f5589b;
        if (ag.h0.E(str) == null || kotlin.jvm.internal.l.a(str, str2)) {
            return false;
        }
        long j = i10 == 1 ? f1097f : f1096e;
        cc.n nVar = ag.g0.f588c;
        return ag.h0.t(Integer.valueOf((int) kg.g3.X.t(true))) + j < System.currentTimeMillis() + ag.g0.f586a;
    }

    public static void d(Activity activity, final int i10, final boolean z10, final pc.a aVar) {
        final String str = i10 == 1 ? (String) f1094c.getValue() : (String) f1092a.getValue();
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        new sh.e0(studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_restricted_unlock), new pc.l() { // from class: ah.t3
            @Override // pc.l
            public final Object invoke(Object obj) {
                boolean z11;
                if (kotlin.jvm.internal.l.a((String) obj, str)) {
                    if (z10) {
                        if (i10 == 1) {
                            cc.n nVar = ag.g0.f588c;
                            x3.f1097f = System.currentTimeMillis() + ag.g0.f586a;
                        } else {
                            cc.n nVar2 = ag.g0.f588c;
                            x3.f1096e = System.currentTimeMillis() + ag.g0.f586a;
                        }
                    }
                    cc.n nVar3 = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    x3.a aVar2 = new x3.a(aVar);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(aVar2);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar2, jLongValue);
                    }
                    z11 = true;
                } else {
                    z11 = false;
                }
                return Boolean.valueOf(z11);
            }
        }).m(activity);
    }

    public static void e(int i10, Activity activity, pc.a aVar) {
        if (c(i10)) {
            d(activity, i10, true, new u3(aVar, 0));
        } else {
            aVar.invoke();
        }
    }

    public static void f(Activity activity, pc.a aVar) {
        if (c(2) && kg.g3.f26695j3.l(true)) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l()) {
                d(activity, 2, true, new v3(aVar, 0));
                return;
            }
        }
        aVar.invoke();
    }

    public static void g(final int i10, final Activity activity, final pc.a aVar) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.a3 a3Var = new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_set_restricted_code), true, null, 12);
        sh.a3.p(a3Var, (CharSequence) f1092a.getValue(), 2);
        a3Var.q(activity, null, new pc.l() { // from class: ah.q3
            @Override // pc.l
            public final Object invoke(Object obj) {
                String str = (String) obj;
                int length = str.length();
                pc.a aVar2 = aVar;
                if (length == 4 && androidx.lifecycle.s.l(str)) {
                    kg.g3.a.c(kg.g3.f26686i, kg.g3.W, str);
                    x3.f1092a = new cc.n(new m2(str, 0));
                    cc.n nVar = x3.f1092a;
                    x3.f1096e = 0L;
                    x3.f1097f = 0L;
                    if (aVar2 != null) {
                        aVar2.invoke();
                    }
                    return cc.r.f5602a;
                }
                boolean z10 = vh.m1.f35931a;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String strF = androidx.appcompat.app.s.f(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_set_restricted_code), ": ", str, ": ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred));
                Activity activity2 = activity;
                vh.m1.B(activity2, strF, null);
                int i11 = i10;
                if (1 <= i11 && i11 < 3) {
                    cc.n nVar2 = ag.g0.f588c;
                    long j = (long) (1.5d * 1000);
                    x3.b bVar3 = new x3.b(i11, activity2, aVar2);
                    if (j <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(bVar3);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar3, j);
                    }
                }
                return cc.r.f5602a;
            }
        });
    }

    public static void h(final int i10, final Activity activity, final pc.a aVar) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.a3 a3Var = new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_set_content_restricted_code), true, null, 12);
        sh.a3.p(a3Var, (CharSequence) f1094c.getValue(), 2);
        a3Var.q(activity, null, new pc.l() { // from class: ah.r3
            @Override // pc.l
            public final Object invoke(Object obj) {
                String str = (String) obj;
                int length = str.length();
                pc.a aVar2 = aVar;
                if (length == 4 && androidx.lifecycle.s.l(str)) {
                    kg.g3.a.c(kg.g3.f26686i, kg.g3.Z, str);
                    x3.f1094c = new cc.n(new m2(str, 0));
                    x3.f1097f = 0L;
                    if (aVar2 != null) {
                        aVar2.invoke();
                    }
                    return cc.r.f5602a;
                }
                boolean z10 = vh.m1.f35931a;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String strF = androidx.appcompat.app.s.f(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_set_content_restricted_code), ": ", str, ": ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred));
                Activity activity2 = activity;
                vh.m1.B(activity2, strF, null);
                int i11 = i10;
                if (1 <= i11 && i11 < 3) {
                    cc.n nVar = ag.g0.f588c;
                    long j = (long) (1.5d * 1000);
                    x3.c cVar = new x3.c(i11, activity2, aVar2);
                    if (j <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(cVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar, j);
                    }
                }
                return cc.r.f5602a;
            }
        });
    }
}
