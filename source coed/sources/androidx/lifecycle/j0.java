package androidx.lifecycle;

import android.os.Bundle;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class j0 implements y1.c.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y1.c f2949a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f2950b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Bundle f2951c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final cc.n f2952d;

    public static final class a extends kotlin.jvm.internal.m implements pc.a<k0> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ x0 f2953a;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(x0 x0Var) {
            super(0);
            this.f2953a = x0Var;
        }

        @Override // pc.a
        public final Object invoke() {
            return i0.c(this.f2953a);
        }
    }

    public j0(y1.c cVar, x0 x0Var) {
        this.f2949a = cVar;
        this.f2952d = new cc.n(new a(x0Var));
    }

    @Override // y1.c.b
    public final Bundle a() {
        Bundle bundle = new Bundle();
        Bundle bundle2 = this.f2951c;
        if (bundle2 != null) {
            bundle.putAll(bundle2);
        }
        for (Map.Entry entry : ((k0) this.f2952d.getValue()).f2962d.entrySet()) {
            String str = (String) entry.getKey();
            Bundle bundleA = ((f0) entry.getValue()).f2939e.a();
            if (!kotlin.jvm.internal.l.a(bundleA, Bundle.EMPTY)) {
                bundle.putBundle(str, bundleA);
            }
        }
        this.f2950b = false;
        return bundle;
    }

    public final void b() {
        if (this.f2950b) {
            return;
        }
        Bundle bundleA = this.f2949a.a("androidx.lifecycle.internal.SavedStateHandlesProvider");
        Bundle bundle = new Bundle();
        Bundle bundle2 = this.f2951c;
        if (bundle2 != null) {
            bundle.putAll(bundle2);
        }
        if (bundleA != null) {
            bundle.putAll(bundleA);
        }
        this.f2951c = bundle;
        this.f2950b = true;
    }
}
