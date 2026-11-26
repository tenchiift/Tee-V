package androidx.lifecycle;

import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    public static final class a implements y1.c.a {
        @Override // y1.c.a
        public final void a(y1.e eVar) {
            if (!(eVar instanceof x0)) {
                throw new IllegalStateException("Internal error: OnRecreation should be registered only on components that implement ViewModelStoreOwner");
            }
            w0 viewModelStore = ((x0) eVar).getViewModelStore();
            y1.c savedStateRegistry = eVar.getSavedStateRegistry();
            viewModelStore.getClass();
            LinkedHashMap linkedHashMap = viewModelStore.f3019a;
            Iterator it = new HashSet(linkedHashMap.keySet()).iterator();
            while (it.hasNext()) {
                i.a((p0) linkedHashMap.get((String) it.next()), savedStateRegistry, eVar.getLifecycle());
            }
            if (new HashSet(linkedHashMap.keySet()).isEmpty()) {
                return;
            }
            savedStateRegistry.d();
        }
    }

    public static final void a(p0 p0Var, y1.c cVar, k kVar) {
        Object obj;
        boolean z10;
        HashMap map = p0Var.f2982a;
        if (map == null) {
            obj = null;
        } else {
            synchronized (map) {
                obj = p0Var.f2982a.get("androidx.lifecycle.savedstate.vm.tag");
            }
        }
        h0 h0Var = (h0) obj;
        if (h0Var == null || (z10 = h0Var.f2943c)) {
            return;
        }
        if (z10) {
            throw new IllegalStateException("Already attached to lifecycleOwner");
        }
        h0Var.f2943c = true;
        kVar.a(h0Var);
        cVar.c(h0Var.f2941a, h0Var.f2942b.f2939e);
        k.b bVarB = kVar.b();
        if (bVarB == k.b.f2957b || bVarB.a(k.b.f2959d)) {
            cVar.d();
        } else {
            kVar.a(new j(kVar, cVar));
        }
    }
}
