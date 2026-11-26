package y1;

import android.os.Bundle;
import androidx.lifecycle.k;
import androidx.lifecycle.p;
import androidx.lifecycle.r;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e f36990a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f36991b = new c();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f36992c;

    public d(e eVar) {
        this.f36990a = eVar;
    }

    public final void a() {
        e eVar = this.f36990a;
        k lifecycle = eVar.getLifecycle();
        if (lifecycle.b() != k.b.f2957b) {
            throw new IllegalStateException("Restarter must be created only during owner's initialization stage");
        }
        lifecycle.a(new a(eVar));
        final c cVar = this.f36991b;
        if (cVar.f36985b) {
            throw new IllegalStateException("SavedStateRegistry was already attached.");
        }
        lifecycle.a(new p() { // from class: y1.b
            @Override // androidx.lifecycle.p
            public final void onStateChanged(r rVar, k.a aVar) {
                k.a aVar2 = k.a.ON_START;
                c cVar2 = cVar;
                if (aVar == aVar2) {
                    cVar2.f36989f = true;
                } else if (aVar == k.a.ON_STOP) {
                    cVar2.f36989f = false;
                }
            }
        });
        cVar.f36985b = true;
        this.f36992c = true;
    }

    public final void b(Bundle bundle) {
        if (!this.f36992c) {
            a();
        }
        k lifecycle = this.f36990a.getLifecycle();
        if (lifecycle.b().a(k.b.f2959d)) {
            throw new IllegalStateException(("performRestore cannot be called when owner is " + lifecycle.b()).toString());
        }
        c cVar = this.f36991b;
        if (!cVar.f36985b) {
            throw new IllegalStateException("You must call performAttach() before calling performRestore(Bundle).");
        }
        if (cVar.f36987d) {
            throw new IllegalStateException("SavedStateRegistry was already restored.");
        }
        cVar.f36986c = bundle != null ? bundle.getBundle("androidx.lifecycle.BundlableSavedStateRegistry.key") : null;
        cVar.f36987d = true;
    }

    public final void c(Bundle bundle) {
        c cVar = this.f36991b;
        cVar.getClass();
        Bundle bundle2 = new Bundle();
        Bundle bundle3 = cVar.f36986c;
        if (bundle3 != null) {
            bundle2.putAll(bundle3);
        }
        p.b<String, c.b> bVar = cVar.f36984a;
        bVar.getClass();
        p.b.d dVar = new p.b.d();
        bVar.f30745c.put(dVar, Boolean.FALSE);
        while (dVar.hasNext()) {
            Map.Entry entry = (Map.Entry) dVar.next();
            bundle2.putBundle((String) entry.getKey(), ((c.b) entry.getValue()).a());
        }
        if (bundle2.isEmpty()) {
            return;
        }
        bundle.putBundle("androidx.lifecycle.BundlableSavedStateRegistry.key", bundle2);
    }
}
