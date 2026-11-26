package t3;

import android.content.Context;
import o7.t;

/* JADX INFO: loaded from: classes.dex */
public final class j implements u3.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final u3.c f34114a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final t f34115b;

    public j(u3.c cVar, t tVar) {
        this.f34114a = cVar;
        this.f34115b = tVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // bc.a
    public final Object get() {
        return new i((Context) this.f34114a.f34620a, (h) this.f34115b.get());
    }
}
