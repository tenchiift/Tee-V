package androidx.lifecycle;

import android.annotation.SuppressLint;
import android.app.Application;
import android.os.Bundle;
import java.lang.reflect.Constructor;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class l0 extends v0 implements s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Application f2963a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final r0 f2964b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Bundle f2965c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final k f2966d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final y1.c f2967e;

    @SuppressLint({"LambdaLast"})
    public l0(Application application, y1.e eVar, Bundle bundle) {
        r0 r0Var;
        this.f2967e = eVar.getSavedStateRegistry();
        this.f2966d = eVar.getLifecycle();
        this.f2965c = bundle;
        this.f2963a = application;
        if (application != null) {
            if (r0.f2986c == null) {
                r0.f2986c = new r0(application);
            }
            r0Var = r0.f2986c;
        } else {
            r0Var = new r0(null);
        }
        this.f2964b = r0Var;
    }

    @Override // androidx.lifecycle.s0
    public final p0 a(Class cls, m1.b bVar) {
        LinkedHashMap linkedHashMap = bVar.f28014a;
        String str = (String) linkedHashMap.get(t0.f2998a);
        if (str == null) {
            throw new IllegalStateException("VIEW_MODEL_KEY must always be provided by ViewModelProvider");
        }
        if (linkedHashMap.get(i0.f2944a) == null || linkedHashMap.get(i0.f2945b) == null) {
            if (this.f2966d != null) {
                return d(cls, str);
            }
            throw new IllegalStateException("SAVED_STATE_REGISTRY_OWNER_KEY andVIEW_MODEL_STORE_OWNER_KEY must be provided in the creation extras tosuccessfully create a ViewModel.");
        }
        Application application = (Application) linkedHashMap.get(q0.f2985a);
        boolean zIsAssignableFrom = a.class.isAssignableFrom(cls);
        Constructor constructorA = (!zIsAssignableFrom || application == null) ? m0.a(cls, m0.f2971b) : m0.a(cls, m0.f2970a);
        if (constructorA == null) {
            return this.f2964b.a(cls, bVar);
        }
        return (!zIsAssignableFrom || application == null) ? m0.b(cls, constructorA, i0.a(bVar)) : m0.b(cls, constructorA, application, i0.a(bVar));
    }

    @Override // androidx.lifecycle.s0
    public final <T extends p0> T b(Class<T> cls) {
        String canonicalName = cls.getCanonicalName();
        if (canonicalName != null) {
            return (T) d(cls, canonicalName);
        }
        throw new IllegalArgumentException("Local and anonymous classes can not be ViewModels");
    }

    @Override // androidx.lifecycle.v0
    public final void c(p0 p0Var) {
        k kVar = this.f2966d;
        if (kVar != null) {
            i.a(p0Var, this.f2967e, kVar);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final p0 d(Class cls, String str) {
        Object obj;
        Application application;
        k kVar = this.f2966d;
        if (kVar == null) {
            throw new UnsupportedOperationException("SavedStateViewModelFactory constructed with empty constructor supports only calls to create(modelClass: Class<T>, extras: CreationExtras).");
        }
        boolean zIsAssignableFrom = a.class.isAssignableFrom(cls);
        Constructor constructorA = (!zIsAssignableFrom || this.f2963a == null) ? m0.a(cls, m0.f2971b) : m0.a(cls, m0.f2970a);
        if (constructorA == null) {
            if (this.f2963a != null) {
                return this.f2964b.b(cls);
            }
            if (u0.f2999a == null) {
                u0.f2999a = new u0();
            }
            return u0.f2999a.b(cls);
        }
        y1.c cVar = this.f2967e;
        Bundle bundle = this.f2965c;
        Bundle bundleA = cVar.a(str);
        Class<? extends Object>[] clsArr = f0.f2934f;
        f0 f0VarA = f0.a.a(bundleA, bundle);
        h0 h0Var = new h0(str, f0VarA);
        if (h0Var.f2943c) {
            throw new IllegalStateException("Already attached to lifecycleOwner");
        }
        h0Var.f2943c = true;
        kVar.a(h0Var);
        cVar.c(str, f0VarA.f2939e);
        k.b bVarB = kVar.b();
        if (bVarB == k.b.f2957b || bVarB.a(k.b.f2959d)) {
            cVar.d();
        } else {
            kVar.a(new j(kVar, cVar));
        }
        p0 p0VarB = (!zIsAssignableFrom || (application = this.f2963a) == null) ? m0.b(cls, constructorA, f0VarA) : m0.b(cls, constructorA, application, f0VarA);
        synchronized (p0VarB.f2982a) {
            try {
                obj = p0VarB.f2982a.get("androidx.lifecycle.savedstate.vm.tag");
                if (obj == null) {
                    p0VarB.f2982a.put("androidx.lifecycle.savedstate.vm.tag", h0Var);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (obj != null) {
            h0Var = obj;
        }
        if (p0VarB.f2984c) {
            p0.a(h0Var);
        }
        return p0VarB;
    }
}
