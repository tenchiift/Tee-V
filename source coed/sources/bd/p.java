package bd;

import com.google.android.gms.tasks.OnSuccessListener;
import kotlin.jvm.internal.b0;
import zc.k2;

/* JADX INFO: loaded from: classes3.dex */
public final class p extends b {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a f4654k;

    public p(int i10, a aVar) {
        super(i10);
        this.f4654k = aVar;
        if (aVar != a.f4601a) {
            if (i10 < 1) {
                throw new IllegalArgumentException(androidx.appcompat.widget.q.d(i10, "Buffered channel capacity must be at least 1, but ", " was specified").toString());
            }
        } else {
            throw new IllegalArgumentException(("This implementation does not support suspension for senders, use " + b0.a(b.class).c() + " instead").toString());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r14v0, types: [E, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r14v1 */
    /* JADX WARN: Type inference failed for: r14v17 */
    /* JADX WARN: Type inference failed for: r14v2 */
    public final Object K(E e10, boolean z10) {
        l lVar;
        if (this.f4654k == a.f4603c) {
            Object objE = super.e(e10);
            return (!(objE instanceof k.b) || (objE instanceof k.a)) ? objE : cc.r.f5602a;
        }
        OnSuccessListener onSuccessListener = f.f4627d;
        l lVar2 = (l) b.f4609f.get(this);
        while (true) {
            long andIncrement = b.f4605b.getAndIncrement(this);
            long j = andIncrement & 1152921504606846975L;
            boolean zW = w(andIncrement, false);
            int i10 = f.f4625b;
            long j10 = i10;
            long j11 = j / j10;
            int i11 = (int) (j % j10);
            if (lVar2.f22577c != j11) {
                l lVarD = b.d(this, j11, lVar2);
                if (lVarD != null) {
                    lVar = lVarD;
                } else if (zW) {
                    return new k.a(t());
                }
            } else {
                lVar = lVar2;
            }
            int i12 = b.i(this, lVar, i11, e10, j, onSuccessListener, zW);
            lVar2 = lVar;
            if (i12 == 0) {
                lVar2.b();
                return cc.r.f5602a;
            }
            if (i12 == 1) {
                return cc.r.f5602a;
            }
            if (i12 == 2) {
                if (zW) {
                    lVar2.i();
                    return new k.a(t());
                }
                k2 k2Var = onSuccessListener instanceof k2 ? (k2) onSuccessListener : null;
                if (k2Var != null) {
                    k2Var.b(lVar2, i11 + i10);
                }
                o((lVar2.f22577c * j10) + ((long) i11));
                return cc.r.f5602a;
            }
            if (i12 == 3) {
                throw new IllegalStateException("unexpected");
            }
            if (i12 == 4) {
                if (j < b.f4606c.get(this)) {
                    lVar2.b();
                }
                return new k.a(t());
            }
            if (i12 == 5) {
                lVar2.b();
            }
            e10 = e10;
        }
    }

    @Override // bd.b, bd.x
    public final Object b(gc.d dVar, Object obj) throws Throwable {
        if (K(obj, true) instanceof k.a) {
            throw t();
        }
        return cc.r.f5602a;
    }

    @Override // bd.b, bd.x
    public final Object e(E e10) {
        return K(e10, false);
    }

    @Override // bd.b
    public final boolean y() {
        return this.f4654k == a.f4602b;
    }
}
