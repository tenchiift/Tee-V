package androidx.lifecycle;

import android.os.Bundle;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f2944a = new b();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c f2945b = new c();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final a f2946c = new a();

    public static final class a implements m1.a.b<Bundle> {
    }

    public static final class b implements m1.a.b<y1.e> {
    }

    public static final class c implements m1.a.b<x0> {
    }

    public static final class d implements s0 {
        @Override // androidx.lifecycle.s0
        public final p0 a(Class cls, m1.b bVar) {
            return new k0();
        }

        @Override // androidx.lifecycle.s0
        public final p0 b(Class cls) {
            throw new UnsupportedOperationException("Factory.create(String) is unsupported.  This Factory requires `CreationExtras` to be passed into `create` method.");
        }
    }

    public static final f0 a(m1.b bVar) {
        LinkedHashMap linkedHashMap = bVar.f28014a;
        y1.e eVar = (y1.e) linkedHashMap.get(f2944a);
        if (eVar == null) {
            throw new IllegalArgumentException("CreationExtras must have a value by `SAVED_STATE_REGISTRY_OWNER_KEY`");
        }
        x0 x0Var = (x0) linkedHashMap.get(f2945b);
        if (x0Var == null) {
            throw new IllegalArgumentException("CreationExtras must have a value by `VIEW_MODEL_STORE_OWNER_KEY`");
        }
        Bundle bundle = (Bundle) linkedHashMap.get(f2946c);
        String str = (String) linkedHashMap.get(t0.f2998a);
        if (str == null) {
            throw new IllegalArgumentException("CreationExtras must have a value by `VIEW_MODEL_KEY`");
        }
        y1.c.b bVarB = eVar.getSavedStateRegistry().b();
        j0 j0Var = bVarB instanceof j0 ? (j0) bVarB : null;
        if (j0Var == null) {
            throw new IllegalStateException("enableSavedStateHandles() wasn't called prior to createSavedStateHandle() call");
        }
        k0 k0VarC = c(x0Var);
        f0 f0Var = (f0) k0VarC.f2962d.get(str);
        if (f0Var != null) {
            return f0Var;
        }
        Class<? extends Object>[] clsArr = f0.f2934f;
        j0Var.b();
        Bundle bundle2 = j0Var.f2951c;
        Bundle bundle3 = bundle2 != null ? bundle2.getBundle(str) : null;
        Bundle bundle4 = j0Var.f2951c;
        if (bundle4 != null) {
            bundle4.remove(str);
        }
        Bundle bundle5 = j0Var.f2951c;
        if (bundle5 != null && bundle5.isEmpty()) {
            j0Var.f2951c = null;
        }
        f0 f0VarA = f0.a.a(bundle3, bundle);
        k0VarC.f2962d.put(str, f0VarA);
        return f0VarA;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final <T extends y1.e & x0> void b(T t10) {
        k.b bVarB = t10.getLifecycle().b();
        if (bVarB != k.b.f2957b && bVarB != k.b.f2958c) {
            throw new IllegalArgumentException("Failed requirement.");
        }
        if (t10.getSavedStateRegistry().b() == null) {
            j0 j0Var = new j0(t10.getSavedStateRegistry(), t10);
            t10.getSavedStateRegistry().c("androidx.lifecycle.internal.SavedStateHandlesProvider", j0Var);
            t10.getLifecycle().a(new g0(j0Var));
        }
    }

    public static final k0 c(x0 x0Var) {
        p0 p0VarB;
        d dVar = new d();
        w0 viewModelStore = x0Var.getViewModelStore();
        m1.a defaultViewModelCreationExtras = x0Var instanceof h ? ((h) x0Var).getDefaultViewModelCreationExtras() : m1.a.C0275a.f28015b;
        p0 p0Var = (p0) viewModelStore.f3019a.get("androidx.lifecycle.internal.SavedStateHandlesVM");
        if (!k0.class.isInstance(p0Var)) {
            m1.b bVar = new m1.b(defaultViewModelCreationExtras);
            bVar.a(t0.f2998a, "androidx.lifecycle.internal.SavedStateHandlesVM");
            try {
                p0VarB = dVar.a(k0.class, bVar);
            } catch (AbstractMethodError unused) {
                p0VarB = dVar.b(k0.class);
            }
            p0Var = p0VarB;
            p0 p0Var2 = (p0) viewModelStore.f3019a.put("androidx.lifecycle.internal.SavedStateHandlesVM", p0Var);
            if (p0Var2 != null) {
                p0Var2.b();
            }
        }
        return (k0) p0Var;
    }
}
