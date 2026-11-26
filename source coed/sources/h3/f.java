package h3;

/* JADX INFO: loaded from: classes.dex */
public final class f extends androidx.lifecycle.k {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final f f23739b = new f();

    public static final class a implements androidx.lifecycle.r {
        @Override // androidx.lifecycle.r
        public final androidx.lifecycle.k getLifecycle() {
            return f.f23739b;
        }
    }

    @Override // androidx.lifecycle.k
    public final void a(androidx.lifecycle.q qVar) {
        if (qVar instanceof androidx.lifecycle.d) {
            androidx.lifecycle.d dVar = (androidx.lifecycle.d) qVar;
            dVar.onStart();
            dVar.i();
        } else {
            throw new IllegalArgumentException((qVar + " must implement androidx.lifecycle.DefaultLifecycleObserver.").toString());
        }
    }

    @Override // androidx.lifecycle.k
    public final androidx.lifecycle.k.b b() {
        return androidx.lifecycle.k.b.f2960e;
    }

    @Override // androidx.lifecycle.k
    public final void c(androidx.lifecycle.q qVar) {
    }

    public final String toString() {
        return "coil.request.GlobalLifecycle";
    }
}
