package androidx.fragment.app;

import android.app.Application;
import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.util.SparseArray;
import android.view.ContextMenu;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.lifecycle.i0;
import androidx.lifecycle.k;
import androidx.lifecycle.q0;
import androidx.lifecycle.r;
import androidx.lifecycle.t;
import androidx.lifecycle.w0;
import androidx.lifecycle.x;
import androidx.lifecycle.x0;
import j$.util.Objects;
import j1.p;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class c implements ComponentCallbacks, View.OnCreateContextMenuListener, r, x0, androidx.lifecycle.h, y1.e {
    public static final Object U = new Object();
    public boolean A;
    public boolean B;
    public boolean C;
    public boolean E;
    public ViewGroup F;
    public View G;
    public boolean H;
    public d J;
    public boolean K;
    public boolean L;
    public String M;
    public k.b N;
    public t O;
    public j1.t P;
    public final x<r> Q;
    public y1.d R;
    public final ArrayList<f> S;
    public final b T;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Bundle f2805b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public SparseArray<Parcelable> f2806c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Bundle f2807d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Bundle f2809f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public c f2810g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f2812i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f2813k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f2814l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f2815m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f2816n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f2817o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f2818p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f2819q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f2820r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f2821s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public FragmentManager f2822t;
    public j1.h<?> u;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public c f2824w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f2825x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f2826y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public String f2827z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2804a = -1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f2808e = UUID.randomUUID().toString();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f2811h = null;
    public Boolean j = null;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public p f2823v = new p();
    public final boolean D = true;
    public boolean I = true;

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            c cVar = c.this;
            if (cVar.J != null) {
                cVar.g().getClass();
            }
        }
    }

    public class b extends f {
        public b() {
        }

        @Override // androidx.fragment.app.c.f
        public final void a() {
            c cVar = c.this;
            cVar.R.a();
            i0.b(cVar);
            Bundle bundle = cVar.f2805b;
            cVar.R.b(bundle != null ? bundle.getBundle("registryState") : null);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.c$c, reason: collision with other inner class name */
    public class C0024c extends k7.c {
        public C0024c() {
        }

        @Override // k7.c
        public final View n(int i10) {
            c cVar = c.this;
            View view = cVar.G;
            if (view != null) {
                return view.findViewById(i10);
            }
            throw new IllegalStateException("Fragment " + cVar + " does not have a view");
        }

        @Override // k7.c
        public final boolean q() {
            return c.this.G != null;
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f2831a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f2832b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f2833c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f2834d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f2835e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f2836f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public Object f2837g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public Object f2838h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public Object f2839i;
        public float j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public View f2840k;
    }

    public static class e extends RuntimeException {
    }

    public static abstract class f {
        public abstract void a();
    }

    public c() {
        new a();
        this.N = k.b.f2960e;
        this.Q = new x();
        new AtomicInteger();
        this.S = new ArrayList<>();
        this.T = new b();
        o();
    }

    public void A() {
        this.E = true;
    }

    public LayoutInflater B(Bundle bundle) {
        j1.h<?> hVar = this.u;
        if (hVar == null) {
            throw new IllegalStateException("onGetLayoutInflater() cannot be executed until the Fragment is attached to the FragmentManager.");
        }
        LayoutInflater layoutInflaterU = hVar.u();
        layoutInflaterU.setFactory2(this.f2823v.f2727f);
        return layoutInflaterU;
    }

    public void C() {
        this.E = true;
    }

    public void D() {
        this.E = true;
    }

    public void E(Bundle bundle) {
    }

    public void F() {
        this.E = true;
    }

    public void G() {
        this.E = true;
    }

    public void H(View view) {
    }

    public void I(Bundle bundle) {
        this.E = true;
    }

    public void J(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.f2823v.R();
        this.f2820r = true;
        this.P = new j1.t(this, getViewModelStore(), new com.applovin.impl.adview.r(this, 10));
        View viewX = x(layoutInflater, viewGroup, bundle);
        this.G = viewX;
        if (viewX == null) {
            if (this.P.f25487d != null) {
                throw new IllegalStateException("Called getViewLifecycleOwner() but onCreateView() returned null");
            }
            this.P = null;
            return;
        }
        this.P.b();
        if (FragmentManager.L(3)) {
            Objects.toString(this.G);
            toString();
        }
        this.G.setTag(R.id.view_tree_lifecycle_owner, this.P);
        this.G.setTag(R.id.view_tree_view_model_store_owner, this.P);
        this.G.setTag(R.id.view_tree_saved_state_registry_owner, this.P);
        this.Q.i(this.P);
    }

    public final FragmentActivity K() {
        FragmentActivity fragmentActivityD = d();
        if (fragmentActivityD != null) {
            return fragmentActivityD;
        }
        throw new IllegalStateException("Fragment " + this + " not attached to an activity.");
    }

    public final Context L() {
        Context contextJ = j();
        if (contextJ != null) {
            return contextJ;
        }
        throw new IllegalStateException("Fragment " + this + " not attached to a context.");
    }

    public final View M() {
        View view = this.G;
        if (view != null) {
            return view;
        }
        throw new IllegalStateException("Fragment " + this + " did not return a View from onCreateView() or this was called before onCreateView().");
    }

    public final void N(int i10, int i11, int i12, int i13) {
        if (this.J == null && i10 == 0 && i11 == 0 && i12 == 0 && i13 == 0) {
            return;
        }
        g().f2832b = i10;
        g().f2833c = i11;
        g().f2834d = i12;
        g().f2835e = i13;
    }

    public final void O(Bundle bundle) {
        FragmentManager fragmentManager = this.f2822t;
        if (fragmentManager != null && (fragmentManager.G || fragmentManager.H)) {
            throw new IllegalStateException("Fragment already added and state has been saved");
        }
        this.f2809f = bundle;
    }

    public k7.c e() {
        return new C0024c();
    }

    public void f(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        String str2;
        printWriter.print(str);
        printWriter.print("mFragmentId=#");
        printWriter.print(Integer.toHexString(this.f2825x));
        printWriter.print(" mContainerId=#");
        printWriter.print(Integer.toHexString(this.f2826y));
        printWriter.print(" mTag=");
        printWriter.println(this.f2827z);
        printWriter.print(str);
        printWriter.print("mState=");
        printWriter.print(this.f2804a);
        printWriter.print(" mWho=");
        printWriter.print(this.f2808e);
        printWriter.print(" mBackStackNesting=");
        printWriter.println(this.f2821s);
        printWriter.print(str);
        printWriter.print("mAdded=");
        printWriter.print(this.f2813k);
        printWriter.print(" mRemoving=");
        printWriter.print(this.f2814l);
        printWriter.print(" mFromLayout=");
        printWriter.print(this.f2816n);
        printWriter.print(" mInLayout=");
        printWriter.println(this.f2817o);
        printWriter.print(str);
        printWriter.print("mHidden=");
        printWriter.print(this.A);
        printWriter.print(" mDetached=");
        printWriter.print(this.B);
        printWriter.print(" mMenuVisible=");
        printWriter.print(this.D);
        printWriter.print(" mHasMenu=");
        printWriter.println(false);
        printWriter.print(str);
        printWriter.print("mRetainInstance=");
        printWriter.print(this.C);
        printWriter.print(" mUserVisibleHint=");
        printWriter.println(this.I);
        if (this.f2822t != null) {
            printWriter.print(str);
            printWriter.print("mFragmentManager=");
            printWriter.println(this.f2822t);
        }
        if (this.u != null) {
            printWriter.print(str);
            printWriter.print("mHost=");
            printWriter.println(this.u);
        }
        if (this.f2824w != null) {
            printWriter.print(str);
            printWriter.print("mParentFragment=");
            printWriter.println(this.f2824w);
        }
        if (this.f2809f != null) {
            printWriter.print(str);
            printWriter.print("mArguments=");
            printWriter.println(this.f2809f);
        }
        if (this.f2805b != null) {
            printWriter.print(str);
            printWriter.print("mSavedFragmentState=");
            printWriter.println(this.f2805b);
        }
        if (this.f2806c != null) {
            printWriter.print(str);
            printWriter.print("mSavedViewState=");
            printWriter.println(this.f2806c);
        }
        if (this.f2807d != null) {
            printWriter.print(str);
            printWriter.print("mSavedViewRegistryState=");
            printWriter.println(this.f2807d);
        }
        c cVarB = this.f2810g;
        if (cVarB == null) {
            FragmentManager fragmentManager = this.f2822t;
            cVarB = (fragmentManager == null || (str2 = this.f2811h) == null) ? null : fragmentManager.f2724c.b(str2);
        }
        if (cVarB != null) {
            printWriter.print(str);
            printWriter.print("mTarget=");
            printWriter.print(cVarB);
            printWriter.print(" mTargetRequestCode=");
            printWriter.println(this.f2812i);
        }
        printWriter.print(str);
        printWriter.print("mPopDirection=");
        d dVar = this.J;
        printWriter.println(dVar == null ? false : dVar.f2831a);
        d dVar2 = this.J;
        if ((dVar2 == null ? 0 : dVar2.f2832b) != 0) {
            printWriter.print(str);
            printWriter.print("getEnterAnim=");
            d dVar3 = this.J;
            printWriter.println(dVar3 == null ? 0 : dVar3.f2832b);
        }
        d dVar4 = this.J;
        if ((dVar4 == null ? 0 : dVar4.f2833c) != 0) {
            printWriter.print(str);
            printWriter.print("getExitAnim=");
            d dVar5 = this.J;
            printWriter.println(dVar5 == null ? 0 : dVar5.f2833c);
        }
        d dVar6 = this.J;
        if ((dVar6 == null ? 0 : dVar6.f2834d) != 0) {
            printWriter.print(str);
            printWriter.print("getPopEnterAnim=");
            d dVar7 = this.J;
            printWriter.println(dVar7 == null ? 0 : dVar7.f2834d);
        }
        d dVar8 = this.J;
        if ((dVar8 == null ? 0 : dVar8.f2835e) != 0) {
            printWriter.print(str);
            printWriter.print("getPopExitAnim=");
            d dVar9 = this.J;
            printWriter.println(dVar9 != null ? dVar9.f2835e : 0);
        }
        if (this.F != null) {
            printWriter.print(str);
            printWriter.print("mContainer=");
            printWriter.println(this.F);
        }
        if (this.G != null) {
            printWriter.print(str);
            printWriter.print("mView=");
            printWriter.println(this.G);
        }
        if (j() != null) {
            new n1.a(this, getViewModelStore()).s(str, printWriter);
        }
        printWriter.print(str);
        printWriter.println("Child " + this.f2823v + ":");
        this.f2823v.w(a9.a.d(str, "  "), fileDescriptor, printWriter, strArr);
    }

    public final d g() {
        if (this.J == null) {
            d dVar = new d();
            Object obj = U;
            dVar.f2837g = obj;
            dVar.f2838h = obj;
            dVar.f2839i = obj;
            dVar.j = 1.0f;
            dVar.f2840k = null;
            this.J = dVar;
        }
        return this.J;
    }

    @Override // androidx.lifecycle.h
    public final m1.a getDefaultViewModelCreationExtras() {
        Application application;
        Context applicationContext = L().getApplicationContext();
        while (true) {
            if (!(applicationContext instanceof ContextWrapper)) {
                application = null;
                break;
            }
            if (applicationContext instanceof Application) {
                application = (Application) applicationContext;
                break;
            }
            applicationContext = ((ContextWrapper) applicationContext).getBaseContext();
        }
        if (application == null && FragmentManager.L(3)) {
            Objects.toString(L().getApplicationContext());
        }
        m1.b bVar = new m1.b(0);
        if (application != null) {
            bVar.a(q0.f2985a, application);
        }
        bVar.a(i0.f2944a, this);
        bVar.a(i0.f2945b, this);
        Bundle bundle = this.f2809f;
        if (bundle != null) {
            bVar.a(i0.f2946c, bundle);
        }
        return bVar;
    }

    @Override // androidx.lifecycle.r
    public final k getLifecycle() {
        return this.O;
    }

    @Override // y1.e
    public final y1.c getSavedStateRegistry() {
        return this.R.f36991b;
    }

    @Override // androidx.lifecycle.x0
    public final w0 getViewModelStore() {
        if (this.f2822t == null) {
            throw new IllegalStateException("Can't access ViewModels from detached fragment");
        }
        if (k() == 1) {
            throw new IllegalStateException("Calling getViewModelStore() before a Fragment reaches onCreate() when using setMaxLifecycle(INITIALIZED) is not supported");
        }
        HashMap<String, w0> map = this.f2822t.N.f25476f;
        w0 w0Var = map.get(this.f2808e);
        if (w0Var != null) {
            return w0Var;
        }
        w0 w0Var2 = new w0();
        map.put(this.f2808e, w0Var2);
        return w0Var2;
    }

    /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
    public final FragmentActivity d() {
        j1.h<?> hVar = this.u;
        if (hVar == null) {
            return null;
        }
        return hVar.f25460a;
    }

    public final FragmentManager i() {
        if (this.u != null) {
            return this.f2823v;
        }
        throw new IllegalStateException("Fragment " + this + " has not been attached yet.");
    }

    public final Context j() {
        j1.h<?> hVar = this.u;
        if (hVar == null) {
            return null;
        }
        return hVar.f25461b;
    }

    public final int k() {
        k.b bVar = this.N;
        return (bVar == k.b.f2957b || this.f2824w == null) ? bVar.ordinal() : Math.min(bVar.ordinal(), this.f2824w.k());
    }

    public final FragmentManager l() {
        FragmentManager fragmentManager = this.f2822t;
        if (fragmentManager != null) {
            return fragmentManager;
        }
        throw new IllegalStateException("Fragment " + this + " not associated with a fragment manager.");
    }

    public final Resources m() {
        return L().getResources();
    }

    public final j1.t n() {
        j1.t tVar = this.P;
        if (tVar != null) {
            return tVar;
        }
        throw new IllegalStateException("Can't access the Fragment View's LifecycleOwner for " + this + " when getView() is null i.e., before onCreateView() or after onDestroyView()");
    }

    public final void o() {
        this.O = new t(this);
        this.R = new y1.d(this);
        ArrayList<f> arrayList = this.S;
        b bVar = this.T;
        if (arrayList.contains(bVar)) {
            return;
        }
        if (this.f2804a >= 0) {
            bVar.a();
        } else {
            arrayList.add(bVar);
        }
    }

    @Override // android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        this.E = true;
    }

    @Override // android.view.View.OnCreateContextMenuListener
    public final void onCreateContextMenu(ContextMenu contextMenu, View view, ContextMenu.ContextMenuInfo contextMenuInfo) {
        K().onCreateContextMenu(contextMenu, view, contextMenuInfo);
    }

    @Override // android.content.ComponentCallbacks
    public final void onLowMemory() {
        this.E = true;
    }

    public final void p() {
        o();
        this.M = this.f2808e;
        this.f2808e = UUID.randomUUID().toString();
        this.f2813k = false;
        this.f2814l = false;
        this.f2816n = false;
        this.f2817o = false;
        this.f2819q = false;
        this.f2821s = 0;
        this.f2822t = null;
        this.f2823v = new p();
        this.u = null;
        this.f2825x = 0;
        this.f2826y = 0;
        this.f2827z = null;
        this.A = false;
        this.B = false;
    }

    public final boolean q() {
        return this.u != null && this.f2813k;
    }

    public final boolean r() {
        if (this.A) {
            return true;
        }
        FragmentManager fragmentManager = this.f2822t;
        if (fragmentManager != null) {
            c cVar = this.f2824w;
            fragmentManager.getClass();
            if (cVar == null ? false : cVar.r()) {
                return true;
            }
        }
        return false;
    }

    public final boolean s() {
        return this.f2821s > 0;
    }

    @Deprecated
    public final void startActivityForResult(Intent intent, int i10) {
        if (this.u == null) {
            throw new IllegalStateException("Fragment " + this + " not attached to Activity");
        }
        FragmentManager fragmentManagerL = l();
        if (fragmentManagerL.B == null) {
            j1.h<?> hVar = fragmentManagerL.f2741v;
            if (i10 == -1) {
                hVar.f25461b.startActivity(intent, null);
                return;
            } else {
                hVar.getClass();
                throw new IllegalStateException("Starting activity with a requestCode requires a FragmentActivity host");
            }
        }
        String str = this.f2808e;
        FragmentManager.LaunchedFragmentInfo launchedFragmentInfo = new FragmentManager.LaunchedFragmentInfo();
        launchedFragmentInfo.f2746a = str;
        launchedFragmentInfo.f2747b = i10;
        fragmentManagerL.E.addLast(launchedFragmentInfo);
        fragmentManagerL.B.a(intent);
    }

    @Deprecated
    public void t() {
        this.E = true;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder(128);
        sb2.append(getClass().getSimpleName());
        sb2.append("{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append("} (");
        sb2.append(this.f2808e);
        if (this.f2825x != 0) {
            sb2.append(" id=0x");
            sb2.append(Integer.toHexString(this.f2825x));
        }
        if (this.f2827z != null) {
            sb2.append(" tag=");
            sb2.append(this.f2827z);
        }
        sb2.append(")");
        return sb2.toString();
    }

    @Deprecated
    public void u(int i10, int i11, Intent intent) {
        if (FragmentManager.L(2)) {
            Log.v("FragmentManager", "Fragment " + this + " received the following in onActivityResult(): requestCode: " + i10 + " resultCode: " + i11 + " data: " + intent);
        }
    }

    public void v(Context context) {
        this.E = true;
        j1.h<?> hVar = this.u;
        if ((hVar == null ? null : hVar.f25460a) != null) {
            this.E = true;
        }
    }

    public void w(Bundle bundle) {
        Bundle bundle2;
        this.E = true;
        Bundle bundle3 = this.f2805b;
        if (bundle3 != null && (bundle2 = bundle3.getBundle("childFragmentManager")) != null) {
            this.f2823v.X(bundle2);
            p pVar = this.f2823v;
            pVar.G = false;
            pVar.H = false;
            pVar.N.f25479i = false;
            pVar.u(1);
        }
        p pVar2 = this.f2823v;
        if (pVar2.u >= 1) {
            return;
        }
        pVar2.G = false;
        pVar2.H = false;
        pVar2.N.f25479i = false;
        pVar2.u(1);
    }

    public View x(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return null;
    }

    public void y() {
        this.E = true;
    }

    public void z() {
        this.E = true;
    }
}
