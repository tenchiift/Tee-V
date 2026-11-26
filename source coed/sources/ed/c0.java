package ed;

import java.util.Arrays;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import zc.x0;

/* JADX INFO: loaded from: classes3.dex */
public class c0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ AtomicIntegerFieldUpdater f22532b = AtomicIntegerFieldUpdater.newUpdater(c0.class, "_size$volatile");
    private volatile /* synthetic */ int _size$volatile;

    /* JADX INFO: Incorrect field signature: [TT; */
    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public d0[] f22533a;

    public final void a(x0.c cVar) {
        cVar.a((x0.d) this);
        d0[] d0VarArr = this.f22533a;
        AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = f22532b;
        if (d0VarArr == null) {
            d0VarArr = new d0[4];
            this.f22533a = d0VarArr;
        } else if (atomicIntegerFieldUpdater.get(this) >= d0VarArr.length) {
            d0VarArr = (d0[]) Arrays.copyOf(d0VarArr, atomicIntegerFieldUpdater.get(this) * 2);
            this.f22533a = d0VarArr;
        }
        int i10 = atomicIntegerFieldUpdater.get(this);
        atomicIntegerFieldUpdater.set(this, i10 + 1);
        d0VarArr[i10] = cVar;
        cVar.f37578b = i10;
        while (i10 > 0) {
            d0[] d0VarArr2 = this.f22533a;
            int i11 = (i10 - 1) / 2;
            if (((Comparable) d0VarArr2[i11]).compareTo(d0VarArr2[i10]) <= 0) {
                return;
            }
            e(i10, i11);
            i10 = i11;
        }
    }

    /* JADX WARN: Incorrect return type in method signature: ()TT; */
    public final d0 b() {
        d0 d0Var;
        synchronized (this) {
            d0[] d0VarArr = this.f22533a;
            d0Var = d0VarArr != null ? d0VarArr[0] : null;
        }
        return d0Var;
    }

    public final void c(x0.c cVar) {
        synchronized (this) {
            if (cVar.c() != null) {
                d(cVar.f37578b);
            }
        }
    }

    /* JADX WARN: Incorrect return type in method signature: (I)TT; */
    public final d0 d(int i10) {
        d0[] d0VarArr = this.f22533a;
        AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = f22532b;
        atomicIntegerFieldUpdater.set(this, atomicIntegerFieldUpdater.get(this) - 1);
        if (i10 < atomicIntegerFieldUpdater.get(this)) {
            e(i10, atomicIntegerFieldUpdater.get(this));
            int i11 = (i10 - 1) / 2;
            if (i10 <= 0 || ((Comparable) d0VarArr[i10]).compareTo(d0VarArr[i11]) >= 0) {
                while (true) {
                    int i12 = i10 * 2;
                    int i13 = i12 + 1;
                    if (i13 >= atomicIntegerFieldUpdater.get(this)) {
                        break;
                    }
                    d0[] d0VarArr2 = this.f22533a;
                    int i14 = i12 + 2;
                    if (i14 >= atomicIntegerFieldUpdater.get(this) || ((Comparable) d0VarArr2[i14]).compareTo(d0VarArr2[i13]) >= 0) {
                        i14 = i13;
                    }
                    if (((Comparable) d0VarArr2[i10]).compareTo(d0VarArr2[i14]) <= 0) {
                        break;
                    }
                    e(i10, i14);
                    i10 = i14;
                }
            } else {
                e(i10, i11);
                while (i11 > 0) {
                    d0[] d0VarArr3 = this.f22533a;
                    int i15 = (i11 - 1) / 2;
                    if (((Comparable) d0VarArr3[i15]).compareTo(d0VarArr3[i11]) <= 0) {
                        break;
                    }
                    e(i11, i15);
                    i11 = i15;
                }
            }
        }
        d0 d0Var = d0VarArr[atomicIntegerFieldUpdater.get(this)];
        d0Var.a(null);
        d0Var.setIndex(-1);
        d0VarArr[atomicIntegerFieldUpdater.get(this)] = null;
        return d0Var;
    }

    public final void e(int i10, int i11) {
        d0[] d0VarArr = this.f22533a;
        d0 d0Var = d0VarArr[i11];
        d0 d0Var2 = d0VarArr[i10];
        d0VarArr[i10] = d0Var;
        d0VarArr[i11] = d0Var2;
        d0Var.setIndex(i10);
        d0Var2.setIndex(i11);
    }
}
