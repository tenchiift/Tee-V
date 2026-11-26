package ed;

import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import zc.v1;

/* JADX INFO: loaded from: classes3.dex */
public abstract class x extends d implements v1 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ AtomicIntegerFieldUpdater f22576d = AtomicIntegerFieldUpdater.newUpdater(x.class, "cleanedAndPointers$volatile");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f22577c;
    private volatile /* synthetic */ int cleanedAndPointers$volatile;

    /* JADX WARN: Incorrect types in method signature: (JTS;I)V */
    public x(long j, x xVar, int i10) {
        super(xVar);
        this.f22577c = j;
        this.cleanedAndPointers$volatile = i10 << 16;
    }

    @Override // ed.d
    public final boolean d() {
        return f22576d.get(this) == g() && c() != null;
    }

    public final boolean f() {
        return f22576d.addAndGet(this, -65536) == g() && c() != null;
    }

    public abstract int g();

    public abstract void h(int i10, gc.f fVar);

    public final void i() {
        if (f22576d.incrementAndGet(this) == g()) {
            e();
        }
    }

    public final boolean j() {
        AtomicIntegerFieldUpdater atomicIntegerFieldUpdater;
        int i10;
        do {
            atomicIntegerFieldUpdater = f22576d;
            i10 = atomicIntegerFieldUpdater.get(this);
            if (i10 == g() && c() != null) {
                return false;
            }
        } while (!atomicIntegerFieldUpdater.compareAndSet(this, i10, 65536 + i10));
        return true;
    }
}
