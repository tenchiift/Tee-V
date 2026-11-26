package studio.scillarium.ottnavigator;

import ag.b0;
import ag.g0;
import ag.h0;
import ag.x;
import ah.e2;
import ah.g4;
import ah.s0;
import ah.s3;
import ah.u1;
import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.util.SparseArray;
import androidx.appcompat.widget.y0;
import cc.n;
import dc.s;
import defpackage.nl;
import dh.j;
import fh.m;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import kg.f3;
import kg.g3;
import og.a0;
import vh.z;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public abstract class b extends Application implements b0, xh.a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static b f33462g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final HashMap<String, String> f33463h = new HashMap<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public j f33464a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f33465b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f33466c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ag.c f33467d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final n f33468e = new n(new s3(4));

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f33469f;

    public static final class a {
        public static b a() {
            b bVar = b.f33462g;
            if (bVar != null) {
                return bVar;
            }
            ah.a.f(29141353103360L, k.f36809a);
            return null;
        }

        public static j b() {
            j jVar = a().f33464a;
            jVar.getClass();
            return jVar;
        }
    }

    public b() {
        ah.a.f(29158532972544L, k.f36809a);
        f33462g = this;
    }

    @Override // ag.b0
    public final void a(Runnable runnable) {
        ah.a.f(27625229647872L, k.f36809a);
        ((CopyOnWriteArrayList) this.f33468e.getValue()).add(runnable);
    }

    @Override // android.content.ContextWrapper
    public final void attachBaseContext(Context context) {
        ah.a.f(27260157427712L, k.f36809a);
        String strB = z.b(context);
        String strE = h0.E(s1.a.a(context).getString(g3.f26711m1.f26789a, strB));
        if (strE != null) {
            strB = strE;
        }
        super.attachBaseContext(z.a(context, strB, false));
    }

    @Override // xh.a
    public final void c(Context context, boolean z10) {
        this.f33466c = true;
        e2.f761a.getClass();
        ScheduledThreadPoolExecutor scheduledThreadPoolExecutor = e2.j;
        e2.j = null;
        int i10 = 8;
        if (!z10 || !(context instanceof Activity)) {
            HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
            n nVar = g0.f588c;
            new Thread(new y0(scheduledThreadPoolExecutor, i10)).start();
            return;
        }
        HashMap<String, String> map2 = studio.scillarium.ottnavigator.a.f33449b;
        Activity activity = (Activity) context;
        ah.a.f(20134806683648L, k.f36809a);
        n nVar2 = g0.f588c;
        Intent intent = new Intent(activity, (Class<?>) MainActivity.class);
        intent.addFlags(335544320);
        activity.startActivity(intent);
        new Thread(new y0(scheduledThreadPoolExecutor, i10)).start();
    }

    public List<Integer> d() {
        return s.x0(new uc.f(0, 9, 1));
    }

    public abstract String e();

    public abstract String f();

    public abstract int[] g();

    public abstract String h();

    public final ag.c i() {
        ag.c cVar = this.f33467d;
        if (cVar != null) {
            return cVar;
        }
        ah.a.f(27041114095616L, k.f36809a);
        return null;
    }

    public abstract String j();

    public abstract String k();

    public final boolean l() {
        int i10;
        j jVar = this.f33464a;
        boolean zD = jVar != null ? jVar.d() : false;
        if (!zD) {
            if (!((jg.a.f25653b & 64) == 64)) {
                cg.z zVar = f3.f26600a;
                return f3.f26628p.a();
            }
        }
        if (zD && (i10 = this.f33469f) >= 0) {
            int i11 = i10 + 1;
            this.f33469f = i11;
            if (i11 % 6 < 4) {
                return false;
            }
        }
        return zD;
    }

    public abstract void m();

    public abstract void n();

    @Override // android.app.Application
    public final void onCreate() {
        if (vh.k.d(this)) {
            String[] strArr = k.f36809a;
            ah.a.f(29158532972544L, strArr);
            f33462g = this;
            super.onCreate();
            n();
            CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
            xh.b.b(g3.f26766w.l(true));
            Iterator<xh.c> it = xh.b.f36922a.iterator();
            while (it.hasNext()) {
                it.next().b(this);
            }
            xh.b.f36923b = true;
            bg.f fVar = bg.f.f4679a;
            bg.f.f4681c = f();
            bg.f.f4682d = k();
            bg.f.f4684f = new g4(4);
            HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
            studio.scillarium.ottnavigator.a.f33448a = System.currentTimeMillis();
            int i10 = 0;
            studio.scillarium.ottnavigator.a.f33456i = Integer.valueOf((int) g3.X3.t(false));
            Context context = cg.k.f5863a;
            cg.k.f5863a = getApplicationContext();
            Object applicationContext = getApplicationContext();
            b0 b0Var = applicationContext instanceof b0 ? (b0) applicationContext : null;
            if (b0Var != null) {
                b0Var.a(new cg.e());
            }
            cg.z zVar = f3.f26600a;
            ag.z<String, cg.z> zVar2 = cg.z.f5923m;
            cg.z zVar3 = f3.f26604c;
            cg.z zVar4 = f3.f26630q;
            cg.z.a.b(f3.f26602b, zVar3, f3.f26606d, f3.f26608e, f3.f26610f, f3.f26612g, f3.f26614h, f3.f26616i, f3.j, f3.f26619k, f3.f26621l, f3.f26623m, f3.f26625n, f3.f26627o, f3.f26628p, zVar4, f3.f26631r, f3.f26632s, f3.f26633t, f3.u, f3.f26634v, f3.f26635w, f3.f26636x, f3.f26637y, f3.f26638z, f3.A, f3.B, f3.C, f3.D, f3.E, f3.F, f3.G, f3.H, f3.I, f3.J, f3.K, f3.L, f3.M, f3.N, f3.O, f3.P, f3.R, f3.S, f3.T, f3.Q, f3.U, f3.V, f3.W, f3.X, f3.Y, f3.Z, f3.f26601a0, f3.f26603b0, f3.f26607d0, f3.f26609e0, f3.f26611f0, f3.f26613g0, f3.f26615h0, f3.f26617i0, f3.f26618j0, f3.f26605c0, f3.f26620k0, f3.f26622l0, f3.f26624m0, f3.f26626n0, f3.o0, f3.f26629p0);
            String strY = g3.f26699k1.y(true);
            if (strY != null) {
                n nVar = vh.b0.f35783a;
                xh.b.c(vh.b0.a(strY));
            }
            if (zVar3.d() <= 0) {
                n nVar2 = g0.f588c;
                zVar3.e(Integer.valueOf((int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000))));
            }
            s0.f1009a = new fg.b(this);
            j jVar = new j();
            jVar.f21854c = new n(new dh.g(jVar, i10));
            jVar.f21856e = new n(new dh.h(jVar, i10));
            this.f33464a = jVar;
            m();
            x<SparseArray<String>> xVar = lg.a.f27900a;
            nl.f29247a.h(this);
            a0 a0Var = a0.f29882a;
            SharedPreferences sharedPreferencesA = s1.a.a(this);
            ah.a.f(27118423506944L, strArr);
            a0Var.i(sharedPreferencesA);
            Integer num = m.f23010a;
            int iD = zVar4.d();
            Integer numValueOf = Integer.valueOf(iD);
            if (!((Map) m.f23012c.getValue()).values().contains(Integer.valueOf(iD))) {
                numValueOf = null;
            }
            m.f23010a = numValueOf;
            jg.f fVar2 = new jg.f(this, i10);
            ag.c cVar = new ag.c();
            n nVar3 = new n(new ag.a(i10, fVar2, cVar));
            Context applicationContext2 = getApplicationContext();
            Application application = applicationContext2 instanceof Application ? (Application) applicationContext2 : null;
            if (application != null) {
                application.registerActivityLifecycleCallbacks((Application.ActivityLifecycleCallbacks) nVar3.getValue());
            }
            ah.a.f(27084063768576L, strArr);
            this.f33467d = cVar;
        }
    }

    @Override // android.app.Application, android.content.ComponentCallbacks2
    public final void onTrimMemory(int i10) {
        n nVar = g0.f588c;
        if (i10 >= 40) {
            try {
                Iterator it = ((Iterable) this.f33468e.getValue()).iterator();
                while (it.hasNext()) {
                    ((Runnable) it.next()).run();
                }
                CopyOnWriteArrayList<studio.scillarium.ottnavigator.a.C0347a.C0348a> copyOnWriteArrayList = studio.scillarium.ottnavigator.a.C0347a.f33457a;
                studio.scillarium.ottnavigator.a.C0347a.f33457a.clear();
            } catch (Exception unused) {
                n nVar2 = g0.f588c;
            }
            g0.d(new u1(this, 2));
        }
        super.onTrimMemory(i10);
    }
}
