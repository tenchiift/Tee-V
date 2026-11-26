package og;

import ah.b5;
import ah.e2;
import android.app.Activity;
import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.os.RemoteException;
import c5.t0;
import c5.u0;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import java.lang.ref.WeakReference;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import kg.g3;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.CastProxy;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static boolean f30032a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static i5.h f30033b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static WeakReference<nh.u> f30034c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static WeakReference<studio.scillarium.ottnavigator.f.a> f30035d;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Context f30036a;

        public a(Context context) {
            this.f30036a = context;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                j7.b bVarC = j7.b.c(this.f30036a);
                try {
                    j.f30032a = true;
                    i5.h hVar = new i5.h(bVarC);
                    hVar.j = new b();
                    j.f30033b = hVar;
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            } catch (Exception unused) {
            }
        }
    }

    public static final class b {
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f30037a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ i5.h f30038b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ nh.u f30039c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f30040d;

        public c(WeakReference weakReference, i5.h hVar, nh.u uVar, String str) {
            this.f30037a = weakReference;
            this.f30038b = hVar;
            this.f30039c = uVar;
            this.f30040d = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            Activity activity;
            try {
                WeakReference weakReference = this.f30037a;
                if (weakReference != null && ((activity = (Activity) weakReference.get()) == null || activity.isFinishing())) {
                    return;
                }
                b0.a("chromecast", "play", LocalChannelInfo.KEY_CHANNEL);
                i5.h hVar = this.f30038b;
                List list = Collections.EMPTY_LIST;
                Map map = Collections.EMPTY_MAP;
                u0.a aVar = new u0.a();
                aVar.f5291a = this.f30039c.f29190b.displayName();
                u0 u0Var = new u0(aVar);
                Uri uri = Uri.parse(this.f30040d);
                t0 t0Var = new t0("", new t0.c(Long.MIN_VALUE), uri != null ? new t0.f(uri, "video/x-unknown", null, null, list, list, null) : null, new t0.e(-9223372036854775807L, -9223372036854775807L, -9223372036854775807L, -3.4028235E38f, -3.4028235E38f), u0Var);
                hVar.getClass();
                hVar.V(Collections.singletonList(t0Var));
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ i5.h f30041a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ jh.j f30042b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f30043c;

        public d(i5.h hVar, jh.j jVar, String str) {
            this.f30041a = hVar;
            this.f30042b = jVar;
            this.f30043c = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                b0.a("chromecast", "play", "vod");
                i5.h hVar = this.f30041a;
                List list = Collections.EMPTY_LIST;
                Map map = Collections.EMPTY_MAP;
                u0.a aVar = new u0.a();
                aVar.f5291a = this.f30042b.f25967c.e();
                u0 u0Var = new u0(aVar);
                String str = this.f30043c;
                Uri uri = str == null ? null : Uri.parse(str);
                t0 t0Var = new t0("", new t0.c(Long.MIN_VALUE), uri != null ? new t0.f(uri, "video/x-unknown", null, null, list, list, null) : null, new t0.e(-9223372036854775807L, -9223372036854775807L, -9223372036854775807L, -3.4028235E38f, -3.4028235E38f), u0Var);
                hVar.getClass();
                hVar.V(Collections.singletonList(t0Var));
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static void a(Context context) {
        if (!g3.D1.l(true) || f30032a) {
            return;
        }
        cc.n nVar = vh.p.f35950a;
        if (vh.p.k()) {
            return;
        }
        cc.n nVar2 = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        a aVar = new a(context);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(aVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar, jLongValue);
        }
    }

    public static void b(Activity activity, CastProxy castProxy) {
        int iH;
        if ((castProxy != null ? castProxy.getButton() : null) == null || !f30032a || !g3.D1.l(true)) {
            if (castProxy != null) {
                castProxy.setVisibility(8);
                return;
            }
            return;
        }
        try {
            j7.b bVarC = j7.b.c(activity);
            bVarC.a(new c5.o(castProxy));
            t7.g.b("Must be called from the main thread.");
            j7.g gVar = bVarC.f25574c;
            gVar.getClass();
            try {
                iH = gVar.f25599a.h();
            } catch (RemoteException unused) {
                j7.g.f25598c.b("Unable to call %s on %s.", "addCastStateListener", j7.u.class.getSimpleName());
                iH = 1;
            }
            if (iH == 1) {
                castProxy.setVisibility(8);
            } else {
                castProxy.setVisibility(0);
            }
            j7.a.a(activity, castProxy.getButton());
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }

    public static boolean c(jh.j jVar, String str, boolean z10) {
        i5.h hVar;
        if (!f30032a || !g3.D1.l(true) || (hVar = f30033b) == null || hVar.f24310n == null) {
            return false;
        }
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        if (studio.scillarium.ottnavigator.b.a.a().l()) {
            e2.f(e2.f761a, new cg.d(str, jVar, hVar, 4));
            return true;
        }
        if (!z10) {
            boolean z11 = m1.f35931a;
            a3.c.e(R.string.feature_requires_premium, null, null);
        }
        return false;
    }

    public static boolean d(nh.u uVar, boolean z10) {
        i5.h hVar;
        if (!f30032a || !g3.D1.l(true) || (hVar = f30033b) == null || hVar.f24310n == null) {
            return false;
        }
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        if (studio.scillarium.ottnavigator.b.a.a().l()) {
            e2.f(e2.f761a, new b5(6, uVar, hVar));
            return true;
        }
        if (!z10) {
            boolean z11 = m1.f35931a;
            a3.c.e(R.string.feature_requires_premium, null, null);
        }
        return false;
    }
}
