package zc;

import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class c<T> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ AtomicIntegerFieldUpdater f37470b = AtomicIntegerFieldUpdater.newUpdater(c.class, "notCompletedCount$volatile");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j0<T>[] f37471a;
    private volatile /* synthetic */ int notCompletedCount$volatile;

    public final class a extends o1 {

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final /* synthetic */ AtomicReferenceFieldUpdater f37472h = AtomicReferenceFieldUpdater.newUpdater(a.class, Object.class, "_disposer$volatile");
        private volatile /* synthetic */ Object _disposer$volatile;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final i f37473e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public s0 f37474f;

        public a(i iVar) {
            this.f37473e = iVar;
        }

        @Override // zc.f1
        public final void a(Throwable th2) {
            i iVar = this.f37473e;
            if (th2 != null) {
                iVar.getClass();
                ed.z zVarD = iVar.D(null, new s(th2, false));
                if (zVarD != null) {
                    iVar.o(zVarD);
                    b bVar = (b) f37472h.get(this);
                    if (bVar != null) {
                        bVar.b();
                        return;
                    }
                    return;
                }
                return;
            }
            AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = c.f37470b;
            c<T> cVar = c.this;
            if (atomicIntegerFieldUpdater.decrementAndGet(cVar) == 0) {
                j0<T>[] j0VarArr = cVar.f37471a;
                ArrayList arrayList = new ArrayList(j0VarArr.length);
                for (j0<T> j0Var : j0VarArr) {
                    arrayList.add(j0Var.p());
                }
                iVar.resumeWith(arrayList);
            }
        }
    }

    public final class b implements g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final c<T>.a[] f37476a;

        public b(a[] aVarArr) {
            this.f37476a = aVarArr;
        }

        @Override // zc.g
        public final void a(Throwable th2) {
            b();
        }

        public final void b() {
            for (c<T>.a aVar : this.f37476a) {
                s0 s0Var = aVar.f37474f;
                if (s0Var == null) {
                    s0Var = null;
                }
                s0Var.d();
            }
        }

        public final String toString() {
            return "DisposeHandlersOnCancel[" + this.f37476a + ']';
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public c(j0<? extends T>[] j0VarArr) {
        this.f37471a = j0VarArr;
        this.notCompletedCount$volatile = j0VarArr.length;
    }
}
