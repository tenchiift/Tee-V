package androidx.fragment.app;

import android.content.res.Resources;
import android.os.BadParcelableException;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.lifecycle.k;
import androidx.lifecycle.t0;
import androidx.lifecycle.w0;
import androidx.lifecycle.x0;
import androidx.mediarouter.media.x;
import j$.util.Objects;
import j1.j;
import j1.p;
import j1.q;
import j1.r;
import j1.s;
import j1.t;
import j1.v;
import j1.w;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.WeakHashMap;
import studio.scillarium.ottnavigator.R;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f2849a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final s f2850b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f2851c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2852d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2853e = -1;

    public class a implements View.OnAttachStateChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ View f2854a;

        public a(View view) {
            this.f2854a = view;
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public final void onViewAttachedToWindow(View view) {
            View view2 = this.f2854a;
            view2.removeOnAttachStateChangeListener(this);
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            i0.c.c(view2);
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public final void onViewDetachedFromWindow(View view) {
        }
    }

    public f(j jVar, s sVar, c cVar) {
        this.f2849a = jVar;
        this.f2850b = sVar;
        this.f2851c = cVar;
    }

    public f(j jVar, s sVar, c cVar, Bundle bundle) {
        this.f2849a = jVar;
        this.f2850b = sVar;
        this.f2851c = cVar;
        cVar.f2806c = null;
        cVar.f2807d = null;
        cVar.f2821s = 0;
        cVar.f2817o = false;
        cVar.f2813k = false;
        c cVar2 = cVar.f2810g;
        cVar.f2811h = cVar2 != null ? cVar2.f2808e : null;
        cVar.f2810g = null;
        cVar.f2805b = bundle;
        cVar.f2809f = bundle.getBundle("arguments");
    }

    public f(j jVar, s sVar, ClassLoader classLoader, e eVar, Bundle bundle) {
        this.f2849a = jVar;
        this.f2850b = sVar;
        FragmentState fragmentState = (FragmentState) bundle.getParcelable("state");
        c cVarA = eVar.a(fragmentState.f2767a);
        cVarA.f2808e = fragmentState.f2768b;
        cVarA.f2816n = fragmentState.f2769c;
        cVarA.f2818p = fragmentState.f2770d;
        cVarA.f2819q = true;
        cVarA.f2825x = fragmentState.f2771e;
        cVarA.f2826y = fragmentState.f2772f;
        cVarA.f2827z = fragmentState.f2773g;
        cVarA.C = fragmentState.f2774h;
        cVarA.f2814l = fragmentState.f2775i;
        cVarA.B = fragmentState.j;
        cVarA.A = fragmentState.f2776k;
        cVarA.N = k.b.values()[fragmentState.f2777l];
        cVarA.f2811h = fragmentState.f2778m;
        cVarA.f2812i = fragmentState.f2779n;
        cVarA.I = fragmentState.f2780o;
        this.f2851c = cVarA;
        cVarA.f2805b = bundle;
        Bundle bundle2 = bundle.getBundle("arguments");
        if (bundle2 != null) {
            bundle2.setClassLoader(classLoader);
        }
        cVarA.O(bundle2);
        if (FragmentManager.L(2)) {
            Log.v("FragmentManager", "Instantiated fragment " + cVarA);
        }
    }

    public final void a() {
        boolean zL = FragmentManager.L(3);
        c cVar = this.f2851c;
        if (zL) {
            Objects.toString(cVar);
        }
        Bundle bundle = cVar.f2805b;
        if (bundle != null) {
            bundle.getBundle("savedInstanceState");
        }
        cVar.f2823v.R();
        cVar.f2804a = 3;
        cVar.E = false;
        cVar.t();
        if (!cVar.E) {
            throw new w("Fragment " + cVar + " did not call through to super.onActivityCreated()");
        }
        if (FragmentManager.L(3)) {
            cVar.toString();
        }
        if (cVar.G != null) {
            Bundle bundle2 = cVar.f2805b;
            Bundle bundle3 = bundle2 != null ? bundle2.getBundle("savedInstanceState") : null;
            SparseArray<Parcelable> sparseArray = cVar.f2806c;
            if (sparseArray != null) {
                cVar.G.restoreHierarchyState(sparseArray);
                cVar.f2806c = null;
            }
            cVar.E = false;
            cVar.I(bundle3);
            if (!cVar.E) {
                throw new w("Fragment " + cVar + " did not call through to super.onViewStateRestored()");
            }
            if (cVar.G != null) {
                cVar.P.a(k.a.ON_CREATE);
            }
        }
        cVar.f2805b = null;
        p pVar = cVar.f2823v;
        pVar.G = false;
        pVar.H = false;
        pVar.N.f25479i = false;
        pVar.u(4);
        this.f2849a.a(false);
    }

    public final void b() {
        c cVar;
        View view;
        View view2;
        c cVar2 = this.f2851c;
        View view3 = cVar2.F;
        while (true) {
            cVar = null;
            if (view3 == null) {
                break;
            }
            Object tag = view3.getTag(R.id.fragment_container_view_tag);
            c cVar3 = tag instanceof c ? (c) tag : null;
            if (cVar3 != null) {
                cVar = cVar3;
                break;
            } else {
                Object parent = view3.getParent();
                view3 = parent instanceof View ? (View) parent : null;
            }
        }
        c cVar4 = cVar2.f2824w;
        if (cVar != null && !cVar.equals(cVar4)) {
            int i10 = cVar2.f2826y;
            k1.b.a aVar = k1.b.f26141a;
            StringBuilder sb2 = new StringBuilder("Attempting to nest fragment ");
            sb2.append(cVar2);
            sb2.append(" within the view of parent fragment ");
            sb2.append(cVar);
            sb2.append(" via container with ID ");
            k1.b.b(new k1.g(cVar2, a0.g.c(sb2, i10, " without using parent's childFragmentManager")));
            k1.b.a(cVar2).getClass();
        }
        ArrayList<c> arrayList = this.f2850b.f25480a;
        ViewGroup viewGroup = cVar2.F;
        int iIndexOfChild = -1;
        if (viewGroup != null) {
            int iIndexOf = arrayList.indexOf(cVar2);
            int i11 = iIndexOf - 1;
            while (true) {
                if (i11 < 0) {
                    while (true) {
                        iIndexOf++;
                        if (iIndexOf >= arrayList.size()) {
                            break;
                        }
                        c cVar5 = arrayList.get(iIndexOf);
                        if (cVar5.F == viewGroup && (view = cVar5.G) != null) {
                            iIndexOfChild = viewGroup.indexOfChild(view);
                            break;
                        }
                    }
                } else {
                    c cVar6 = arrayList.get(i11);
                    if (cVar6.F == viewGroup && (view2 = cVar6.G) != null) {
                        iIndexOfChild = viewGroup.indexOfChild(view2) + 1;
                        break;
                    }
                    i11--;
                }
            }
        }
        cVar2.F.addView(cVar2.G, iIndexOfChild);
    }

    public final void c() {
        boolean zL = FragmentManager.L(3);
        c cVar = this.f2851c;
        if (zL) {
            Objects.toString(cVar);
        }
        c cVar2 = cVar.f2810g;
        f fVar = null;
        s sVar = this.f2850b;
        if (cVar2 != null) {
            f fVar2 = sVar.f25481b.get(cVar2.f2808e);
            if (fVar2 == null) {
                throw new IllegalStateException("Fragment " + cVar + " declared target fragment " + cVar.f2810g + " that does not belong to this FragmentManager!");
            }
            cVar.f2811h = cVar.f2810g.f2808e;
            cVar.f2810g = null;
            fVar = fVar2;
        } else {
            String str = cVar.f2811h;
            if (str != null && (fVar = sVar.f25481b.get(str)) == null) {
                StringBuilder sb2 = new StringBuilder("Fragment ");
                sb2.append(cVar);
                sb2.append(" declared target fragment ");
                throw new IllegalStateException(a0.a.c(sb2, cVar.f2811h, " that does not belong to this FragmentManager!"));
            }
        }
        if (fVar != null) {
            fVar.k();
        }
        FragmentManager fragmentManager = cVar.f2822t;
        cVar.u = fragmentManager.f2741v;
        cVar.f2824w = fragmentManager.f2743x;
        j jVar = this.f2849a;
        jVar.g(false);
        ArrayList<c.f> arrayList = cVar.S;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            c.f fVar3 = arrayList.get(i10);
            i10++;
            fVar3.a();
        }
        arrayList.clear();
        cVar.f2823v.b(cVar.u, cVar.e(), cVar);
        cVar.f2804a = 0;
        cVar.E = false;
        cVar.v(cVar.u.f25461b);
        if (!cVar.E) {
            throw new w("Fragment " + cVar + " did not call through to super.onAttach()");
        }
        Iterator<r> it = cVar.f2822t.f2735o.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
        p pVar = cVar.f2823v;
        pVar.G = false;
        pVar.H = false;
        pVar.N.f25479i = false;
        pVar.u(0);
        jVar.b(false);
    }

    public final int d() {
        h bVar;
        c cVar = this.f2851c;
        if (cVar.f2822t == null) {
            return cVar.f2804a;
        }
        int iMin = this.f2853e;
        int iOrdinal = cVar.N.ordinal();
        if (iOrdinal == 1) {
            iMin = Math.min(iMin, 0);
        } else if (iOrdinal == 2) {
            iMin = Math.min(iMin, 1);
        } else if (iOrdinal == 3) {
            iMin = Math.min(iMin, 5);
        } else if (iOrdinal != 4) {
            iMin = Math.min(iMin, -1);
        }
        if (cVar.f2816n) {
            if (cVar.f2817o) {
                iMin = Math.max(this.f2853e, 2);
                View view = cVar.G;
                if (view != null && view.getParent() == null) {
                    iMin = Math.min(iMin, 2);
                }
            } else {
                iMin = this.f2853e < 4 ? Math.min(iMin, cVar.f2804a) : Math.min(iMin, 1);
            }
        }
        if (cVar.f2818p && cVar.F == null) {
            iMin = Math.min(iMin, 4);
        }
        if (!cVar.f2813k) {
            iMin = Math.min(iMin, 1);
        }
        ViewGroup viewGroup = cVar.F;
        h.c.a aVar = null;
        if (viewGroup != null) {
            v vVarJ = cVar.l().J();
            Object tag = viewGroup.getTag(R.id.special_effects_controller_view_tag);
            if (tag instanceof h) {
                bVar = (h) tag;
            } else {
                ((FragmentManager.e) vVarJ).getClass();
                bVar = new b(viewGroup);
                viewGroup.setTag(R.id.special_effects_controller_view_tag, bVar);
            }
            h.c cVarF = bVar.f(cVar);
            h.c.a aVar2 = cVarF != null ? cVarF.f2888b : null;
            h.c cVarG = bVar.g(cVar);
            aVar = cVarG != null ? cVarG.f2888b : null;
            int i10 = aVar2 == null ? -1 : h.d.f2906a[aVar2.ordinal()];
            if (i10 != -1 && i10 != 1) {
                aVar = aVar2;
            }
        }
        if (aVar == h.c.a.f2898b) {
            iMin = Math.min(iMin, 6);
        } else if (aVar == h.c.a.f2899c) {
            iMin = Math.max(iMin, 3);
        } else if (cVar.f2814l) {
            iMin = cVar.s() ? Math.min(iMin, 1) : Math.min(iMin, -1);
        }
        if (cVar.H && cVar.f2804a < 5) {
            iMin = Math.min(iMin, 4);
        }
        if (cVar.f2815m) {
            iMin = Math.max(iMin, 3);
        }
        if (FragmentManager.L(2)) {
            Log.v("FragmentManager", "computeExpectedState() of " + iMin + " for " + cVar);
        }
        return iMin;
    }

    public final void e() {
        Bundle bundle;
        boolean zL = FragmentManager.L(3);
        c cVar = this.f2851c;
        if (zL) {
            Objects.toString(cVar);
        }
        Bundle bundle2 = cVar.f2805b;
        Bundle bundle3 = bundle2 != null ? bundle2.getBundle("savedInstanceState") : null;
        if (cVar.L) {
            cVar.f2804a = 1;
            Bundle bundle4 = cVar.f2805b;
            if (bundle4 == null || (bundle = bundle4.getBundle("childFragmentManager")) == null) {
                return;
            }
            cVar.f2823v.X(bundle);
            p pVar = cVar.f2823v;
            pVar.G = false;
            pVar.H = false;
            pVar.N.f25479i = false;
            pVar.u(1);
            return;
        }
        j jVar = this.f2849a;
        jVar.h(false);
        cVar.f2823v.R();
        cVar.f2804a = 1;
        cVar.E = false;
        cVar.O.a(new j1.b(cVar));
        cVar.w(bundle3);
        cVar.L = true;
        if (cVar.E) {
            cVar.O.f(k.a.ON_CREATE);
            jVar.c(false);
        } else {
            throw new w("Fragment " + cVar + " did not call through to super.onCreate()");
        }
    }

    public final void f() {
        String resourceName;
        c cVar = this.f2851c;
        if (cVar.f2816n) {
            return;
        }
        if (FragmentManager.L(3)) {
            Objects.toString(cVar);
        }
        Bundle bundle = cVar.f2805b;
        ViewGroup viewGroup = null;
        Bundle bundle2 = bundle != null ? bundle.getBundle("savedInstanceState") : null;
        LayoutInflater layoutInflaterB = cVar.B(bundle2);
        ViewGroup viewGroup2 = cVar.F;
        if (viewGroup2 != null) {
            viewGroup = viewGroup2;
        } else {
            int i10 = cVar.f2826y;
            if (i10 != 0) {
                if (i10 == -1) {
                    throw new IllegalArgumentException("Cannot create fragment " + cVar + " for a container view with no id");
                }
                viewGroup = (ViewGroup) cVar.f2822t.f2742w.n(i10);
                if (viewGroup == null) {
                    if (!cVar.f2819q && !cVar.f2818p) {
                        try {
                            resourceName = cVar.m().getResourceName(cVar.f2826y);
                        } catch (Resources.NotFoundException unused) {
                            resourceName = "unknown";
                        }
                        throw new IllegalArgumentException("No view found for id 0x" + Integer.toHexString(cVar.f2826y) + " (" + resourceName + ") for fragment " + cVar);
                    }
                } else if (!(viewGroup instanceof FragmentContainerView)) {
                    k1.b.a aVar = k1.b.f26141a;
                    k1.b.b(new k1.f(cVar, "Attempting to add fragment " + cVar + " to container " + viewGroup + " which is not a FragmentContainerView"));
                    k1.b.a(cVar).getClass();
                }
            }
        }
        cVar.F = viewGroup;
        cVar.J(layoutInflaterB, viewGroup, bundle2);
        if (cVar.G != null) {
            if (FragmentManager.L(3)) {
                Objects.toString(cVar);
            }
            cVar.G.setSaveFromParentEnabled(false);
            cVar.G.setTag(R.id.fragment_container_view_tag, cVar);
            if (viewGroup != null) {
                b();
            }
            if (cVar.A) {
                cVar.G.setVisibility(8);
            }
            if (cVar.G.isAttachedToWindow()) {
                View view = cVar.G;
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                i0.c.c(view);
            } else {
                View view2 = cVar.G;
                view2.addOnAttachStateChangeListener(new a(view2));
            }
            Bundle bundle3 = cVar.f2805b;
            if (bundle3 != null) {
                bundle3.getBundle("savedInstanceState");
            }
            cVar.H(cVar.G);
            cVar.f2823v.u(2);
            this.f2849a.m(false);
            int visibility = cVar.G.getVisibility();
            cVar.g().j = cVar.G.getAlpha();
            if (cVar.F != null && visibility == 0) {
                View viewFindFocus = cVar.G.findFocus();
                if (viewFindFocus != null) {
                    cVar.g().f2840k = viewFindFocus;
                    if (FragmentManager.L(2)) {
                        Log.v("FragmentManager", "requestFocus: Saved focused view " + viewFindFocus + " for Fragment " + cVar);
                    }
                }
                cVar.G.setAlpha(0.0f);
            }
        }
        cVar.f2804a = 2;
    }

    public final void g() {
        c cVarB;
        boolean zL = FragmentManager.L(3);
        c cVar = this.f2851c;
        if (zL) {
            Objects.toString(cVar);
        }
        boolean zIsChangingConfigurations = true;
        int i10 = 0;
        boolean z10 = cVar.f2814l && !cVar.s();
        s sVar = this.f2850b;
        if (z10) {
            sVar.i(null, cVar.f2808e);
        }
        if (!z10) {
            q qVar = sVar.f25483d;
            if (!((qVar.f25474d.containsKey(cVar.f2808e) && qVar.f25477g) ? qVar.f25478h : true)) {
                String str = cVar.f2811h;
                if (str != null && (cVarB = sVar.b(str)) != null && cVarB.C) {
                    cVar.f2810g = cVarB;
                }
                cVar.f2804a = 0;
                return;
            }
        }
        j1.h<?> hVar = cVar.u;
        if (hVar instanceof x0) {
            zIsChangingConfigurations = sVar.f25483d.f25478h;
        } else {
            FragmentActivity fragmentActivity = hVar.f25461b;
            if (x.e(fragmentActivity)) {
                zIsChangingConfigurations = true ^ fragmentActivity.isChangingConfigurations();
            }
        }
        if (z10 || zIsChangingConfigurations) {
            q qVar2 = sVar.f25483d;
            qVar2.getClass();
            if (FragmentManager.L(3)) {
                Objects.toString(cVar);
            }
            qVar2.d(cVar.f2808e, false);
        }
        cVar.f2823v.l();
        cVar.O.f(k.a.ON_DESTROY);
        cVar.f2804a = 0;
        cVar.E = false;
        cVar.L = false;
        cVar.y();
        if (!cVar.E) {
            throw new w("Fragment " + cVar + " did not call through to super.onDestroy()");
        }
        this.f2849a.d(false);
        ArrayList arrayListD = sVar.d();
        int size = arrayListD.size();
        while (i10 < size) {
            Object obj = arrayListD.get(i10);
            i10++;
            f fVar = (f) obj;
            if (fVar != null) {
                c cVar2 = fVar.f2851c;
                if (cVar.f2808e.equals(cVar2.f2811h)) {
                    cVar2.f2810g = cVar;
                    cVar2.f2811h = null;
                }
            }
        }
        String str2 = cVar.f2811h;
        if (str2 != null) {
            cVar.f2810g = sVar.b(str2);
        }
        sVar.h(this);
    }

    public final void h() {
        androidx.lifecycle.p0 p0VarB;
        View view;
        boolean zL = FragmentManager.L(3);
        c cVar = this.f2851c;
        if (zL) {
            Objects.toString(cVar);
        }
        ViewGroup viewGroup = cVar.F;
        if (viewGroup != null && (view = cVar.G) != null) {
            viewGroup.removeView(view);
        }
        cVar.f2823v.u(1);
        if (cVar.G != null) {
            t tVar = cVar.P;
            tVar.b();
            if (tVar.f25487d.f2990d.a(k.b.f2958c)) {
                cVar.P.a(k.a.ON_DESTROY);
            }
        }
        cVar.f2804a = 1;
        cVar.E = false;
        cVar.z();
        if (!cVar.E) {
            throw new w("Fragment " + cVar + " did not call through to super.onDestroyView()");
        }
        w0 viewModelStore = cVar.getViewModelStore();
        m1.a.C0275a c0275a = m1.a.C0275a.f28015b;
        String canonicalName = n1.a.b.class.getCanonicalName();
        if (canonicalName == null) {
            throw new IllegalArgumentException("Local and anonymous classes can not be ViewModels");
        }
        String strConcat = "androidx.lifecycle.ViewModelProvider.DefaultKey:".concat(canonicalName);
        androidx.lifecycle.p0 p0Var = (androidx.lifecycle.p0) viewModelStore.f3019a.get(strConcat);
        boolean zIsInstance = n1.a.b.class.isInstance(p0Var);
        n1.a.b.C0283a c0283a = n1.a.b.f28572e;
        if (!zIsInstance) {
            m1.b bVar = new m1.b(c0275a);
            bVar.a(t0.f2998a, strConcat);
            try {
                p0VarB = c0283a.a(n1.a.b.class, bVar);
            } catch (AbstractMethodError unused) {
                p0VarB = c0283a.b(n1.a.b.class);
            }
            p0Var = p0VarB;
            androidx.lifecycle.p0 p0Var2 = (androidx.lifecycle.p0) viewModelStore.f3019a.put(strConcat, p0Var);
            if (p0Var2 != null) {
                p0Var2.b();
            }
        }
        v.h<n1.a.C0282a> hVar = ((n1.a.b) p0Var).f28573d;
        int iF = hVar.f();
        for (int i10 = 0; i10 < iF; i10++) {
            ((n1.a.C0282a) hVar.g(i10)).getClass();
        }
        cVar.f2820r = false;
        this.f2849a.n(false);
        cVar.F = null;
        cVar.G = null;
        cVar.P = null;
        cVar.Q.i(null);
        cVar.f2817o = false;
    }

    public final void i() {
        boolean zL = FragmentManager.L(3);
        c cVar = this.f2851c;
        if (zL) {
            Objects.toString(cVar);
        }
        cVar.f2804a = -1;
        cVar.E = false;
        cVar.A();
        if (!cVar.E) {
            throw new w("Fragment " + cVar + " did not call through to super.onDetach()");
        }
        p pVar = cVar.f2823v;
        if (!pVar.I) {
            pVar.l();
            cVar.f2823v = new p();
        }
        this.f2849a.e(false);
        cVar.f2804a = -1;
        cVar.u = null;
        cVar.f2824w = null;
        cVar.f2822t = null;
        if (!cVar.f2814l || cVar.s()) {
            q qVar = this.f2850b.f25483d;
            if (!((qVar.f25474d.containsKey(cVar.f2808e) && qVar.f25477g) ? qVar.f25478h : true)) {
                return;
            }
        }
        if (FragmentManager.L(3)) {
            Objects.toString(cVar);
        }
        cVar.p();
    }

    public final void j() {
        c cVar = this.f2851c;
        if (cVar.f2816n && cVar.f2817o && !cVar.f2820r) {
            if (FragmentManager.L(3)) {
                Objects.toString(cVar);
            }
            Bundle bundle = cVar.f2805b;
            Bundle bundle2 = bundle != null ? bundle.getBundle("savedInstanceState") : null;
            cVar.J(cVar.B(bundle2), null, bundle2);
            View view = cVar.G;
            if (view != null) {
                view.setSaveFromParentEnabled(false);
                cVar.G.setTag(R.id.fragment_container_view_tag, cVar);
                if (cVar.A) {
                    cVar.G.setVisibility(8);
                }
                Bundle bundle3 = cVar.f2805b;
                if (bundle3 != null) {
                    bundle3.getBundle("savedInstanceState");
                }
                cVar.H(cVar.G);
                cVar.f2823v.u(2);
                this.f2849a.m(false);
                cVar.f2804a = 2;
            }
        }
    }

    public final void k() {
        ViewGroup viewGroup;
        h bVar;
        ViewGroup viewGroup2;
        h bVar2;
        ViewGroup viewGroup3;
        h bVar3;
        s sVar = this.f2850b;
        boolean z10 = this.f2852d;
        c cVar = this.f2851c;
        if (z10) {
            if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "Ignoring re-entrant call to moveToExpectedState() for " + cVar);
                return;
            }
            return;
        }
        try {
            this.f2852d = true;
            boolean z11 = false;
            while (true) {
                int iD = d();
                int i10 = cVar.f2804a;
                h.c.b bVar4 = h.c.b.f2902b;
                h.c.b bVar5 = h.c.b.f2903c;
                if (iD == i10) {
                    if (!z11 && i10 == -1 && cVar.f2814l && !cVar.s()) {
                        if (FragmentManager.L(3)) {
                            Objects.toString(cVar);
                        }
                        q qVar = sVar.f25483d;
                        qVar.getClass();
                        if (FragmentManager.L(3)) {
                            Objects.toString(cVar);
                        }
                        qVar.d(cVar.f2808e, true);
                        sVar.h(this);
                        if (FragmentManager.L(3)) {
                            Objects.toString(cVar);
                        }
                        cVar.p();
                    }
                    if (cVar.K) {
                        if (cVar.G != null && (viewGroup = cVar.F) != null) {
                            v vVarJ = cVar.l().J();
                            Object tag = viewGroup.getTag(R.id.special_effects_controller_view_tag);
                            if (tag instanceof h) {
                                bVar = (h) tag;
                            } else {
                                ((FragmentManager.e) vVarJ).getClass();
                                bVar = new b(viewGroup);
                                viewGroup.setTag(R.id.special_effects_controller_view_tag, bVar);
                            }
                            boolean z12 = cVar.A;
                            h.c.a aVar = h.c.a.f2897a;
                            if (z12) {
                                if (FragmentManager.L(2)) {
                                    Log.v("FragmentManager", "SpecialEffectsController: Enqueuing hide operation for fragment " + cVar);
                                }
                                bVar.d(bVar5, aVar, this);
                            } else {
                                if (FragmentManager.L(2)) {
                                    Log.v("FragmentManager", "SpecialEffectsController: Enqueuing show operation for fragment " + cVar);
                                }
                                bVar.d(bVar4, aVar, this);
                            }
                        }
                        FragmentManager fragmentManager = cVar.f2822t;
                        if (fragmentManager != null && cVar.f2813k && FragmentManager.M(cVar)) {
                            fragmentManager.F = true;
                        }
                        cVar.K = false;
                        cVar.f2823v.o();
                    }
                    this.f2852d = false;
                    return;
                }
                if (iD <= i10) {
                    switch (i10 - 1) {
                        case -1:
                            i();
                            break;
                        case 0:
                            g();
                            break;
                        case 1:
                            h();
                            cVar.f2804a = 1;
                            break;
                        case 2:
                            cVar.f2817o = false;
                            cVar.f2804a = 2;
                            break;
                        case 3:
                            if (FragmentManager.L(3)) {
                                Objects.toString(cVar);
                            }
                            if (cVar.G != null && cVar.f2806c == null) {
                                o();
                            }
                            if (cVar.G != null && (viewGroup2 = cVar.F) != null) {
                                v vVarJ2 = cVar.l().J();
                                Object tag2 = viewGroup2.getTag(R.id.special_effects_controller_view_tag);
                                if (tag2 instanceof h) {
                                    bVar2 = (h) tag2;
                                } else {
                                    ((FragmentManager.e) vVarJ2).getClass();
                                    bVar2 = new b(viewGroup2);
                                    viewGroup2.setTag(R.id.special_effects_controller_view_tag, bVar2);
                                }
                                if (FragmentManager.L(2)) {
                                    Log.v("FragmentManager", "SpecialEffectsController: Enqueuing remove operation for fragment " + cVar);
                                }
                                bVar2.d(h.c.b.f2901a, h.c.a.f2899c, this);
                            }
                            cVar.f2804a = 3;
                            break;
                        case 4:
                            q();
                            break;
                        case 5:
                            cVar.f2804a = 5;
                            break;
                        case 6:
                            l();
                            break;
                    }
                } else {
                    switch (i10 + 1) {
                        case 0:
                            c();
                            break;
                        case 1:
                            e();
                            break;
                        case 2:
                            j();
                            f();
                            break;
                        case 3:
                            a();
                            break;
                        case 4:
                            if (cVar.G != null && (viewGroup3 = cVar.F) != null) {
                                v vVarJ3 = cVar.l().J();
                                Object tag3 = viewGroup3.getTag(R.id.special_effects_controller_view_tag);
                                if (tag3 instanceof h) {
                                    bVar3 = (h) tag3;
                                } else {
                                    ((FragmentManager.e) vVarJ3).getClass();
                                    bVar3 = new b(viewGroup3);
                                    viewGroup3.setTag(R.id.special_effects_controller_view_tag, bVar3);
                                }
                                int visibility = cVar.G.getVisibility();
                                if (visibility != 0) {
                                    if (visibility == 4) {
                                        bVar4 = h.c.b.f2904d;
                                    } else {
                                        if (visibility != 8) {
                                            throw new IllegalArgumentException("Unknown visibility " + visibility);
                                        }
                                        bVar4 = bVar5;
                                    }
                                }
                                if (FragmentManager.L(2)) {
                                    Log.v("FragmentManager", "SpecialEffectsController: Enqueuing add operation for fragment " + cVar);
                                }
                                bVar3.d(bVar4, h.c.a.f2898b, this);
                            }
                            cVar.f2804a = 4;
                            break;
                        case 5:
                            p();
                            break;
                        case 6:
                            cVar.f2804a = 6;
                            break;
                        case 7:
                            n();
                            break;
                    }
                }
                z11 = true;
            }
        } catch (Throwable th2) {
            this.f2852d = false;
            throw th2;
        }
    }

    public final void l() {
        boolean zL = FragmentManager.L(3);
        c cVar = this.f2851c;
        if (zL) {
            Objects.toString(cVar);
        }
        cVar.f2823v.u(5);
        if (cVar.G != null) {
            cVar.P.a(k.a.ON_PAUSE);
        }
        cVar.O.f(k.a.ON_PAUSE);
        cVar.f2804a = 6;
        cVar.E = false;
        cVar.C();
        if (cVar.E) {
            this.f2849a.f(false);
            return;
        }
        throw new w("Fragment " + cVar + " did not call through to super.onPause()");
    }

    public final void m(ClassLoader classLoader) {
        c cVar = this.f2851c;
        Bundle bundle = cVar.f2805b;
        if (bundle == null) {
            return;
        }
        bundle.setClassLoader(classLoader);
        if (cVar.f2805b.getBundle("savedInstanceState") == null) {
            cVar.f2805b.putBundle("savedInstanceState", new Bundle());
        }
        try {
            cVar.f2806c = cVar.f2805b.getSparseParcelableArray("viewState");
            cVar.f2807d = cVar.f2805b.getBundle("viewRegistryState");
            FragmentState fragmentState = (FragmentState) cVar.f2805b.getParcelable("state");
            if (fragmentState != null) {
                cVar.f2811h = fragmentState.f2778m;
                cVar.f2812i = fragmentState.f2779n;
                cVar.I = fragmentState.f2780o;
            }
            if (cVar.I) {
                return;
            }
            cVar.H = true;
        } catch (BadParcelableException e10) {
            throw new IllegalStateException("Failed to restore view hierarchy state for fragment " + cVar, e10);
        }
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0031  */
    /* JADX WARN: Code duplicated, block: B:21:0x0042  */
    /* JADX WARN: Code duplicated, block: B:22:0x0045  */
    public final void n() {
        boolean zRequestFocus;
        String str;
        boolean zL = FragmentManager.L(3);
        c cVar = this.f2851c;
        if (zL) {
            Objects.toString(cVar);
        }
        c.d dVar = cVar.J;
        View view = dVar == null ? null : dVar.f2840k;
        if (view != null) {
            if (view == cVar.G) {
                zRequestFocus = view.requestFocus();
                if (FragmentManager.L(2)) {
                    StringBuilder sb2 = new StringBuilder("requestFocus: Restoring focused view ");
                    sb2.append(view);
                    sb2.append(" ");
                    if (zRequestFocus) {
                        str = "succeeded";
                    } else {
                        str = "failed";
                    }
                    sb2.append(str);
                    sb2.append(" on Fragment ");
                    sb2.append(cVar);
                    sb2.append(" resulting in focused view ");
                    sb2.append(cVar.G.findFocus());
                    Log.v("FragmentManager", sb2.toString());
                }
            } else {
                ViewParent parent = view.getParent();
                while (true) {
                    if (parent != null) {
                        if (parent == cVar.G) {
                            zRequestFocus = view.requestFocus();
                            if (FragmentManager.L(2)) {
                                StringBuilder sb3 = new StringBuilder("requestFocus: Restoring focused view ");
                                sb3.append(view);
                                sb3.append(" ");
                                if (zRequestFocus) {
                                    str = "succeeded";
                                } else {
                                    str = "failed";
                                }
                                sb3.append(str);
                                sb3.append(" on Fragment ");
                                sb3.append(cVar);
                                sb3.append(" resulting in focused view ");
                                sb3.append(cVar.G.findFocus());
                                Log.v("FragmentManager", sb3.toString());
                            }
                        } else {
                            parent = parent.getParent();
                        }
                    }
                }
            }
        }
        cVar.g().f2840k = null;
        cVar.f2823v.R();
        cVar.f2823v.A(true);
        cVar.f2804a = 7;
        cVar.E = false;
        cVar.D();
        if (!cVar.E) {
            throw new w("Fragment " + cVar + " did not call through to super.onResume()");
        }
        androidx.lifecycle.t tVar = cVar.O;
        k.a aVar = k.a.ON_RESUME;
        tVar.f(aVar);
        if (cVar.G != null) {
            cVar.P.a(aVar);
        }
        p pVar = cVar.f2823v;
        pVar.G = false;
        pVar.H = false;
        pVar.N.f25479i = false;
        pVar.u(7);
        this.f2849a.i(false);
        this.f2850b.i(null, cVar.f2808e);
        cVar.f2805b = null;
        cVar.f2806c = null;
        cVar.f2807d = null;
    }

    public final void o() {
        c cVar = this.f2851c;
        if (cVar.G == null) {
            return;
        }
        if (FragmentManager.L(2)) {
            Log.v("FragmentManager", "Saving view state for fragment " + cVar + " with view " + cVar.G);
        }
        SparseArray<Parcelable> sparseArray = new SparseArray<>();
        cVar.G.saveHierarchyState(sparseArray);
        if (sparseArray.size() > 0) {
            cVar.f2806c = sparseArray;
        }
        Bundle bundle = new Bundle();
        cVar.P.f25488e.c(bundle);
        if (bundle.isEmpty()) {
            return;
        }
        cVar.f2807d = bundle;
    }

    public final void p() {
        boolean zL = FragmentManager.L(3);
        c cVar = this.f2851c;
        if (zL) {
            Objects.toString(cVar);
        }
        cVar.f2823v.R();
        cVar.f2823v.A(true);
        cVar.f2804a = 5;
        cVar.E = false;
        cVar.F();
        if (!cVar.E) {
            throw new w("Fragment " + cVar + " did not call through to super.onStart()");
        }
        androidx.lifecycle.t tVar = cVar.O;
        k.a aVar = k.a.ON_START;
        tVar.f(aVar);
        if (cVar.G != null) {
            cVar.P.a(aVar);
        }
        p pVar = cVar.f2823v;
        pVar.G = false;
        pVar.H = false;
        pVar.N.f25479i = false;
        pVar.u(5);
        this.f2849a.k(false);
    }

    public final void q() {
        boolean zL = FragmentManager.L(3);
        c cVar = this.f2851c;
        if (zL) {
            Objects.toString(cVar);
        }
        p pVar = cVar.f2823v;
        pVar.H = true;
        pVar.N.f25479i = true;
        pVar.u(4);
        if (cVar.G != null) {
            cVar.P.a(k.a.ON_STOP);
        }
        cVar.O.f(k.a.ON_STOP);
        cVar.f2804a = 4;
        cVar.E = false;
        cVar.G();
        if (cVar.E) {
            this.f2849a.l(false);
            return;
        }
        throw new w("Fragment " + cVar + " did not call through to super.onStop()");
    }
}
