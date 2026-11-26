package ah;

import android.app.Activity;
import android.os.Handler;
import studio.scillarium.ottnavigator.MainActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class p0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Boolean f956a;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f957a;

        public a(Activity activity) {
            this.f957a = activity;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                Activity activity = this.f957a;
                if (!(activity instanceof MainActivity)) {
                    activity.finish();
                    return;
                }
                studio.scillarium.ottnavigator.c cVarP = ((MainActivity) activity).p();
                if (cVarP != null) {
                    cVarP.h0();
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static void a(Activity activity) {
        boolean zL;
        Boolean bool = f956a;
        if (bool != null) {
            zL = bool.booleanValue();
        } else {
            zL = kg.g3.f26666e0.l(true);
            f956a = Boolean.valueOf(zL);
        }
        if (zL) {
            kg.g3.a aVar = kg.g3.f26686i;
            kg.g3 g3Var = kg.g3.f26666e0;
            Boolean bool2 = Boolean.FALSE;
            kg.g3.a.c(aVar, g3Var, bool2);
            f956a = bool2;
            cc.n nVar = ag.g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            a aVar2 = new a(activity);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(aVar2);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar2, jLongValue);
            }
        }
    }
}
