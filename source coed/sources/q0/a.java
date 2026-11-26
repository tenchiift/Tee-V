package q0;

import com.google.android.gms.common.api.internal.x;
import ha.d0;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l0.f.a f31083a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l f31084b;

    public a(l0.f.a aVar, l lVar) {
        this.f31083a = aVar;
        this.f31084b = lVar;
    }

    public final void a(h.a aVar) {
        int i10 = aVar.f31114b;
        l lVar = this.f31084b;
        l0.f.a aVar2 = this.f31083a;
        if (i10 != 0) {
            lVar.execute(new x(i10, 1, aVar2));
        } else {
            lVar.execute(new d0(1, aVar2, aVar.f31113a));
        }
    }
}
