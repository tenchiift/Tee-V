package androidx.fragment.app;

import ah.c2;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Looper;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.Log;
import android.util.SparseArray;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.IntentSenderRequest;
import androidx.appcompat.widget.y;
import androidx.fragment.app.FragmentManager;
import androidx.lifecycle.p0;
import androidx.lifecycle.t0;
import androidx.lifecycle.w0;
import androidx.lifecycle.x0;
import e.u;
import e.x;
import j$.util.DesugarCollections;
import j$.util.Objects;
import j1.p;
import j1.q;
import j1.r;
import j1.s;
import j1.v;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.ListIterator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public abstract class FragmentManager {
    public final e A;
    public g.g B;
    public g.g C;
    public g.g D;
    public ArrayDeque<LaunchedFragmentInfo> E;
    public boolean F;
    public boolean G;
    public boolean H;
    public boolean I;
    public boolean J;
    public ArrayList<androidx.fragment.app.a> K;
    public ArrayList<Boolean> L;
    public ArrayList<androidx.fragment.app.c> M;
    public q N;
    public final f O;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f2723b;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList<androidx.fragment.app.c> f2726e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public u f2728g;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList<k> f2733m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j1.j f2734n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final CopyOnWriteArrayList<r> f2735o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final j1.k f2736p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final j1.l f2737q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final j1.m f2738r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final j1.n f2739s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final c f2740t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public j1.h<?> f2741v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public k7.c f2742w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public androidx.fragment.app.c f2743x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public androidx.fragment.app.c f2744y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final d f2745z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList<l> f2722a = new ArrayList<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final s f2724c = new s();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ArrayList<androidx.fragment.app.a> f2725d = new ArrayList<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final j1.i f2727f = new j1.i(this);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public androidx.fragment.app.a f2729h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final b f2730i = new b();
    public final AtomicInteger j = new AtomicInteger();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Map<String, BackStackState> f2731k = DesugarCollections.synchronizedMap(new HashMap());

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Map<String, Bundle> f2732l = DesugarCollections.synchronizedMap(new HashMap());

    public static class LaunchedFragmentInfo implements Parcelable {
        public static final Parcelable.Creator<LaunchedFragmentInfo> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f2746a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f2747b;

        public class a implements Parcelable.Creator<LaunchedFragmentInfo> {
            @Override // android.os.Parcelable.Creator
            public final LaunchedFragmentInfo createFromParcel(Parcel parcel) {
                LaunchedFragmentInfo launchedFragmentInfo = new LaunchedFragmentInfo();
                launchedFragmentInfo.f2746a = parcel.readString();
                launchedFragmentInfo.f2747b = parcel.readInt();
                return launchedFragmentInfo;
            }

            @Override // android.os.Parcelable.Creator
            public final LaunchedFragmentInfo[] newArray(int i10) {
                return new LaunchedFragmentInfo[i10];
            }
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            parcel.writeString(this.f2746a);
            parcel.writeInt(this.f2747b);
        }
    }

    public class a implements g.a<Map<String, Boolean>> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ FragmentManager f2748a;

        public a(p pVar) {
            this.f2748a = pVar;
        }

        @Override // g.a
        public final void a(Object obj) {
            Map map = (Map) obj;
            ArrayList arrayList = new ArrayList(map.values());
            int[] iArr = new int[arrayList.size()];
            for (int i10 = 0; i10 < arrayList.size(); i10++) {
                iArr[i10] = ((Boolean) arrayList.get(i10)).booleanValue() ? 0 : -1;
            }
            FragmentManager fragmentManager = this.f2748a;
            LaunchedFragmentInfo launchedFragmentInfoPollFirst = fragmentManager.E.pollFirst();
            if (launchedFragmentInfoPollFirst == null) {
                Log.w("FragmentManager", "No permissions were requested for " + this);
            } else {
                String str = launchedFragmentInfoPollFirst.f2746a;
                if (fragmentManager.f2724c.c(str) == null) {
                    Log.w("FragmentManager", "Permission request result delivered for unknown Fragment " + str);
                }
            }
        }
    }

    public class b extends e.n {
        public b() {
            super(false);
        }

        @Override // e.n
        public final void a() {
            boolean zL = FragmentManager.L(3);
            FragmentManager fragmentManager = FragmentManager.this;
            if (zL) {
                Objects.toString(fragmentManager);
            }
            androidx.fragment.app.a aVar = fragmentManager.f2729h;
            if (aVar != null) {
                aVar.f2784r = false;
                c2 c2Var = new c2(fragmentManager, 4);
                if (aVar.f2869p == null) {
                    aVar.f2869p = new ArrayList<>();
                }
                aVar.f2869p.add(c2Var);
                fragmentManager.f2729h.f(false);
                fragmentManager.A(true);
                fragmentManager.F();
            }
            fragmentManager.f2729h = null;
        }

        @Override // e.n
        public final void b() {
            boolean zL = FragmentManager.L(3);
            FragmentManager fragmentManager = FragmentManager.this;
            if (zL) {
                Objects.toString(fragmentManager);
            }
            b bVar = fragmentManager.f2730i;
            ArrayList<k> arrayList = fragmentManager.f2733m;
            fragmentManager.A(true);
            if (fragmentManager.f2729h == null) {
                if (bVar.f21891a) {
                    FragmentManager.L(3);
                    fragmentManager.S();
                    return;
                } else {
                    FragmentManager.L(3);
                    fragmentManager.f2728g.c();
                    return;
                }
            }
            int i10 = 0;
            if (!arrayList.isEmpty()) {
                LinkedHashSet<androidx.fragment.app.c> linkedHashSet = new LinkedHashSet(FragmentManager.G(fragmentManager.f2729h));
                int size = arrayList.size();
                int i11 = 0;
                while (i11 < size) {
                    k kVar = arrayList.get(i11);
                    i11++;
                    k kVar2 = kVar;
                    for (androidx.fragment.app.c cVar : linkedHashSet) {
                        kVar2.a();
                    }
                }
            }
            ArrayList<androidx.fragment.app.g.a> arrayList2 = fragmentManager.f2729h.f2855a;
            int size2 = arrayList2.size();
            int i12 = 0;
            while (i12 < size2) {
                androidx.fragment.app.g.a aVar = arrayList2.get(i12);
                i12++;
                androidx.fragment.app.c cVar2 = aVar.f2871b;
                if (cVar2 != null) {
                    cVar2.f2815m = false;
                }
            }
            for (androidx.fragment.app.h hVar : fragmentManager.f(new ArrayList(Collections.singletonList(fragmentManager.f2729h)), 0, 1)) {
                hVar.getClass();
                FragmentManager.L(3);
                ArrayList arrayList3 = hVar.f2881c;
                hVar.i(arrayList3);
                hVar.c(arrayList3);
            }
            ArrayList<androidx.fragment.app.g.a> arrayList4 = fragmentManager.f2729h.f2855a;
            int size3 = arrayList4.size();
            while (i10 < size3) {
                androidx.fragment.app.g.a aVar2 = arrayList4.get(i10);
                i10++;
                androidx.fragment.app.c cVar3 = aVar2.f2871b;
                if (cVar3 != null && cVar3.F == null) {
                    fragmentManager.g(cVar3).k();
                }
            }
            fragmentManager.f2729h = null;
            fragmentManager.h0();
            if (FragmentManager.L(3)) {
                boolean z10 = bVar.f21891a;
                fragmentManager.toString();
            }
        }

        @Override // e.n
        public final void c(e.b bVar) {
            boolean zL = FragmentManager.L(2);
            FragmentManager fragmentManager = FragmentManager.this;
            if (zL) {
                Log.v("FragmentManager", "handleOnBackProgressed. PREDICTIVE_BACK = true fragment manager " + fragmentManager);
            }
            if (fragmentManager.f2729h != null) {
                int i10 = 0;
                for (androidx.fragment.app.h hVar : fragmentManager.f(new ArrayList(Collections.singletonList(fragmentManager.f2729h)), 0, 1)) {
                    hVar.getClass();
                    if (FragmentManager.L(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: Processing Progress " + bVar.f21863c);
                    }
                    ArrayList arrayList = hVar.f2881c;
                    ArrayList arrayList2 = new ArrayList();
                    int size = arrayList.size();
                    int i11 = 0;
                    while (i11 < size) {
                        Object obj = arrayList.get(i11);
                        i11++;
                        dc.p.P(((androidx.fragment.app.h.c) obj).f2896k, arrayList2);
                    }
                    List listX0 = dc.s.x0(dc.s.A0(arrayList2));
                    int size2 = listX0.size();
                    for (int i12 = 0; i12 < size2; i12++) {
                        ((androidx.fragment.app.h.a) listX0.get(i12)).c(bVar);
                    }
                }
                ArrayList<k> arrayList3 = fragmentManager.f2733m;
                int size3 = arrayList3.size();
                while (i10 < size3) {
                    k kVar = arrayList3.get(i10);
                    i10++;
                    kVar.b();
                }
            }
        }

        @Override // e.n
        public final void d() {
            boolean zL = FragmentManager.L(3);
            FragmentManager fragmentManager = FragmentManager.this;
            if (zL) {
                Objects.toString(fragmentManager);
            }
            fragmentManager.x();
            fragmentManager.y(fragmentManager.new n(), false);
        }
    }

    public class c implements t0.n {
        public c() {
        }

        @Override // t0.n
        public final void a(Menu menu) {
            FragmentManager.this.q();
        }

        @Override // t0.n
        public final void b(Menu menu) {
            FragmentManager.this.t();
        }

        @Override // t0.n
        public final boolean c(MenuItem menuItem) {
            return FragmentManager.this.p();
        }

        @Override // t0.n
        public final void d(Menu menu, MenuInflater menuInflater) {
            FragmentManager.this.k();
        }
    }

    public class d extends androidx.fragment.app.e {
        public d() {
        }

        @Override // androidx.fragment.app.e
        public final androidx.fragment.app.c a(String str) {
            try {
                return androidx.fragment.app.e.c(FragmentManager.this.f2741v.f25461b.getClassLoader(), str).getConstructor(null).newInstance(null);
            } catch (IllegalAccessException e10) {
                throw new androidx.fragment.app.c.e(a0.a.b("Unable to instantiate fragment ", str, ": make sure class name exists, is public, and has an empty constructor that is public"), e10);
            } catch (InstantiationException e11) {
                throw new androidx.fragment.app.c.e(a0.a.b("Unable to instantiate fragment ", str, ": make sure class name exists, is public, and has an empty constructor that is public"), e11);
            } catch (NoSuchMethodException e12) {
                throw new androidx.fragment.app.c.e(a0.a.b("Unable to instantiate fragment ", str, ": could not find Fragment constructor"), e12);
            } catch (InvocationTargetException e13) {
                throw new androidx.fragment.app.c.e(a0.a.b("Unable to instantiate fragment ", str, ": calling Fragment constructor caused an exception"), e13);
            }
        }
    }

    public class e implements v {
    }

    public class f implements Runnable {
        public f() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            FragmentManager.this.A(true);
        }
    }

    public class g implements r {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ androidx.fragment.app.c f2753a;

        public g(androidx.fragment.app.c cVar) {
            this.f2753a = cVar;
        }

        @Override // j1.r
        public final void a() {
            this.f2753a.getClass();
        }
    }

    public class h implements g.a<ActivityResult> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ FragmentManager f2754a;

        public h(p pVar) {
            this.f2754a = pVar;
        }

        @Override // g.a
        public final void a(Object obj) {
            ActivityResult activityResult = (ActivityResult) obj;
            FragmentManager fragmentManager = this.f2754a;
            LaunchedFragmentInfo launchedFragmentInfoPollLast = fragmentManager.E.pollLast();
            if (launchedFragmentInfoPollLast == null) {
                Log.w("FragmentManager", "No Activities were started for result for " + this);
                return;
            }
            String str = launchedFragmentInfoPollLast.f2746a;
            int i10 = launchedFragmentInfoPollLast.f2747b;
            androidx.fragment.app.c cVarC = fragmentManager.f2724c.c(str);
            if (cVarC != null) {
                cVarC.u(i10, activityResult.f1251a, activityResult.f1252b);
                return;
            }
            Log.w("FragmentManager", "Activity result delivered for unknown Fragment " + str);
        }
    }

    public class i implements g.a<ActivityResult> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ FragmentManager f2755a;

        public i(p pVar) {
            this.f2755a = pVar;
        }

        @Override // g.a
        public final void a(Object obj) {
            ActivityResult activityResult = (ActivityResult) obj;
            FragmentManager fragmentManager = this.f2755a;
            LaunchedFragmentInfo launchedFragmentInfoPollFirst = fragmentManager.E.pollFirst();
            if (launchedFragmentInfoPollFirst == null) {
                Log.w("FragmentManager", "No IntentSenders were started for " + this);
                return;
            }
            String str = launchedFragmentInfoPollFirst.f2746a;
            int i10 = launchedFragmentInfoPollFirst.f2747b;
            androidx.fragment.app.c cVarC = fragmentManager.f2724c.c(str);
            if (cVarC != null) {
                cVarC.u(i10, activityResult.f1251a, activityResult.f1252b);
                return;
            }
            Log.w("FragmentManager", "Intent Sender result delivered for unknown Fragment " + str);
        }
    }

    public static class j extends h.a<IntentSenderRequest, ActivityResult> {
        @Override // h.a
        public final Intent a(Object obj) {
            Bundle bundleExtra;
            IntentSenderRequest intentSenderRequest = (IntentSenderRequest) obj;
            Intent intent = new Intent("androidx.activity.result.contract.action.INTENT_SENDER_REQUEST");
            Intent intent2 = intentSenderRequest.f1254b;
            if (intent2 != null && (bundleExtra = intent2.getBundleExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE")) != null) {
                intent.putExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE", bundleExtra);
                intent2.removeExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE");
                if (intent2.getBooleanExtra("androidx.fragment.extra.ACTIVITY_OPTIONS_BUNDLE", false)) {
                    intentSenderRequest = new IntentSenderRequest(intentSenderRequest.f1253a, null, intentSenderRequest.f1255c, intentSenderRequest.f1256d);
                }
            }
            intent.putExtra("androidx.activity.result.contract.extra.INTENT_SENDER_REQUEST", intentSenderRequest);
            if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "CreateIntent created the following intent: " + intent);
            }
            return intent;
        }

        @Override // h.a
        public final ActivityResult c(int i10, Intent intent) {
            return new ActivityResult(i10, intent);
        }
    }

    public interface k {
        void a();

        void b();

        void c();

        void d();

        void onBackStackChanged();
    }

    public interface l {
        boolean a(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2);
    }

    public class m implements l {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f2756a;

        public m(int i10) {
            this.f2756a = i10;
        }

        @Override // androidx.fragment.app.FragmentManager.l
        public final boolean a(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2) {
            FragmentManager fragmentManager = FragmentManager.this;
            androidx.fragment.app.c cVar = fragmentManager.f2744y;
            int i10 = this.f2756a;
            if (cVar == null || i10 >= 0 || !cVar.i().T(-1, 0)) {
                return fragmentManager.U(arrayList, arrayList2, i10, 1);
            }
            return false;
        }
    }

    public class n implements l {
        public n() {
        }

        @Override // androidx.fragment.app.FragmentManager.l
        public final boolean a(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2) {
            FragmentManager fragmentManager = FragmentManager.this;
            ArrayList<k> arrayList3 = fragmentManager.f2733m;
            androidx.fragment.app.a aVar = (androidx.fragment.app.a) a9.b.b(1, fragmentManager.f2725d);
            fragmentManager.f2729h = aVar;
            ArrayList<androidx.fragment.app.g.a> arrayList4 = aVar.f2855a;
            int size = arrayList4.size();
            int i10 = 0;
            int i11 = 0;
            while (i11 < size) {
                androidx.fragment.app.g.a aVar2 = arrayList4.get(i11);
                i11++;
                androidx.fragment.app.c cVar = aVar2.f2871b;
                if (cVar != null) {
                    cVar.f2815m = true;
                }
            }
            boolean zU = fragmentManager.U(arrayList, arrayList2, -1, 0);
            if (!arrayList3.isEmpty() && arrayList.size() > 0) {
                arrayList2.get(arrayList.size() - 1).getClass();
                LinkedHashSet<androidx.fragment.app.c> linkedHashSet = new LinkedHashSet();
                int size2 = arrayList.size();
                int i12 = 0;
                while (i12 < size2) {
                    androidx.fragment.app.a aVar3 = arrayList.get(i12);
                    i12++;
                    linkedHashSet.addAll(FragmentManager.G(aVar3));
                }
                int size3 = arrayList3.size();
                while (i10 < size3) {
                    k kVar = arrayList3.get(i10);
                    i10++;
                    k kVar2 = kVar;
                    for (androidx.fragment.app.c cVar2 : linkedHashSet) {
                        kVar2.c();
                    }
                }
            }
            return zU;
        }
    }

    /* JADX WARN: Type inference failed for: r0v15, types: [j1.k] */
    /* JADX WARN: Type inference failed for: r0v16, types: [j1.l] */
    /* JADX WARN: Type inference failed for: r0v17, types: [j1.m] */
    /* JADX WARN: Type inference failed for: r0v18, types: [j1.n] */
    public FragmentManager() {
        DesugarCollections.synchronizedMap(new HashMap());
        this.f2733m = new ArrayList<>();
        this.f2734n = new j1.j(this);
        this.f2735o = new CopyOnWriteArrayList<>();
        this.f2736p = new s0.b() { // from class: j1.k
            @Override // s0.b
            public final void accept(Object obj) {
                Configuration configuration = (Configuration) obj;
                FragmentManager fragmentManager = this.f25469a;
                if (fragmentManager.N()) {
                    fragmentManager.i(false, configuration);
                }
            }
        };
        this.f2737q = new s0.b() { // from class: j1.l
            @Override // s0.b
            public final void accept(Object obj) {
                Integer num = (Integer) obj;
                FragmentManager fragmentManager = this.f25470a;
                if (fragmentManager.N() && num.intValue() == 80) {
                    fragmentManager.m(false);
                }
            }
        };
        this.f2738r = new s0.b() { // from class: j1.m
            @Override // s0.b
            public final void accept(Object obj) {
                h0.i iVar = (h0.i) obj;
                FragmentManager fragmentManager = this.f25471a;
                if (fragmentManager.N()) {
                    boolean z10 = iVar.f23612a;
                    fragmentManager.n(false);
                }
            }
        };
        this.f2739s = new s0.b() { // from class: j1.n
            @Override // s0.b
            public final void accept(Object obj) {
                h0.u uVar = (h0.u) obj;
                FragmentManager fragmentManager = this.f25472a;
                if (fragmentManager.N()) {
                    boolean z10 = uVar.f23675a;
                    fragmentManager.s(false);
                }
            }
        };
        this.f2740t = new c();
        this.u = -1;
        this.f2745z = new d();
        this.A = new e();
        this.E = new ArrayDeque<>();
        this.O = new f();
    }

    public static HashSet G(androidx.fragment.app.a aVar) {
        HashSet hashSet = new HashSet();
        for (int i10 = 0; i10 < aVar.f2855a.size(); i10++) {
            androidx.fragment.app.c cVar = aVar.f2855a.get(i10).f2871b;
            if (cVar != null && aVar.f2861g) {
                hashSet.add(cVar);
            }
        }
        return hashSet;
    }

    public static boolean L(int i10) {
        return Log.isLoggable("FragmentManager", i10);
    }

    public static boolean M(androidx.fragment.app.c cVar) {
        cVar.getClass();
        ArrayList arrayListE = cVar.f2823v.f2724c.e();
        int size = arrayListE.size();
        boolean zM = false;
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayListE.get(i10);
            i10++;
            androidx.fragment.app.c cVar2 = (androidx.fragment.app.c) obj;
            if (cVar2 != null) {
                zM = M(cVar2);
            }
            if (zM) {
                return true;
            }
        }
        return false;
    }

    public static boolean O(androidx.fragment.app.c cVar) {
        if (cVar == null) {
            return true;
        }
        if (cVar.D) {
            return cVar.f2822t == null || O(cVar.f2824w);
        }
        return false;
    }

    public static boolean P(androidx.fragment.app.c cVar) {
        if (cVar == null) {
            return true;
        }
        FragmentManager fragmentManager = cVar.f2822t;
        return cVar.equals(fragmentManager.f2744y) && P(fragmentManager.f2743x);
    }

    public static void e0(androidx.fragment.app.c cVar) {
        if (L(2)) {
            Log.v("FragmentManager", "show: " + cVar);
        }
        if (cVar.A) {
            cVar.A = false;
            cVar.K = !cVar.K;
        }
    }

    public final boolean A(boolean z10) {
        boolean zA;
        z(z10);
        boolean z11 = false;
        while (true) {
            ArrayList<androidx.fragment.app.a> arrayList = this.K;
            ArrayList<Boolean> arrayList2 = this.L;
            synchronized (this.f2722a) {
                if (this.f2722a.isEmpty()) {
                    zA = false;
                } else {
                    try {
                        int size = this.f2722a.size();
                        zA = false;
                        for (int i10 = 0; i10 < size; i10++) {
                            zA |= this.f2722a.get(i10).a(arrayList, arrayList2);
                        }
                        this.f2722a.clear();
                        this.f2741v.f25462c.removeCallbacks(this.O);
                    } catch (Throwable th2) {
                        this.f2722a.clear();
                        this.f2741v.f25462c.removeCallbacks(this.O);
                        throw th2;
                    }
                }
            }
            if (!zA) {
                h0();
                v();
                this.f2724c.f25481b.values().removeAll(Collections.singleton(null));
                return z11;
            }
            z11 = true;
            this.f2723b = true;
            try {
                W(this.K, this.L);
                d();
            } catch (Throwable th3) {
                d();
                throw th3;
            }
        }
    }

    public final void B(androidx.fragment.app.a aVar, boolean z10) {
        if (z10 && (this.f2741v == null || this.I)) {
            return;
        }
        z(z10);
        aVar.a(this.K, this.L);
        this.f2723b = true;
        try {
            W(this.K, this.L);
            d();
            h0();
            v();
            this.f2724c.f25481b.values().removeAll(Collections.singleton(null));
        } catch (Throwable th2) {
            d();
            throw th2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:65:0x0168  */
    public final void C(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2, int i10, int i11) {
        Object obj;
        androidx.fragment.app.h.c.b bVar;
        boolean z10;
        int i12;
        boolean z11;
        boolean z12;
        s sVar = this.f2724c;
        ArrayList<k> arrayList3 = this.f2733m;
        boolean z13 = arrayList.get(i10).f2868o;
        ArrayList<androidx.fragment.app.c> arrayList4 = this.M;
        if (arrayList4 == null) {
            this.M = new ArrayList<>();
        } else {
            arrayList4.clear();
        }
        this.M.addAll(sVar.f());
        androidx.fragment.app.c cVar = this.f2744y;
        int i13 = i10;
        boolean z14 = false;
        while (i13 < i11) {
            androidx.fragment.app.a aVar = arrayList.get(i13);
            if (arrayList2.get(i13).booleanValue()) {
                z10 = z13;
                i12 = i13;
                z11 = z14;
                int i14 = 1;
                ArrayList<androidx.fragment.app.c> arrayList5 = this.M;
                ArrayList<androidx.fragment.app.g.a> arrayList6 = aVar.f2855a;
                int size = arrayList6.size() - 1;
                while (size >= 0) {
                    androidx.fragment.app.g.a aVar2 = arrayList6.get(size);
                    int i15 = aVar2.f2870a;
                    if (i15 != i14) {
                        if (i15 != 3) {
                            switch (i15) {
                                case 6:
                                    arrayList5.add(aVar2.f2871b);
                                    break;
                                case 8:
                                    cVar = null;
                                    break;
                                case 9:
                                    cVar = aVar2.f2871b;
                                    break;
                                case 10:
                                    aVar2.f2878i = aVar2.f2877h;
                                    break;
                            }
                        } else {
                            arrayList5.add(aVar2.f2871b);
                        }
                        size--;
                        i14 = 1;
                    }
                    arrayList5.remove(aVar2.f2871b);
                    size--;
                    i14 = 1;
                }
            } else {
                ArrayList<androidx.fragment.app.c> arrayList7 = this.M;
                ArrayList<androidx.fragment.app.g.a> arrayList8 = aVar.f2855a;
                int i16 = 0;
                while (i16 < arrayList8.size()) {
                    androidx.fragment.app.g.a aVar3 = arrayList8.get(i16);
                    boolean z15 = z13;
                    int i17 = aVar3.f2870a;
                    int i18 = i13;
                    int i19 = 1;
                    if (i17 != 1) {
                        z12 = z14;
                        if (i17 != 2) {
                            if (i17 == 3 || i17 == 6) {
                                arrayList7.remove(aVar3.f2871b);
                                androidx.fragment.app.c cVar2 = aVar3.f2871b;
                                if (cVar2 == cVar) {
                                    arrayList8.add(i16, new androidx.fragment.app.g.a(9, cVar2));
                                    i16++;
                                    cVar = null;
                                }
                            } else if (i17 == 7) {
                                i19 = 1;
                            } else if (i17 == 8) {
                                arrayList8.add(i16, new androidx.fragment.app.g.a(9, cVar, 0));
                                aVar3.f2872c = true;
                                i16++;
                                cVar = aVar3.f2871b;
                            }
                            i19 = 1;
                        } else {
                            androidx.fragment.app.c cVar3 = aVar3.f2871b;
                            int i20 = cVar3.f2826y;
                            androidx.fragment.app.c cVar4 = cVar;
                            int size2 = arrayList7.size() - 1;
                            boolean z16 = false;
                            while (size2 >= 0) {
                                int i21 = size2;
                                androidx.fragment.app.c cVar5 = arrayList7.get(size2);
                                if (cVar5.f2826y != i20) {
                                    i20 = i20;
                                } else if (cVar5 == cVar3) {
                                    i20 = i20;
                                    z16 = true;
                                } else {
                                    if (cVar5 == cVar4) {
                                        arrayList8.add(i16, new androidx.fragment.app.g.a(9, cVar5, 0));
                                        i16++;
                                        cVar4 = null;
                                    }
                                    androidx.fragment.app.g.a aVar4 = new androidx.fragment.app.g.a(3, cVar5, 0);
                                    aVar4.f2873d = aVar3.f2873d;
                                    aVar4.f2875f = aVar3.f2875f;
                                    aVar4.f2874e = aVar3.f2874e;
                                    aVar4.f2876g = aVar3.f2876g;
                                    arrayList8.add(i16, aVar4);
                                    arrayList7.remove(cVar5);
                                    i16++;
                                    cVar4 = cVar4;
                                }
                                size2 = i21 - 1;
                                i20 = i20;
                            }
                            i19 = 1;
                            if (z16) {
                                arrayList8.remove(i16);
                                i16--;
                            } else {
                                aVar3.f2870a = 1;
                                aVar3.f2872c = true;
                                arrayList7.add(cVar3);
                            }
                            cVar = cVar4;
                        }
                        i16 += i19;
                        z13 = z15;
                        i13 = i18;
                        z14 = z12;
                    } else {
                        z12 = z14;
                    }
                    arrayList7.add(aVar3.f2871b);
                    i16 += i19;
                    z13 = z15;
                    i13 = i18;
                    z14 = z12;
                }
                z10 = z13;
                i12 = i13;
                z11 = z14;
            }
            z14 = z11 || aVar.f2861g;
            i13 = i12 + 1;
            z13 = z10;
        }
        boolean z17 = z13;
        boolean z18 = z14;
        this.M.clear();
        if (!z17 && this.u >= 1) {
            for (int i22 = i10; i22 < i11; i22++) {
                ArrayList<androidx.fragment.app.g.a> arrayList9 = arrayList.get(i22).f2855a;
                int size3 = arrayList9.size();
                int i23 = 0;
                while (i23 < size3) {
                    androidx.fragment.app.g.a aVar5 = arrayList9.get(i23);
                    i23++;
                    androidx.fragment.app.c cVar6 = aVar5.f2871b;
                    if (cVar6 != null && cVar6.f2822t != null) {
                        sVar.g(g(cVar6));
                    }
                }
            }
        }
        String str = "Unknown cmd: ";
        int i24 = i10;
        while (i24 < i11) {
            androidx.fragment.app.a aVar6 = arrayList.get(i24);
            if (arrayList2.get(i24).booleanValue()) {
                aVar6.e(-1);
                FragmentManager fragmentManager = aVar6.f2783q;
                ArrayList<androidx.fragment.app.g.a> arrayList10 = aVar6.f2855a;
                boolean z19 = true;
                for (int size4 = arrayList10.size() - 1; size4 >= 0; size4--) {
                    androidx.fragment.app.g.a aVar7 = arrayList10.get(size4);
                    androidx.fragment.app.c cVar7 = aVar7.f2871b;
                    if (cVar7 != null) {
                        if (cVar7.J != null) {
                            cVar7.g().f2831a = z19;
                        }
                        int i25 = aVar6.f2860f;
                        int i26 = 8194;
                        if (i25 != 4097) {
                            if (i25 != 8194) {
                                i26 = 4100;
                                if (i25 != 8197) {
                                    i26 = i25 != 4099 ? i25 != 4100 ? 0 : 8197 : 4099;
                                }
                            } else {
                                i26 = 4097;
                            }
                        }
                        if (cVar7.J != null || i26 != 0) {
                            cVar7.g();
                            cVar7.J.f2836f = i26;
                        }
                        cVar7.g();
                        cVar7.J.getClass();
                    }
                    switch (aVar7.f2870a) {
                        case 1:
                            cVar7.N(aVar7.f2873d, aVar7.f2874e, aVar7.f2875f, aVar7.f2876g);
                            z19 = true;
                            fragmentManager.a0(cVar7, true);
                            fragmentManager.V(cVar7);
                            break;
                        case 2:
                        default:
                            throw new IllegalArgumentException(str + aVar7.f2870a);
                        case 3:
                            cVar7.N(aVar7.f2873d, aVar7.f2874e, aVar7.f2875f, aVar7.f2876g);
                            fragmentManager.a(cVar7);
                            z19 = true;
                            break;
                        case 4:
                            cVar7.N(aVar7.f2873d, aVar7.f2874e, aVar7.f2875f, aVar7.f2876g);
                            fragmentManager.getClass();
                            e0(cVar7);
                            z19 = true;
                            break;
                        case 5:
                            cVar7.N(aVar7.f2873d, aVar7.f2874e, aVar7.f2875f, aVar7.f2876g);
                            fragmentManager.a0(cVar7, true);
                            fragmentManager.K(cVar7);
                            z19 = true;
                            break;
                        case 6:
                            cVar7.N(aVar7.f2873d, aVar7.f2874e, aVar7.f2875f, aVar7.f2876g);
                            fragmentManager.c(cVar7);
                            z19 = true;
                            break;
                        case 7:
                            cVar7.N(aVar7.f2873d, aVar7.f2874e, aVar7.f2875f, aVar7.f2876g);
                            fragmentManager.a0(cVar7, true);
                            fragmentManager.h(cVar7);
                            z19 = true;
                            break;
                        case 8:
                            fragmentManager.c0(null);
                            z19 = true;
                            break;
                        case 9:
                            fragmentManager.c0(cVar7);
                            z19 = true;
                            break;
                        case 10:
                            fragmentManager.b0(cVar7, aVar7.f2877h);
                            z19 = true;
                            break;
                    }
                }
            } else {
                aVar6.e(1);
                FragmentManager fragmentManager2 = aVar6.f2783q;
                ArrayList<androidx.fragment.app.g.a> arrayList11 = aVar6.f2855a;
                int size5 = arrayList11.size();
                int i27 = 0;
                while (i27 < size5) {
                    androidx.fragment.app.g.a aVar8 = arrayList11.get(i27);
                    androidx.fragment.app.c cVar8 = aVar8.f2871b;
                    if (cVar8 != null) {
                        if (cVar8.J != null) {
                            cVar8.g().f2831a = false;
                        }
                        int i28 = aVar6.f2860f;
                        if (cVar8.J != null || i28 != 0) {
                            cVar8.g();
                            cVar8.J.f2836f = i28;
                        }
                        cVar8.g();
                        cVar8.J.getClass();
                    }
                    switch (aVar8.f2870a) {
                        case 1:
                            cVar8.N(aVar8.f2873d, aVar8.f2874e, aVar8.f2875f, aVar8.f2876g);
                            fragmentManager2.a0(cVar8, false);
                            fragmentManager2.a(cVar8);
                            i27++;
                            str = str;
                            break;
                        case 2:
                        default:
                            throw new IllegalArgumentException(str + aVar8.f2870a);
                        case 3:
                            cVar8.N(aVar8.f2873d, aVar8.f2874e, aVar8.f2875f, aVar8.f2876g);
                            fragmentManager2.V(cVar8);
                            i27++;
                            str = str;
                            break;
                        case 4:
                            cVar8.N(aVar8.f2873d, aVar8.f2874e, aVar8.f2875f, aVar8.f2876g);
                            fragmentManager2.K(cVar8);
                            i27++;
                            str = str;
                            break;
                        case 5:
                            cVar8.N(aVar8.f2873d, aVar8.f2874e, aVar8.f2875f, aVar8.f2876g);
                            fragmentManager2.a0(cVar8, false);
                            e0(cVar8);
                            i27++;
                            str = str;
                            break;
                        case 6:
                            cVar8.N(aVar8.f2873d, aVar8.f2874e, aVar8.f2875f, aVar8.f2876g);
                            fragmentManager2.h(cVar8);
                            i27++;
                            str = str;
                            break;
                        case 7:
                            cVar8.N(aVar8.f2873d, aVar8.f2874e, aVar8.f2875f, aVar8.f2876g);
                            fragmentManager2.a0(cVar8, false);
                            fragmentManager2.c(cVar8);
                            i27++;
                            str = str;
                            break;
                        case 8:
                            fragmentManager2.c0(cVar8);
                            i27++;
                            str = str;
                            break;
                        case 9:
                            fragmentManager2.c0(null);
                            i27++;
                            str = str;
                            break;
                        case 10:
                            fragmentManager2.b0(cVar8, aVar8.f2878i);
                            i27++;
                            str = str;
                            break;
                    }
                }
            }
            i24++;
            str = str;
        }
        boolean zBooleanValue = arrayList2.get(i11 - 1).booleanValue();
        if (z18 && !arrayList3.isEmpty()) {
            LinkedHashSet<androidx.fragment.app.c> linkedHashSet = new LinkedHashSet();
            int size6 = arrayList.size();
            int i29 = 0;
            while (i29 < size6) {
                androidx.fragment.app.a aVar9 = arrayList.get(i29);
                i29++;
                linkedHashSet.addAll(G(aVar9));
            }
            if (this.f2729h == null) {
                int size7 = arrayList3.size();
                int i30 = 0;
                while (i30 < size7) {
                    k kVar = arrayList3.get(i30);
                    i30++;
                    k kVar2 = kVar;
                    for (androidx.fragment.app.c cVar9 : linkedHashSet) {
                        kVar2.c();
                    }
                }
                int size8 = arrayList3.size();
                int i31 = 0;
                while (i31 < size8) {
                    k kVar3 = arrayList3.get(i31);
                    i31++;
                    k kVar4 = kVar3;
                    for (androidx.fragment.app.c cVar10 : linkedHashSet) {
                        kVar4.a();
                    }
                }
            }
        }
        for (int i32 = i10; i32 < i11; i32++) {
            androidx.fragment.app.a aVar10 = arrayList.get(i32);
            if (zBooleanValue) {
                for (int size9 = aVar10.f2855a.size() - 1; size9 >= 0; size9--) {
                    androidx.fragment.app.c cVar11 = aVar10.f2855a.get(size9).f2871b;
                    if (cVar11 != null) {
                        g(cVar11).k();
                    }
                }
            } else {
                ArrayList<androidx.fragment.app.g.a> arrayList12 = aVar10.f2855a;
                int size10 = arrayList12.size();
                int i33 = 0;
                while (i33 < size10) {
                    androidx.fragment.app.g.a aVar11 = arrayList12.get(i33);
                    i33++;
                    androidx.fragment.app.c cVar12 = aVar11.f2871b;
                    if (cVar12 != null) {
                        g(cVar12).k();
                    }
                }
            }
        }
        Q(this.u, true);
        int i34 = i10;
        for (androidx.fragment.app.h hVar : f(arrayList, i34, i11)) {
            hVar.f2882d = zBooleanValue;
            synchronized (hVar.f2880b) {
                try {
                    hVar.j();
                    ArrayList arrayList13 = hVar.f2880b;
                    ListIterator listIterator = arrayList13.listIterator(arrayList13.size());
                    while (true) {
                        if (!listIterator.hasPrevious()) {
                            obj = null;
                            break;
                        }
                        Object objPrevious = listIterator.previous();
                        androidx.fragment.app.h.c cVar13 = (androidx.fragment.app.h.c) objPrevious;
                        View view = cVar13.f2889c.G;
                        if (view.getAlpha() == 0.0f && view.getVisibility() == 0) {
                            bVar = androidx.fragment.app.h.c.b.f2904d;
                        } else {
                            int visibility = view.getVisibility();
                            if (visibility == 0) {
                                bVar = androidx.fragment.app.h.c.b.f2902b;
                            } else if (visibility == 4) {
                                bVar = androidx.fragment.app.h.c.b.f2904d;
                            } else {
                                if (visibility != 8) {
                                    throw new IllegalArgumentException("Unknown visibility " + visibility);
                                }
                                bVar = androidx.fragment.app.h.c.b.f2903c;
                            }
                        }
                        androidx.fragment.app.h.c.b bVar2 = cVar13.f2887a;
                        androidx.fragment.app.h.c.b bVar3 = androidx.fragment.app.h.c.b.f2902b;
                        if (bVar2 == bVar3 && bVar != bVar3) {
                            obj = objPrevious;
                            break;
                        }
                    }
                    hVar.f2883e = false;
                    cc.r rVar = cc.r.f5602a;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            hVar.e();
        }
        while (i34 < i11) {
            androidx.fragment.app.a aVar12 = arrayList.get(i34);
            if (arrayList2.get(i34).booleanValue() && aVar12.f2785s >= 0) {
                aVar12.f2785s = -1;
            }
            if (aVar12.f2869p != null) {
                for (int i35 = 0; i35 < aVar12.f2869p.size(); i35++) {
                    aVar12.f2869p.get(i35).run();
                }
                aVar12.f2869p = null;
            }
            i34++;
        }
        if (z18) {
            for (int i36 = 0; i36 < arrayList3.size(); i36++) {
                arrayList3.get(i36).onBackStackChanged();
            }
        }
    }

    public final androidx.fragment.app.c D(int i10) {
        s sVar = this.f2724c;
        ArrayList<androidx.fragment.app.c> arrayList = sVar.f25480a;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            androidx.fragment.app.c cVar = arrayList.get(size);
            if (cVar != null && cVar.f2825x == i10) {
                return cVar;
            }
        }
        for (androidx.fragment.app.f fVar : sVar.f25481b.values()) {
            if (fVar != null) {
                androidx.fragment.app.c cVar2 = fVar.f2851c;
                if (cVar2.f2825x == i10) {
                    return cVar2;
                }
            }
        }
        return null;
    }

    public final androidx.fragment.app.c E(String str) {
        s sVar = this.f2724c;
        ArrayList<androidx.fragment.app.c> arrayList = sVar.f25480a;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            androidx.fragment.app.c cVar = arrayList.get(size);
            if (cVar != null && str.equals(cVar.f2827z)) {
                return cVar;
            }
        }
        for (androidx.fragment.app.f fVar : sVar.f25481b.values()) {
            if (fVar != null) {
                androidx.fragment.app.c cVar2 = fVar.f2851c;
                if (str.equals(cVar2.f2827z)) {
                    return cVar2;
                }
            }
        }
        return null;
    }

    public final void F() {
        for (androidx.fragment.app.h hVar : e()) {
            if (hVar.f2883e) {
                if (L(2)) {
                    Log.v("FragmentManager", "SpecialEffectsController: Forcing postponed operations");
                }
                hVar.f2883e = false;
                hVar.e();
            }
        }
    }

    public final ViewGroup H(androidx.fragment.app.c cVar) {
        ViewGroup viewGroup = cVar.F;
        if (viewGroup != null) {
            return viewGroup;
        }
        if (cVar.f2826y <= 0 || !this.f2742w.q()) {
            return null;
        }
        View viewN = this.f2742w.n(cVar.f2826y);
        if (viewN instanceof ViewGroup) {
            return (ViewGroup) viewN;
        }
        return null;
    }

    public final androidx.fragment.app.e I() {
        androidx.fragment.app.c cVar = this.f2743x;
        return cVar != null ? cVar.f2822t.I() : this.f2745z;
    }

    public final v J() {
        androidx.fragment.app.c cVar = this.f2743x;
        return cVar != null ? cVar.f2822t.J() : this.A;
    }

    public final void K(androidx.fragment.app.c cVar) {
        if (L(2)) {
            Log.v("FragmentManager", "hide: " + cVar);
        }
        if (cVar.A) {
            return;
        }
        cVar.A = true;
        cVar.K = true ^ cVar.K;
        d0(cVar);
    }

    public final boolean N() {
        androidx.fragment.app.c cVar = this.f2743x;
        if (cVar == null) {
            return true;
        }
        return cVar.q() && this.f2743x.l().N();
    }

    public final void Q(int i10, boolean z10) {
        j1.h<?> hVar;
        if (this.f2741v == null && i10 != -1) {
            throw new IllegalStateException("No activity");
        }
        if (z10 || i10 != this.u) {
            this.u = i10;
            s sVar = this.f2724c;
            HashMap<String, androidx.fragment.app.f> map = sVar.f25481b;
            ArrayList<androidx.fragment.app.c> arrayList = sVar.f25480a;
            int size = arrayList.size();
            int i11 = 0;
            while (i11 < size) {
                androidx.fragment.app.c cVar = arrayList.get(i11);
                i11++;
                androidx.fragment.app.f fVar = map.get(cVar.f2808e);
                if (fVar != null) {
                    fVar.k();
                }
            }
            for (androidx.fragment.app.f fVar2 : map.values()) {
                if (fVar2 != null) {
                    fVar2.k();
                    androidx.fragment.app.c cVar2 = fVar2.f2851c;
                    if (cVar2.f2814l && !cVar2.s()) {
                        sVar.h(fVar2);
                    }
                }
            }
            f0();
            if (this.F && (hVar = this.f2741v) != null && this.u == 7) {
                hVar.v();
                this.F = false;
            }
        }
    }

    public final void R() {
        if (this.f2741v == null) {
            return;
        }
        this.G = false;
        this.H = false;
        this.N.f25479i = false;
        for (androidx.fragment.app.c cVar : this.f2724c.f()) {
            if (cVar != null) {
                cVar.f2823v.R();
            }
        }
    }

    public final boolean S() {
        return T(-1, 0);
    }

    public final boolean T(int i10, int i11) {
        A(false);
        z(true);
        androidx.fragment.app.c cVar = this.f2744y;
        if (cVar != null && i10 < 0 && cVar.i().S()) {
            return true;
        }
        boolean zU = U(this.K, this.L, i10, i11);
        if (zU) {
            this.f2723b = true;
            try {
                W(this.K, this.L);
                d();
            } catch (Throwable th2) {
                d();
                throw th2;
            }
        }
        h0();
        v();
        this.f2724c.f25481b.values().removeAll(Collections.singleton(null));
        return zU;
    }

    public final boolean U(ArrayList arrayList, ArrayList arrayList2, int i10, int i11) {
        boolean z10 = (i11 & 1) != 0;
        int size = -1;
        if (!this.f2725d.isEmpty()) {
            if (i10 < 0) {
                size = z10 ? 0 : this.f2725d.size() - 1;
            } else {
                int size2 = this.f2725d.size() - 1;
                while (size2 >= 0) {
                    androidx.fragment.app.a aVar = this.f2725d.get(size2);
                    if (i10 >= 0 && i10 == aVar.f2785s) {
                        break;
                    }
                    size2--;
                }
                if (size2 < 0) {
                    size = size2;
                } else if (z10) {
                    size = size2;
                    while (size > 0) {
                        androidx.fragment.app.a aVar2 = this.f2725d.get(size - 1);
                        if (i10 < 0 || i10 != aVar2.f2785s) {
                            break;
                        }
                        size--;
                    }
                } else if (size2 != this.f2725d.size() - 1) {
                    size = size2 + 1;
                }
            }
        }
        if (size < 0) {
            return false;
        }
        for (int size3 = this.f2725d.size() - 1; size3 >= size; size3--) {
            arrayList.add(this.f2725d.remove(size3));
            arrayList2.add(Boolean.TRUE);
        }
        return true;
    }

    public final void V(androidx.fragment.app.c cVar) {
        if (L(2)) {
            Log.v("FragmentManager", "remove: " + cVar + " nesting=" + cVar.f2821s);
        }
        boolean zS = cVar.s();
        if (cVar.B && zS) {
            return;
        }
        s sVar = this.f2724c;
        synchronized (sVar.f25480a) {
            sVar.f25480a.remove(cVar);
        }
        cVar.f2813k = false;
        if (M(cVar)) {
            this.F = true;
        }
        cVar.f2814l = true;
        d0(cVar);
    }

    public final void W(ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2) {
        if (arrayList.isEmpty()) {
            return;
        }
        if (arrayList.size() != arrayList2.size()) {
            throw new IllegalStateException("Internal error with the back stack records");
        }
        int size = arrayList.size();
        int i10 = 0;
        int i11 = 0;
        while (i10 < size) {
            if (!arrayList.get(i10).f2868o) {
                if (i11 != i10) {
                    C(arrayList, arrayList2, i11, i10);
                }
                i11 = i10 + 1;
                if (arrayList2.get(i10).booleanValue()) {
                    while (i11 < size && arrayList2.get(i11).booleanValue() && !arrayList.get(i11).f2868o) {
                        i11++;
                    }
                }
                C(arrayList, arrayList2, i10, i11);
                i10 = i11 - 1;
            }
            i10++;
        }
        if (i11 != size) {
            C(arrayList, arrayList2, i11, size);
        }
    }

    public final void X(Bundle bundle) {
        j1.j jVar;
        int i10;
        Bundle bundle2;
        androidx.fragment.app.f fVar;
        Bundle bundle3;
        Bundle bundle4;
        for (String str : bundle.keySet()) {
            if (str.startsWith("result_") && (bundle4 = bundle.getBundle(str)) != null) {
                bundle4.setClassLoader(this.f2741v.f25461b.getClassLoader());
                this.f2732l.put(str.substring(7), bundle4);
            }
        }
        HashMap map = new HashMap();
        for (String str2 : bundle.keySet()) {
            if (str2.startsWith("fragment_") && (bundle3 = bundle.getBundle(str2)) != null) {
                bundle3.setClassLoader(this.f2741v.f25461b.getClassLoader());
                map.put(str2.substring(9), bundle3);
            }
        }
        s sVar = this.f2724c;
        HashMap<String, Bundle> map2 = sVar.f25482c;
        HashMap<String, androidx.fragment.app.f> map3 = sVar.f25481b;
        map2.clear();
        map2.putAll(map);
        FragmentManagerState fragmentManagerState = (FragmentManagerState) bundle.getParcelable("state");
        if (fragmentManagerState == null) {
            return;
        }
        map3.clear();
        ArrayList<String> arrayList = fragmentManagerState.f2759a;
        int size = arrayList.size();
        int i11 = 0;
        while (true) {
            jVar = this.f2734n;
            if (i11 >= size) {
                break;
            }
            String str3 = arrayList.get(i11);
            i11++;
            Bundle bundleI = sVar.i(null, str3);
            if (bundleI != null) {
                androidx.fragment.app.c cVar = this.N.f25474d.get(((FragmentState) bundleI.getParcelable("state")).f2768b);
                if (cVar != null) {
                    if (L(2)) {
                        i10 = 2;
                        Log.v("FragmentManager", "restoreSaveState: re-attaching retained " + cVar);
                    } else {
                        i10 = 2;
                    }
                    fVar = new androidx.fragment.app.f(jVar, sVar, cVar, bundleI);
                    bundle2 = bundleI;
                } else {
                    i10 = 2;
                    bundle2 = bundleI;
                    fVar = new androidx.fragment.app.f(this.f2734n, this.f2724c, this.f2741v.f25461b.getClassLoader(), I(), bundleI);
                }
                androidx.fragment.app.c cVar2 = fVar.f2851c;
                cVar2.f2805b = bundle2;
                cVar2.f2822t = this;
                if (L(i10)) {
                    Log.v("FragmentManager", "restoreSaveState: active (" + cVar2.f2808e + "): " + cVar2);
                }
                fVar.m(this.f2741v.f25461b.getClassLoader());
                sVar.g(fVar);
                fVar.f2853e = this.u;
            }
        }
        q qVar = this.N;
        qVar.getClass();
        ArrayList arrayList2 = new ArrayList(qVar.f25474d.values());
        int size2 = arrayList2.size();
        int i12 = 0;
        while (i12 < size2) {
            Object obj = arrayList2.get(i12);
            i12++;
            androidx.fragment.app.c cVar3 = (androidx.fragment.app.c) obj;
            if (map3.get(cVar3.f2808e) == null) {
                if (L(2)) {
                    Log.v("FragmentManager", "Discarding retained Fragment " + cVar3 + " that was not found in the set of active Fragments " + fragmentManagerState.f2759a);
                }
                this.N.e(cVar3);
                cVar3.f2822t = this;
                androidx.fragment.app.f fVar2 = new androidx.fragment.app.f(jVar, sVar, cVar3);
                fVar2.f2853e = 1;
                fVar2.k();
                cVar3.f2814l = true;
                fVar2.k();
            }
        }
        ArrayList<String> arrayList3 = fragmentManagerState.f2760b;
        sVar.f25480a.clear();
        if (arrayList3 != null) {
            int size3 = arrayList3.size();
            int i13 = 0;
            while (i13 < size3) {
                String str4 = arrayList3.get(i13);
                i13++;
                String str5 = str4;
                androidx.fragment.app.c cVarB = sVar.b(str5);
                if (cVarB == null) {
                    throw new IllegalStateException(a0.a.b("No instantiated fragment for (", str5, ")"));
                }
                if (L(2)) {
                    Log.v("FragmentManager", "restoreSaveState: added (" + str5 + "): " + cVarB);
                }
                sVar.a(cVarB);
            }
        }
        if (fragmentManagerState.f2761c != null) {
            this.f2725d = new ArrayList<>(fragmentManagerState.f2761c.length);
            int i14 = 0;
            while (true) {
                BackStackRecordState[] backStackRecordStateArr = fragmentManagerState.f2761c;
                if (i14 >= backStackRecordStateArr.length) {
                    break;
                }
                BackStackRecordState backStackRecordState = backStackRecordStateArr[i14];
                ArrayList<String> arrayList4 = backStackRecordState.f2697b;
                androidx.fragment.app.a aVar = new androidx.fragment.app.a(this);
                int[] iArr = backStackRecordState.f2696a;
                int i15 = 0;
                int i16 = 0;
                while (i15 < iArr.length) {
                    androidx.fragment.app.g.a aVar2 = new androidx.fragment.app.g.a();
                    int i17 = i15 + 1;
                    aVar2.f2870a = iArr[i15];
                    if (L(2)) {
                        Log.v("FragmentManager", "Instantiate " + aVar + " op #" + i16 + " base fragment #" + iArr[i17]);
                    }
                    aVar2.f2877h = androidx.lifecycle.k.b.values()[backStackRecordState.f2698c[i16]];
                    aVar2.f2878i = androidx.lifecycle.k.b.values()[backStackRecordState.f2699d[i16]];
                    int i18 = i15 + 2;
                    aVar2.f2872c = iArr[i17] != 0;
                    int i19 = iArr[i18];
                    aVar2.f2873d = i19;
                    int i20 = iArr[i15 + 3];
                    aVar2.f2874e = i20;
                    int i21 = i15 + 5;
                    int i22 = iArr[i15 + 4];
                    aVar2.f2875f = i22;
                    i15 += 6;
                    int[] iArr2 = iArr;
                    int i23 = iArr2[i21];
                    aVar2.f2876g = i23;
                    aVar.f2856b = i19;
                    aVar.f2857c = i20;
                    aVar.f2858d = i22;
                    aVar.f2859e = i23;
                    aVar.b(aVar2);
                    i16++;
                    iArr = iArr2;
                }
                aVar.f2860f = backStackRecordState.f2700e;
                aVar.f2862h = backStackRecordState.f2701f;
                aVar.f2861g = true;
                aVar.f2863i = backStackRecordState.f2703h;
                aVar.j = backStackRecordState.f2704i;
                aVar.f2864k = backStackRecordState.j;
                aVar.f2865l = backStackRecordState.f2705k;
                aVar.f2866m = backStackRecordState.f2706l;
                aVar.f2867n = backStackRecordState.f2707m;
                aVar.f2868o = backStackRecordState.f2708n;
                aVar.f2785s = backStackRecordState.f2702g;
                for (int i24 = 0; i24 < arrayList4.size(); i24++) {
                    String str6 = arrayList4.get(i24);
                    if (str6 != null) {
                        aVar.f2855a.get(i24).f2871b = sVar.b(str6);
                    }
                }
                aVar.e(1);
                if (L(2)) {
                    StringBuilder sbB = androidx.appcompat.widget.p.b(i14, "restoreAllState: back stack #", " (index ");
                    sbB.append(aVar.f2785s);
                    sbB.append("): ");
                    sbB.append(aVar);
                    Log.v("FragmentManager", sbB.toString());
                    PrintWriter printWriter = new PrintWriter(new j1.u());
                    aVar.g("  ", printWriter, false);
                    printWriter.close();
                }
                this.f2725d.add(aVar);
                i14++;
            }
        } else {
            this.f2725d = new ArrayList<>();
        }
        this.j.set(fragmentManagerState.f2762d);
        String str7 = fragmentManagerState.f2763e;
        if (str7 != null) {
            androidx.fragment.app.c cVarB2 = sVar.b(str7);
            this.f2744y = cVarB2;
            r(cVarB2);
        }
        ArrayList<String> arrayList5 = fragmentManagerState.f2764f;
        if (arrayList5 != null) {
            for (int i25 = 0; i25 < arrayList5.size(); i25++) {
                this.f2731k.put(arrayList5.get(i25), fragmentManagerState.f2765g.get(i25));
            }
        }
        this.E = new ArrayDeque<>(fragmentManagerState.f2766h);
    }

    public final Bundle Y() {
        int i10;
        BackStackRecordState[] backStackRecordStateArr;
        ArrayList<String> arrayList;
        Bundle bundle;
        Bundle bundle2 = new Bundle();
        F();
        x();
        A(true);
        this.G = true;
        this.N.f25479i = true;
        s sVar = this.f2724c;
        sVar.getClass();
        HashMap<String, androidx.fragment.app.f> map = sVar.f25481b;
        ArrayList<String> arrayList2 = new ArrayList<>(map.size());
        Iterator<androidx.fragment.app.f> it = map.values().iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            androidx.fragment.app.f next = it.next();
            if (next != null) {
                androidx.fragment.app.c cVar = next.f2851c;
                String str = cVar.f2808e;
                Bundle bundle3 = new Bundle();
                androidx.fragment.app.c cVar2 = next.f2851c;
                if (cVar2.f2804a == -1 && (bundle = cVar2.f2805b) != null) {
                    bundle3.putAll(bundle);
                }
                bundle3.putParcelable("state", new FragmentState(cVar2));
                if (cVar2.f2804a > -1) {
                    Bundle bundle4 = new Bundle();
                    cVar2.E(bundle4);
                    if (!bundle4.isEmpty()) {
                        bundle3.putBundle("savedInstanceState", bundle4);
                    }
                    next.f2849a.j(false);
                    Bundle bundle5 = new Bundle();
                    cVar2.R.c(bundle5);
                    if (!bundle5.isEmpty()) {
                        bundle3.putBundle("registryState", bundle5);
                    }
                    Bundle bundleY = cVar2.f2823v.Y();
                    if (!bundleY.isEmpty()) {
                        bundle3.putBundle("childFragmentManager", bundleY);
                    }
                    if (cVar2.G != null) {
                        next.o();
                    }
                    SparseArray<Parcelable> sparseArray = cVar2.f2806c;
                    if (sparseArray != null) {
                        bundle3.putSparseParcelableArray("viewState", sparseArray);
                    }
                    Bundle bundle6 = cVar2.f2807d;
                    if (bundle6 != null) {
                        bundle3.putBundle("viewRegistryState", bundle6);
                    }
                }
                Bundle bundle7 = cVar2.f2809f;
                if (bundle7 != null) {
                    bundle3.putBundle("arguments", bundle7);
                }
                sVar.i(bundle3, str);
                arrayList2.add(cVar.f2808e);
                if (L(2)) {
                    Log.v("FragmentManager", "Saved state of " + cVar + ": " + cVar.f2805b);
                }
            }
        }
        HashMap<String, Bundle> map2 = this.f2724c.f25482c;
        if (!map2.isEmpty()) {
            s sVar2 = this.f2724c;
            synchronized (sVar2.f25480a) {
                try {
                    backStackRecordStateArr = null;
                    if (sVar2.f25480a.isEmpty()) {
                        arrayList = null;
                    } else {
                        arrayList = new ArrayList<>(sVar2.f25480a.size());
                        ArrayList<androidx.fragment.app.c> arrayList3 = sVar2.f25480a;
                        int size = arrayList3.size();
                        int i11 = 0;
                        while (i11 < size) {
                            androidx.fragment.app.c cVar3 = arrayList3.get(i11);
                            i11++;
                            androidx.fragment.app.c cVar4 = cVar3;
                            arrayList.add(cVar4.f2808e);
                            if (L(2)) {
                                Log.v("FragmentManager", "saveAllState: adding fragment (" + cVar4.f2808e + "): " + cVar4);
                            }
                        }
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            int size2 = this.f2725d.size();
            if (size2 > 0) {
                backStackRecordStateArr = new BackStackRecordState[size2];
                for (i10 = 0; i10 < size2; i10++) {
                    backStackRecordStateArr[i10] = new BackStackRecordState(this.f2725d.get(i10));
                    if (L(2)) {
                        StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "saveAllState: adding back stack #", ": ");
                        sbB.append(this.f2725d.get(i10));
                        Log.v("FragmentManager", sbB.toString());
                    }
                }
            }
            FragmentManagerState fragmentManagerState = new FragmentManagerState();
            fragmentManagerState.f2759a = arrayList2;
            fragmentManagerState.f2760b = arrayList;
            fragmentManagerState.f2761c = backStackRecordStateArr;
            fragmentManagerState.f2762d = this.j.get();
            androidx.fragment.app.c cVar5 = this.f2744y;
            if (cVar5 != null) {
                fragmentManagerState.f2763e = cVar5.f2808e;
            }
            fragmentManagerState.f2764f.addAll(this.f2731k.keySet());
            fragmentManagerState.f2765g.addAll(this.f2731k.values());
            fragmentManagerState.f2766h = new ArrayList<>(this.E);
            bundle2.putParcelable("state", fragmentManagerState);
            for (String str2 : this.f2732l.keySet()) {
                bundle2.putBundle(y.e("result_", str2), this.f2732l.get(str2));
            }
            for (String str3 : map2.keySet()) {
                bundle2.putBundle(y.e("fragment_", str3), map2.get(str3));
            }
        } else if (L(2)) {
            Log.v("FragmentManager", "saveAllState: no fragments!");
            return bundle2;
        }
        return bundle2;
    }

    public final void Z() {
        synchronized (this.f2722a) {
            try {
                if (this.f2722a.size() == 1) {
                    this.f2741v.f25462c.removeCallbacks(this.O);
                    this.f2741v.f25462c.post(this.O);
                    h0();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final androidx.fragment.app.f a(androidx.fragment.app.c cVar) {
        String str = cVar.M;
        if (str != null) {
            k1.b.c(cVar, str);
        }
        if (L(2)) {
            Log.v("FragmentManager", "add: " + cVar);
        }
        androidx.fragment.app.f fVarG = g(cVar);
        cVar.f2822t = this;
        s sVar = this.f2724c;
        sVar.g(fVarG);
        if (!cVar.B) {
            sVar.a(cVar);
            cVar.f2814l = false;
            if (cVar.G == null) {
                cVar.K = false;
            }
            if (M(cVar)) {
                this.F = true;
            }
        }
        return fVarG;
    }

    public final void a0(androidx.fragment.app.c cVar, boolean z10) {
        ViewGroup viewGroupH = H(cVar);
        if (viewGroupH == null || !(viewGroupH instanceof FragmentContainerView)) {
            return;
        }
        ((FragmentContainerView) viewGroupH).setDrawDisappearingViewsLast(!z10);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void b(j1.h<?> hVar, k7.c cVar, androidx.fragment.app.c cVar2) {
        p0 p0VarB;
        androidx.lifecycle.r rVar;
        if (this.f2741v != null) {
            throw new IllegalStateException("Already attached");
        }
        this.f2741v = hVar;
        this.f2742w = cVar;
        this.f2743x = cVar2;
        CopyOnWriteArrayList<r> copyOnWriteArrayList = this.f2735o;
        if (cVar2 != null) {
            copyOnWriteArrayList.add(new g(cVar2));
        } else if (hVar instanceof r) {
            copyOnWriteArrayList.add((r) hVar);
        }
        if (this.f2743x != null) {
            h0();
        }
        if (hVar instanceof x) {
            x xVar = (x) hVar;
            u onBackPressedDispatcher = xVar.getOnBackPressedDispatcher();
            this.f2728g = onBackPressedDispatcher;
            if (cVar2 != null) {
                rVar = xVar;
                rVar = cVar2;
            }
            rVar = xVar;
            onBackPressedDispatcher.a(rVar, this.f2730i);
        }
        if (cVar2 != null) {
            q qVar = cVar2.f2822t.N;
            HashMap<String, q> map = qVar.f25475e;
            q qVar2 = map.get(cVar2.f2808e);
            if (qVar2 == null) {
                qVar2 = new q(qVar.f25477g);
                map.put(cVar2.f2808e, qVar2);
            }
            this.N = qVar2;
        } else if (hVar instanceof x0) {
            w0 viewModelStore = ((x0) hVar).getViewModelStore();
            m1.a.C0275a c0275a = m1.a.C0275a.f28015b;
            String canonicalName = q.class.getCanonicalName();
            if (canonicalName == null) {
                throw new IllegalArgumentException("Local and anonymous classes can not be ViewModels");
            }
            String strConcat = "androidx.lifecycle.ViewModelProvider.DefaultKey:".concat(canonicalName);
            p0 p0Var = (p0) viewModelStore.f3019a.get(strConcat);
            boolean zIsInstance = q.class.isInstance(p0Var);
            q.a aVar = q.j;
            if (!zIsInstance) {
                m1.b bVar = new m1.b(c0275a);
                bVar.a(t0.f2998a, strConcat);
                try {
                    p0VarB = aVar.a(q.class, bVar);
                } catch (AbstractMethodError unused) {
                    p0VarB = aVar.b(q.class);
                }
                p0Var = p0VarB;
                p0 p0Var2 = (p0) viewModelStore.f3019a.put(strConcat, p0Var);
                if (p0Var2 != null) {
                    p0Var2.b();
                }
            }
            this.N = (q) p0Var;
        } else {
            this.N = new q(false);
        }
        q qVar3 = this.N;
        qVar3.f25479i = this.G || this.H;
        this.f2724c.f25483d = qVar3;
        qe.k kVar = this.f2741v;
        if ((kVar instanceof y1.e) && cVar2 == null) {
            y1.c savedStateRegistry = ((y1.e) kVar).getSavedStateRegistry();
            final p pVar = (p) this;
            savedStateRegistry.c("android:support:fragments", new y1.c.b() { // from class: j1.o
                @Override // y1.c.b
                public final Bundle a() {
                    return pVar.Y();
                }
            });
            Bundle bundleA = savedStateRegistry.a("android:support:fragments");
            if (bundleA != null) {
                X(bundleA);
            }
        }
        qe.k kVar2 = this.f2741v;
        if (kVar2 instanceof g.h) {
            g.d activityResultRegistry = ((g.h) kVar2).getActivityResultRegistry();
            String strE = y.e("FragmentManager:", cVar2 != null ? a0.a.c(new StringBuilder(), cVar2.f2808e, ":") : "");
            p pVar2 = (p) this;
            this.B = activityResultRegistry.c(a9.a.d(strE, "StartActivityForResult"), new h.c(), new h(pVar2));
            this.C = activityResultRegistry.c(a9.a.d(strE, "StartIntentSenderForResult"), new j(), new i(pVar2));
            this.D = activityResultRegistry.c(a9.a.d(strE, "RequestPermissions"), new h.b(), new a(pVar2));
        }
        qe.k kVar3 = this.f2741v;
        if (kVar3 instanceof j0.b) {
            ((j0.b) kVar3).addOnConfigurationChangedListener(this.f2736p);
        }
        qe.k kVar4 = this.f2741v;
        if (kVar4 instanceof j0.c) {
            ((j0.c) kVar4).addOnTrimMemoryListener(this.f2737q);
        }
        qe.k kVar5 = this.f2741v;
        if (kVar5 instanceof h0.r) {
            ((h0.r) kVar5).addOnMultiWindowModeChangedListener(this.f2738r);
        }
        qe.k kVar6 = this.f2741v;
        if (kVar6 instanceof h0.s) {
            ((h0.s) kVar6).addOnPictureInPictureModeChangedListener(this.f2739s);
        }
        qe.k kVar7 = this.f2741v;
        if ((kVar7 instanceof t0.i) && cVar2 == null) {
            ((t0.i) kVar7).addMenuProvider(this.f2740t);
        }
    }

    public final void b0(androidx.fragment.app.c cVar, androidx.lifecycle.k.b bVar) {
        if (cVar.equals(this.f2724c.b(cVar.f2808e)) && (cVar.u == null || cVar.f2822t == this)) {
            cVar.N = bVar;
            return;
        }
        throw new IllegalArgumentException("Fragment " + cVar + " is not an active fragment of FragmentManager " + this);
    }

    public final void c(androidx.fragment.app.c cVar) {
        if (L(2)) {
            Log.v("FragmentManager", "attach: " + cVar);
        }
        if (cVar.B) {
            cVar.B = false;
            if (cVar.f2813k) {
                return;
            }
            this.f2724c.a(cVar);
            if (L(2)) {
                Log.v("FragmentManager", "add from attach: " + cVar);
            }
            if (M(cVar)) {
                this.F = true;
            }
        }
    }

    public final void c0(androidx.fragment.app.c cVar) {
        if (cVar != null) {
            if (!cVar.equals(this.f2724c.b(cVar.f2808e)) || (cVar.u != null && cVar.f2822t != this)) {
                throw new IllegalArgumentException("Fragment " + cVar + " is not an active fragment of FragmentManager " + this);
            }
        }
        androidx.fragment.app.c cVar2 = this.f2744y;
        this.f2744y = cVar;
        r(cVar2);
        r(this.f2744y);
    }

    public final void d() {
        this.f2723b = false;
        this.L.clear();
        this.K.clear();
    }

    public final void d0(androidx.fragment.app.c cVar) {
        ViewGroup viewGroupH = H(cVar);
        if (viewGroupH != null) {
            androidx.fragment.app.c.d dVar = cVar.J;
            if ((dVar == null ? 0 : dVar.f2835e) + (dVar == null ? 0 : dVar.f2834d) + (dVar == null ? 0 : dVar.f2833c) + (dVar == null ? 0 : dVar.f2832b) > 0) {
                if (viewGroupH.getTag(R.id.visible_removing_fragment_view_tag) == null) {
                    viewGroupH.setTag(R.id.visible_removing_fragment_view_tag, cVar);
                }
                androidx.fragment.app.c cVar2 = (androidx.fragment.app.c) viewGroupH.getTag(R.id.visible_removing_fragment_view_tag);
                androidx.fragment.app.c.d dVar2 = cVar.J;
                boolean z10 = dVar2 != null ? dVar2.f2831a : false;
                if (cVar2.J == null) {
                    return;
                }
                cVar2.g().f2831a = z10;
            }
        }
    }

    public final HashSet e() {
        Object bVar;
        HashSet hashSet = new HashSet();
        ArrayList arrayListD = this.f2724c.d();
        int size = arrayListD.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayListD.get(i10);
            i10++;
            ViewGroup viewGroup = ((androidx.fragment.app.f) obj).f2851c.F;
            if (viewGroup != null) {
                v vVarJ = J();
                Object tag = viewGroup.getTag(R.id.special_effects_controller_view_tag);
                if (tag instanceof androidx.fragment.app.h) {
                    bVar = (androidx.fragment.app.h) tag;
                } else {
                    ((e) vVarJ).getClass();
                    bVar = new androidx.fragment.app.b(viewGroup);
                    viewGroup.setTag(R.id.special_effects_controller_view_tag, bVar);
                }
                hashSet.add(bVar);
            }
        }
        return hashSet;
    }

    public final HashSet f(ArrayList arrayList, int i10, int i11) {
        ViewGroup viewGroup;
        Object bVar;
        HashSet hashSet = new HashSet();
        while (i10 < i11) {
            ArrayList<androidx.fragment.app.g.a> arrayList2 = ((androidx.fragment.app.a) arrayList.get(i10)).f2855a;
            int size = arrayList2.size();
            int i12 = 0;
            while (i12 < size) {
                androidx.fragment.app.g.a aVar = arrayList2.get(i12);
                i12++;
                androidx.fragment.app.c cVar = aVar.f2871b;
                if (cVar != null && (viewGroup = cVar.F) != null) {
                    v vVarJ = J();
                    Object tag = viewGroup.getTag(R.id.special_effects_controller_view_tag);
                    if (tag instanceof androidx.fragment.app.h) {
                        bVar = (androidx.fragment.app.h) tag;
                    } else {
                        ((e) vVarJ).getClass();
                        bVar = new androidx.fragment.app.b(viewGroup);
                        viewGroup.setTag(R.id.special_effects_controller_view_tag, bVar);
                    }
                    hashSet.add(bVar);
                }
            }
            i10++;
        }
        return hashSet;
    }

    public final void f0() {
        ArrayList arrayListD = this.f2724c.d();
        int size = arrayListD.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayListD.get(i10);
            i10++;
            androidx.fragment.app.f fVar = (androidx.fragment.app.f) obj;
            androidx.fragment.app.c cVar = fVar.f2851c;
            if (cVar.H) {
                if (this.f2723b) {
                    this.J = true;
                } else {
                    cVar.H = false;
                    fVar.k();
                }
            }
        }
    }

    public final androidx.fragment.app.f g(androidx.fragment.app.c cVar) {
        String str = cVar.f2808e;
        s sVar = this.f2724c;
        androidx.fragment.app.f fVar = sVar.f25481b.get(str);
        if (fVar != null) {
            return fVar;
        }
        androidx.fragment.app.f fVar2 = new androidx.fragment.app.f(this.f2734n, sVar, cVar);
        fVar2.m(this.f2741v.f25461b.getClassLoader());
        fVar2.f2853e = this.u;
        return fVar2;
    }

    public final void g0(IllegalStateException illegalStateException) {
        Log.e("FragmentManager", illegalStateException.getMessage());
        Log.e("FragmentManager", "Activity state:");
        PrintWriter printWriter = new PrintWriter(new j1.u());
        j1.h<?> hVar = this.f2741v;
        if (hVar != null) {
            try {
                hVar.s(printWriter, new String[0]);
                throw illegalStateException;
            } catch (Exception e10) {
                Log.e("FragmentManager", "Failed dumping state", e10);
                throw illegalStateException;
            }
        }
        try {
            w("  ", null, printWriter, new String[0]);
            throw illegalStateException;
        } catch (Exception e11) {
            Log.e("FragmentManager", "Failed dumping state", e11);
            throw illegalStateException;
        }
    }

    public final void h(androidx.fragment.app.c cVar) {
        if (L(2)) {
            Log.v("FragmentManager", "detach: " + cVar);
        }
        if (cVar.B) {
            return;
        }
        cVar.B = true;
        if (cVar.f2813k) {
            if (L(2)) {
                Log.v("FragmentManager", "remove from detach: " + cVar);
            }
            s sVar = this.f2724c;
            synchronized (sVar.f25480a) {
                sVar.f25480a.remove(cVar);
            }
            cVar.f2813k = false;
            if (M(cVar)) {
                this.F = true;
            }
            d0(cVar);
        }
    }

    /* JADX WARN: Type inference failed for: r0v6, types: [kotlin.jvm.internal.k, pc.a] */
    /* JADX WARN: Type inference failed for: r1v8, types: [kotlin.jvm.internal.k, pc.a] */
    public final void h0() {
        synchronized (this.f2722a) {
            try {
                if (!this.f2722a.isEmpty()) {
                    b bVar = this.f2730i;
                    bVar.f21891a = true;
                    ?? r10 = bVar.f21893c;
                    if (r10 != 0) {
                        r10.invoke();
                    }
                    if (L(3)) {
                        toString();
                    }
                    return;
                }
                boolean z10 = this.f2725d.size() + (this.f2729h != null ? 1 : 0) > 0 && P(this.f2743x);
                if (L(3)) {
                    toString();
                }
                b bVar2 = this.f2730i;
                bVar2.f21891a = z10;
                ?? r11 = bVar2.f21893c;
                if (r11 != 0) {
                    r11.invoke();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void i(boolean z10, Configuration configuration) {
        if (z10 && (this.f2741v instanceof j0.b)) {
            g0(new IllegalStateException("Do not call dispatchConfigurationChanged() on host. Host implements OnConfigurationChangedProvider and automatically dispatches configuration changes to fragments."));
            throw null;
        }
        for (androidx.fragment.app.c cVar : this.f2724c.f()) {
            if (cVar != null) {
                cVar.onConfigurationChanged(configuration);
                if (z10) {
                    cVar.f2823v.i(true, configuration);
                }
            }
        }
    }

    public final boolean j() {
        if (this.u >= 1) {
            for (androidx.fragment.app.c cVar : this.f2724c.f()) {
                if (cVar != null) {
                    if (!cVar.A ? cVar.f2823v.j() : false) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public final boolean k() {
        if (this.u < 1) {
            return false;
        }
        ArrayList<androidx.fragment.app.c> arrayList = null;
        boolean z10 = false;
        for (androidx.fragment.app.c cVar : this.f2724c.f()) {
            if (cVar != null && O(cVar)) {
                if (!cVar.A ? cVar.f2823v.k() : false) {
                    if (arrayList == null) {
                        arrayList = new ArrayList<>();
                    }
                    arrayList.add(cVar);
                    z10 = true;
                }
            }
        }
        if (this.f2726e != null) {
            for (int i10 = 0; i10 < this.f2726e.size(); i10++) {
                androidx.fragment.app.c cVar2 = this.f2726e.get(i10);
                if (arrayList == null || !arrayList.contains(cVar2)) {
                    cVar2.getClass();
                }
            }
        }
        this.f2726e = arrayList;
        return z10;
    }

    public final void l() {
        boolean zIsChangingConfigurations = true;
        this.I = true;
        A(true);
        x();
        j1.h<?> hVar = this.f2741v;
        boolean z10 = hVar instanceof x0;
        s sVar = this.f2724c;
        if (z10) {
            zIsChangingConfigurations = sVar.f25483d.f25478h;
        } else {
            FragmentActivity fragmentActivity = hVar.f25461b;
            if (androidx.mediarouter.media.x.e(fragmentActivity)) {
                zIsChangingConfigurations = true ^ fragmentActivity.isChangingConfigurations();
            }
        }
        if (zIsChangingConfigurations) {
            Iterator<BackStackState> it = this.f2731k.values().iterator();
            while (it.hasNext()) {
                ArrayList arrayList = it.next().f2709a;
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj = arrayList.get(i10);
                    i10++;
                    sVar.f25483d.c((String) obj, false);
                }
            }
        }
        u(-1);
        qe.k kVar = this.f2741v;
        if (kVar instanceof j0.c) {
            ((j0.c) kVar).removeOnTrimMemoryListener(this.f2737q);
        }
        qe.k kVar2 = this.f2741v;
        if (kVar2 instanceof j0.b) {
            ((j0.b) kVar2).removeOnConfigurationChangedListener(this.f2736p);
        }
        qe.k kVar3 = this.f2741v;
        if (kVar3 instanceof h0.r) {
            ((h0.r) kVar3).removeOnMultiWindowModeChangedListener(this.f2738r);
        }
        qe.k kVar4 = this.f2741v;
        if (kVar4 instanceof h0.s) {
            ((h0.s) kVar4).removeOnPictureInPictureModeChangedListener(this.f2739s);
        }
        qe.k kVar5 = this.f2741v;
        if ((kVar5 instanceof t0.i) && this.f2743x == null) {
            ((t0.i) kVar5).removeMenuProvider(this.f2740t);
        }
        this.f2741v = null;
        this.f2742w = null;
        this.f2743x = null;
        if (this.f2728g != null) {
            Iterator<e.c> it2 = this.f2730i.f21892b.iterator();
            while (it2.hasNext()) {
                it2.next().cancel();
            }
            this.f2728g = null;
        }
        g.g gVar = this.B;
        if (gVar != null) {
            gVar.f23055a.e(gVar.f23056b);
            g.g gVar2 = this.C;
            gVar2.f23055a.e(gVar2.f23056b);
            g.g gVar3 = this.D;
            gVar3.f23055a.e(gVar3.f23056b);
        }
    }

    public final void m(boolean z10) {
        if (z10 && (this.f2741v instanceof j0.c)) {
            g0(new IllegalStateException("Do not call dispatchLowMemory() on host. Host implements OnTrimMemoryProvider and automatically dispatches low memory callbacks to fragments."));
            throw null;
        }
        for (androidx.fragment.app.c cVar : this.f2724c.f()) {
            if (cVar != null) {
                cVar.E = true;
                if (z10) {
                    cVar.f2823v.m(true);
                }
            }
        }
    }

    public final void n(boolean z10) {
        if (z10 && (this.f2741v instanceof h0.r)) {
            g0(new IllegalStateException("Do not call dispatchMultiWindowModeChanged() on host. Host implements OnMultiWindowModeChangedProvider and automatically dispatches multi-window mode changes to fragments."));
            throw null;
        }
        for (androidx.fragment.app.c cVar : this.f2724c.f()) {
            if (cVar != null && z10) {
                cVar.f2823v.n(true);
            }
        }
    }

    public final void o() {
        ArrayList arrayListE = this.f2724c.e();
        int size = arrayListE.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayListE.get(i10);
            i10++;
            androidx.fragment.app.c cVar = (androidx.fragment.app.c) obj;
            if (cVar != null) {
                cVar.r();
                cVar.f2823v.o();
            }
        }
    }

    public final boolean p() {
        if (this.u >= 1) {
            for (androidx.fragment.app.c cVar : this.f2724c.f()) {
                if (cVar != null) {
                    if (!cVar.A ? cVar.f2823v.p() : false) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public final void q() {
        if (this.u < 1) {
            return;
        }
        for (androidx.fragment.app.c cVar : this.f2724c.f()) {
            if (cVar != null && !cVar.A) {
                cVar.f2823v.q();
            }
        }
    }

    public final void r(androidx.fragment.app.c cVar) {
        if (cVar != null) {
            if (cVar.equals(this.f2724c.b(cVar.f2808e))) {
                cVar.f2822t.getClass();
                boolean zP = P(cVar);
                Boolean bool = cVar.j;
                if (bool == null || bool.booleanValue() != zP) {
                    cVar.j = Boolean.valueOf(zP);
                    p pVar = cVar.f2823v;
                    pVar.h0();
                    pVar.r(pVar.f2744y);
                }
            }
        }
    }

    public final void s(boolean z10) {
        if (z10 && (this.f2741v instanceof h0.s)) {
            g0(new IllegalStateException("Do not call dispatchPictureInPictureModeChanged() on host. Host implements OnPictureInPictureModeChangedProvider and automatically dispatches picture-in-picture mode changes to fragments."));
            throw null;
        }
        for (androidx.fragment.app.c cVar : this.f2724c.f()) {
            if (cVar != null && z10) {
                cVar.f2823v.s(true);
            }
        }
    }

    public final boolean t() {
        if (this.u < 1) {
            return false;
        }
        boolean z10 = false;
        for (androidx.fragment.app.c cVar : this.f2724c.f()) {
            if (cVar != null && O(cVar)) {
                if (!cVar.A ? cVar.f2823v.t() : false) {
                    z10 = true;
                }
            }
        }
        return z10;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder(128);
        sb2.append("FragmentManager{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" in ");
        androidx.fragment.app.c cVar = this.f2743x;
        if (cVar != null) {
            sb2.append(cVar.getClass().getSimpleName());
            sb2.append("{");
            sb2.append(Integer.toHexString(System.identityHashCode(this.f2743x)));
            sb2.append("}");
        } else {
            j1.h<?> hVar = this.f2741v;
            if (hVar != null) {
                sb2.append(hVar.getClass().getSimpleName());
                sb2.append("{");
                sb2.append(Integer.toHexString(System.identityHashCode(this.f2741v)));
                sb2.append("}");
            } else {
                sb2.append("null");
            }
        }
        sb2.append("}}");
        return sb2.toString();
    }

    public final void u(int i10) {
        try {
            this.f2723b = true;
            for (androidx.fragment.app.f fVar : this.f2724c.f25481b.values()) {
                if (fVar != null) {
                    fVar.f2853e = i10;
                }
            }
            Q(i10, false);
            Iterator it = e().iterator();
            while (it.hasNext()) {
                ((androidx.fragment.app.h) it.next()).h();
            }
            this.f2723b = false;
            A(true);
        } catch (Throwable th2) {
            this.f2723b = false;
            throw th2;
        }
    }

    public final void v() {
        if (this.J) {
            this.J = false;
            f0();
        }
    }

    public final void w(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        int size;
        String strD = a9.a.d(str, "    ");
        s sVar = this.f2724c;
        ArrayList<androidx.fragment.app.c> arrayList = sVar.f25480a;
        String strD2 = a9.a.d(str, "    ");
        HashMap<String, androidx.fragment.app.f> map = sVar.f25481b;
        if (!map.isEmpty()) {
            printWriter.print(str);
            printWriter.println("Active Fragments:");
            for (androidx.fragment.app.f fVar : map.values()) {
                printWriter.print(str);
                if (fVar != null) {
                    androidx.fragment.app.c cVar = fVar.f2851c;
                    printWriter.println(cVar);
                    cVar.f(strD2, fileDescriptor, printWriter, strArr);
                } else {
                    printWriter.println("null");
                }
            }
        }
        int size2 = arrayList.size();
        if (size2 > 0) {
            printWriter.print(str);
            printWriter.println("Added Fragments:");
            for (int i10 = 0; i10 < size2; i10++) {
                androidx.fragment.app.c cVar2 = arrayList.get(i10);
                printWriter.print(str);
                printWriter.print("  #");
                printWriter.print(i10);
                printWriter.print(": ");
                printWriter.println(cVar2.toString());
            }
        }
        ArrayList<androidx.fragment.app.c> arrayList2 = this.f2726e;
        if (arrayList2 != null && (size = arrayList2.size()) > 0) {
            printWriter.print(str);
            printWriter.println("Fragments Created Menus:");
            for (int i11 = 0; i11 < size; i11++) {
                androidx.fragment.app.c cVar3 = this.f2726e.get(i11);
                printWriter.print(str);
                printWriter.print("  #");
                printWriter.print(i11);
                printWriter.print(": ");
                printWriter.println(cVar3.toString());
            }
        }
        int size3 = this.f2725d.size();
        if (size3 > 0) {
            printWriter.print(str);
            printWriter.println("Back Stack:");
            for (int i12 = 0; i12 < size3; i12++) {
                androidx.fragment.app.a aVar = this.f2725d.get(i12);
                printWriter.print(str);
                printWriter.print("  #");
                printWriter.print(i12);
                printWriter.print(": ");
                printWriter.println(aVar.toString());
                aVar.g(strD, printWriter, true);
            }
        }
        printWriter.print(str);
        printWriter.println("Back Stack Index: " + this.j.get());
        synchronized (this.f2722a) {
            try {
                int size4 = this.f2722a.size();
                if (size4 > 0) {
                    printWriter.print(str);
                    printWriter.println("Pending Actions:");
                    for (int i13 = 0; i13 < size4; i13++) {
                        Object obj = (l) this.f2722a.get(i13);
                        printWriter.print(str);
                        printWriter.print("  #");
                        printWriter.print(i13);
                        printWriter.print(": ");
                        printWriter.println(obj);
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        printWriter.print(str);
        printWriter.println("FragmentManager misc state:");
        printWriter.print(str);
        printWriter.print("  mHost=");
        printWriter.println(this.f2741v);
        printWriter.print(str);
        printWriter.print("  mContainer=");
        printWriter.println(this.f2742w);
        if (this.f2743x != null) {
            printWriter.print(str);
            printWriter.print("  mParent=");
            printWriter.println(this.f2743x);
        }
        printWriter.print(str);
        printWriter.print("  mCurState=");
        printWriter.print(this.u);
        printWriter.print(" mStateSaved=");
        printWriter.print(this.G);
        printWriter.print(" mStopped=");
        printWriter.print(this.H);
        printWriter.print(" mDestroyed=");
        printWriter.println(this.I);
        if (this.F) {
            printWriter.print(str);
            printWriter.print("  mNeedMenuInvalidate=");
            printWriter.println(this.F);
        }
    }

    public final void x() {
        Iterator it = e().iterator();
        while (it.hasNext()) {
            ((androidx.fragment.app.h) it.next()).h();
        }
    }

    public final void y(l lVar, boolean z10) {
        if (!z10) {
            if (this.f2741v == null) {
                if (!this.I) {
                    throw new IllegalStateException("FragmentManager has not been attached to a host.");
                }
                throw new IllegalStateException("FragmentManager has been destroyed");
            }
            if (this.G || this.H) {
                throw new IllegalStateException("Can not perform this action after onSaveInstanceState");
            }
        }
        synchronized (this.f2722a) {
            try {
                if (this.f2741v == null) {
                    if (!z10) {
                        throw new IllegalStateException("Activity has been destroyed");
                    }
                } else {
                    this.f2722a.add(lVar);
                    Z();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void z(boolean z10) {
        if (this.f2723b) {
            throw new IllegalStateException("FragmentManager is already executing transactions");
        }
        if (this.f2741v == null) {
            if (!this.I) {
                throw new IllegalStateException("FragmentManager has not been attached to a host.");
            }
            throw new IllegalStateException("FragmentManager has been destroyed");
        }
        if (Looper.myLooper() != this.f2741v.f25462c.getLooper()) {
            throw new IllegalStateException("Must be called from main thread of fragment host");
        }
        if (!z10 && (this.G || this.H)) {
            throw new IllegalStateException("Can not perform this action after onSaveInstanceState");
        }
        if (this.K == null) {
            this.K = new ArrayList<>();
            this.L = new ArrayList<>();
        }
    }
}
