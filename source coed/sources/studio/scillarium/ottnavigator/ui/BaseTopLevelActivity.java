package studio.scillarium.ottnavigator.ui;

import ag.a0;
import ag.g0;
import ah.d1;
import ah.e2;
import ah.w0;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.util.SparseArray;
import android.view.View;
import android.view.Window;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.s;
import cc.j;
import cc.n;
import cc.r;
import dh.g;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.ConcurrentSkipListSet;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.d3;
import kg.g3;
import mg.o;
import nh.e;
import og.b0;
import pc.l;
import pc.q;
import sh.h;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import vh.m1;
import vh.p;
import vh.z;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public abstract class BaseTopLevelActivity extends FragmentActivity {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f33629l = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ConcurrentSkipListSet<Integer> f33630g = new ConcurrentSkipListSet<>();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CopyOnWriteArrayList<j<String, l<lh.a, r>>> f33631h = new CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SparseArray<l<Intent, r>> f33632i = new SparseArray<>();
    public final ArrayList<j<Integer, q<Integer, Integer, Intent, r>>> j = new ArrayList<>();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final n f33633k = new n(new g(this, 5));

    public static final class a {
        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:23:0x0098  */
        /* JADX WARN: Code duplicated, block: B:26:0x00ab  */
        /* JADX WARN: Code duplicated, block: B:32:0x00c0  */
        /* JADX WARN: Code duplicated, block: B:33:0x00c7  */
        /* JADX WARN: Code duplicated, block: B:48:0x00bb A[SYNTHETIC] */
        /* JADX WARN: Multi-variable type inference failed */
        public static void a(Resources.Theme theme) {
            Iterator it;
            Object next;
            d3 d3Var;
            Integer numValueOf;
            d3.a.C0266a c0266a;
            d3.a.C0266a c0266a2;
            g3 g3Var = g3.N1;
            g3Var.getClass();
            g3.a aVar = g3.f26686i;
            String strY = g3Var.y(true);
            if (strY != null) {
                int iHashCode = strY.hashCode();
                String[] strArr = k.f36809a;
                switch (iHashCode) {
                    case 113064:
                        if (!strY.equals(ah.a.f(158162170675200L, strArr))) {
                            it = ((Iterable) d3.f26534e.getValue()).iterator();
                            do {
                                if (it.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it.next();
                            } while (!kotlin.jvm.internal.l.a(((d3) next).f26537a, strY));
                            d3Var = (d3) next;
                            if (d3Var == null) {
                                numValueOf = null;
                            } else {
                                numValueOf = Integer.valueOf(d3Var.f26538b);
                            }
                        } else {
                            aVar.getClass();
                            numValueOf = Integer.valueOf(g3.a.i(Integer.MIN_VALUE, true).f26538b);
                        }
                        break;
                    case 3505087:
                        if (!strY.equals(ah.a.f(158200825380864L, strArr))) {
                            it = ((Iterable) d3.f26534e.getValue()).iterator();
                            do {
                                if (it.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it.next();
                            } while (!kotlin.jvm.internal.l.a(((d3) next).f26537a, strY));
                            d3Var = (d3) next;
                            if (d3Var == null) {
                                numValueOf = null;
                            } else {
                                numValueOf = Integer.valueOf(d3Var.f26538b);
                            }
                        } else {
                            aVar.getClass();
                            numValueOf = Integer.valueOf(g3.a.i(0, true).f26538b);
                        }
                        break;
                    case 3505099:
                        if (!strY.equals(ah.a.f(158222300217344L, strArr))) {
                            it = ((Iterable) d3.f26534e.getValue()).iterator();
                            do {
                                if (it.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it.next();
                            } while (!kotlin.jvm.internal.l.a(((d3) next).f26537a, strY));
                            d3Var = (d3) next;
                            if (d3Var == null) {
                                numValueOf = null;
                            } else {
                                numValueOf = Integer.valueOf(d3Var.f26538b);
                            }
                        } else {
                            aVar.getClass();
                            numValueOf = Integer.valueOf(g3.a.i(-1, true).f26538b);
                        }
                        break;
                    case 3505100:
                        if (!strY.equals(ah.a.f(158179350544384L, strArr))) {
                            it = ((Iterable) d3.f26534e.getValue()).iterator();
                            do {
                                if (it.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it.next();
                            } while (!kotlin.jvm.internal.l.a(((d3) next).f26537a, strY));
                            d3Var = (d3) next;
                            if (d3Var == null) {
                                numValueOf = null;
                            } else {
                                numValueOf = Integer.valueOf(d3Var.f26538b);
                            }
                        } else {
                            aVar.getClass();
                            numValueOf = Integer.valueOf(g3.a.i(1, true).f26538b);
                        }
                        break;
                    default:
                        it = ((Iterable) d3.f26534e.getValue()).iterator();
                        do {
                            if (it.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it.next();
                        } while (!kotlin.jvm.internal.l.a(((d3) next).f26537a, strY));
                        d3Var = (d3) next;
                        if (d3Var == null) {
                            numValueOf = null;
                        } else {
                            numValueOf = Integer.valueOf(d3Var.f26538b);
                        }
                        break;
                }
            } else {
                it = ((Iterable) d3.f26534e.getValue()).iterator();
                do {
                    if (it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!kotlin.jvm.internal.l.a(((d3) next).f26537a, strY));
                d3Var = (d3) next;
                if (d3Var == null) {
                    numValueOf = Integer.valueOf(d3Var.f26538b);
                } else {
                    numValueOf = null;
                }
            }
            theme.applyStyle(numValueOf != null ? numValueOf.intValue() : ((Number) ((j) d3.f26535f.getValue()).f5589b).intValue(), true);
            String strY2 = g3.O1.y(true);
            if (strY2 != null && (c0266a2 = (d3.a.C0266a) ((Map) d3.f26536g.getValue()).get(strY2)) != null) {
                theme.applyStyle(c0266a2.f26542b, true);
            }
            String strY3 = g3.P1.y(true);
            if (strY3 == null || (c0266a = (d3.a.C0266a) ((Map) d3.f26536g.getValue()).get(strY3)) == null) {
                return;
            }
            theme.applyStyle(c0266a.f26543c, true);
        }
    }

    public static final class b implements d1.a {

        public static final class a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ BaseTopLevelActivity f33635a;

            public a(BaseTopLevelActivity baseTopLevelActivity) {
                this.f33635a = baseTopLevelActivity;
            }

            @Override // java.lang.Runnable
            public final void run() {
                try {
                    BaseTopLevelActivity baseTopLevelActivity = this.f33635a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    Integer num = 10;
                    h.a.a(baseTopLevelActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_restart), null, new a0((long) (num.doubleValue() * 1000)), null, null, new C0354b(baseTopLevelActivity), 52);
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
            }
        }

        /* JADX INFO: renamed from: studio.scillarium.ottnavigator.ui.BaseTopLevelActivity$b$b, reason: collision with other inner class name */
        public static final class C0354b implements pc.a<r> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ BaseTopLevelActivity f33636a;

            public C0354b(BaseTopLevelActivity baseTopLevelActivity) {
                this.f33636a = baseTopLevelActivity;
            }

            @Override // pc.a
            public final Object invoke() {
                BaseTopLevelActivity baseTopLevelActivity = this.f33636a;
                baseTopLevelActivity.finishAndRemoveTask();
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().c(baseTopLevelActivity, true);
                return r.f5602a;
            }
        }

        public b() {
        }

        @Override // ah.d1.a
        public final void a() {
            if (studio.scillarium.ottnavigator.a.f33453f) {
                return;
            }
            n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            a aVar = new a(BaseTopLevelActivity.this);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(aVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
            }
        }

        @Override // ah.d1.a
        public final void b(Activity activity) {
        }

        @Override // ah.d1.a
        public final void c() {
        }

        @Override // ah.d1.a
        public final void d() {
        }

        @Override // ah.d1.a
        public final void e() {
        }

        @Override // ah.d1.a
        public final void f() {
        }

        @Override // ah.d1.a
        public final void g() {
        }

        @Override // ah.d1.a
        public final void h() {
        }

        @Override // ah.d1.a
        public final void i() {
        }

        @Override // ah.d1.a
        public final void j() {
        }

        @Override // ah.d1.a
        public final void k(ng.h hVar) {
        }

        @Override // ah.d1.a
        public final void l(String str, String str2) {
        }

        @Override // ah.d1.a
        public final void m() {
        }

        @Override // ah.d1.a
        public final void n(BaseTopLevelActivity baseTopLevelActivity) {
        }

        @Override // ah.d1.a
        public final void o() {
        }

        @Override // ah.d1.a
        public final void p() {
        }
    }

    public static final class c implements Runnable {
        public c() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            BaseTopLevelActivity baseTopLevelActivity = BaseTopLevelActivity.this;
            try {
                if (baseTopLevelActivity.isFinishing()) {
                    return;
                }
                BaseTopLevelActivity.j(baseTopLevelActivity.getWindow());
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0018  */
    public static void j(Window window) {
        int i10;
        if (window == null) {
            return;
        }
        if (g3.Q1.l(true)) {
            n nVar = p.f35950a;
            if (p.i()) {
                i10 = 1284;
            } else {
                i10 = 1798;
            }
        } else {
            i10 = 1798;
        }
        window.getDecorView().setSystemUiVisibility(i10 | 6144);
    }

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    public void attachBaseContext(Context context) {
        super.attachBaseContext(z.a(context, z.b(context), false));
    }

    public final void i() {
        int i10;
        if (Build.VERSION.SDK_INT >= 28) {
            Resources.Theme theme = getTheme();
            g3 g3Var = g3.Y3;
            g3Var.getClass();
            int iT = (int) g3Var.t(true);
            if (iT != -1) {
                i10 = R.style.FontWeight_Normal;
                if (iT != 0) {
                    if (iT == 1) {
                        i10 = R.style.FontWeight_Bold;
                    } else if (iT == 2) {
                        i10 = R.style.FontWeight_Heavy;
                    }
                }
            } else {
                i10 = R.style.FontWeight_Narrow;
            }
            theme.applyStyle(i10, true);
        }
    }

    public abstract String k();

    public boolean l() {
        return this instanceof PlayerActivity;
    }

    public void m() {
    }

    public final void n(String str, l<? super lh.a, r> lVar) {
        j<String, l<lh.a, r>> next;
        CopyOnWriteArrayList<j<String, l<lh.a, r>>> copyOnWriteArrayList = this.f33631h;
        Iterator<j<String, l<lh.a, r>>> it = copyOnWriteArrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!kotlin.jvm.internal.l.a(next.f5588a, str));
        j<String, l<lh.a, r>> jVar = next;
        if (jVar != null) {
            copyOnWriteArrayList.remove(jVar);
        }
        copyOnWriteArrayList.add(new j(str, lVar));
    }

    public final void o(String str) {
        Object next;
        CopyOnWriteArrayList<j<String, l<lh.a, r>>> copyOnWriteArrayList = this.f33631h;
        Iterator<T> it = copyOnWriteArrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!kotlin.jvm.internal.l.a(((j) next).f5588a, str));
        j jVar = (j) next;
        if (jVar != null) {
            copyOnWriteArrayList.remove(jVar);
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public final void onActivityResult(int i10, int i11, Intent intent) {
        SparseArray<l<Intent, r>> sparseArray = this.f33632i;
        try {
            if (kg.a.f26494a && i11 == -1) {
                if (i10 == 1012) {
                    String strC = new mg.r().c(new mg.n(true, true, true, true, false, 48));
                    if (strC == null) {
                        boolean z10 = m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        m1.B(this, studio.scillarium.ottnavigator.b.a.a().getString(R.string.nothing_to_backup), null);
                        return;
                    }
                    OutputStream outputStreamOpenOutputStream = getContentResolver().openOutputStream(intent != null ? intent.getData() : null);
                    if (outputStreamOpenOutputStream != null) {
                        try {
                            outputStreamOpenOutputStream.write(strC.getBytes(xc.a.f36811b));
                            r rVar = r.f5602a;
                            outputStreamOpenOutputStream.close();
                        } catch (Throwable th2) {
                            try {
                                throw th2;
                            } catch (Throwable th3) {
                                jd.a.c(outputStreamOpenOutputStream, th2);
                                throw th3;
                            }
                        }
                    }
                } else if (i10 == 1013) {
                    InputStream inputStreamOpenInputStream = getContentResolver().openInputStream(intent != null ? intent.getData() : null);
                    if (inputStreamOpenInputStream != null) {
                        try {
                            if (new mg.r().b(new String(s.n(inputStreamOpenInputStream), xc.a.f36811b), new o(120), null) == 0) {
                                boolean z11 = m1.f35931a;
                                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                                m1.B(this, studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_restart), null);
                            } else {
                                boolean z12 = m1.f35931a;
                                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                                m1.B(this, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred), null);
                            }
                            r rVar2 = r.f5602a;
                            inputStreamOpenInputStream.close();
                        } catch (Throwable th4) {
                            try {
                                throw th4;
                            } catch (Throwable th5) {
                                jd.a.c(inputStreamOpenInputStream, th4);
                                throw th5;
                            }
                        }
                    }
                }
            }
            l<Intent, r> lVar = sparseArray.get(i10);
            if (lVar != null) {
                sparseArray.remove(i10);
                if (i11 != -1 || intent == null) {
                    return;
                }
                lVar.invoke(intent);
                return;
            }
            ArrayList<j<Integer, q<Integer, Integer, Intent, r>>> arrayList = this.j;
            int size = arrayList.size();
            int i12 = 0;
            while (i12 < size) {
                j<Integer, q<Integer, Integer, Intent, r>> jVar = arrayList.get(i12);
                i12++;
                ((q) jVar.f5589b).invoke(Integer.valueOf(i10), Integer.valueOf(i11), intent);
            }
            super.onActivityResult(i10, i11, intent);
        } catch (Exception e10) {
            n nVar = g0.f588c;
            g0.b(e10, "rc=" + i10);
        }
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        n nVar = g0.f588c;
        super.onConfigurationChanged(configuration);
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        n nVar = g0.f588c;
        super.onCreate(bundle);
        getTheme().applyStyle(g3.V0.q(), true);
        a.a(getTheme());
        i();
        j(getWindow());
        if (l()) {
            getWindow().addFlags(128);
        }
        if (Build.VERSION.SDK_INT >= 23) {
            e.a(this);
        }
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onNewIntent(Intent intent) {
        n nVar = g0.f588c;
        super.onNewIntent(intent);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onPause() {
        n nVar = g0.f588c;
        super.onPause();
        Iterator<j<String, l<lh.a, r>>> it = this.f33631h.iterator();
        while (it.hasNext()) {
            ((l) it.next().f5589b).invoke(new lh.a(2));
        }
        b0.m("pause_act", k());
        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
        d1.f732a.remove((b) this.f33633k.getValue());
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onResume() {
        n nVar = g0.f588c;
        super.onResume();
        Iterator<j<String, l<lh.a, r>>> it = this.f33631h.iterator();
        while (it.hasNext()) {
            ((l) it.next().f5589b).invoke(new lh.a(1));
        }
        boolean z10 = m1.f35931a;
        m1.b(getWindow());
        b0.m("resume_act", k());
        View decorView = getWindow().getDecorView();
        if (decorView != null && decorView.isInTouchMode()) {
            m1.f35935e = true;
        }
        Iterator<d1.a> it2 = d1.f732a.iterator();
        while (it2.hasNext()) {
            e2.f(e2.f761a, new w0(0, it2.next(), this));
        }
        if (Build.VERSION.SDK_INT >= 23) {
            e.a(this);
        }
        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
        d1.a((b) this.f33633k.getValue());
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onStop() {
        n nVar = g0.f588c;
        super.onStop();
        Iterator<j<String, l<lh.a, r>>> it = this.f33631h.iterator();
        while (it.hasNext()) {
            ((l) it.next().f5589b).invoke(new lh.a(3));
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public final void onWindowFocusChanged(boolean z10) {
        n nVar = g0.f588c;
        super.onWindowFocusChanged(z10);
        if (z10) {
            Integer num = 2;
            long jDoubleValue = (long) (num.doubleValue() * 1000);
            c cVar = new c();
            if (jDoubleValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(cVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(cVar, jDoubleValue);
            }
        }
    }
}
