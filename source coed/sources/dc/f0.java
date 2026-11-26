package dc;

import java.util.Arrays;
import java.util.Iterator;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes3.dex */
public final class f0 extends d implements RandomAccess {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object[] f21729a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f21730b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21731c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21732d;

    /* JADX INFO: Add missing generic type declarations: [T] */
    public static final class a<T> extends c<T> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f21733c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f21734d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ f0<T> f21735e;

        public a(f0<T> f0Var) {
            this.f21735e = f0Var;
            this.f21733c = f0Var.size();
            this.f21734d = f0Var.f21731c;
        }

        @Override // dc.c
        public final void a() {
            int i10 = this.f21733c;
            if (i10 == 0) {
                this.f21718a = 2;
                return;
            }
            f0<T> f0Var = this.f21735e;
            Object[] objArr = f0Var.f21729a;
            int i11 = this.f21734d;
            this.f21719b = (T) objArr[i11];
            this.f21718a = 1;
            this.f21734d = (i11 + 1) % f0Var.f21730b;
            this.f21733c = i10 - 1;
        }
    }

    public f0(int i10, Object[] objArr) {
        this.f21729a = objArr;
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "ring buffer filled size should not be negative but it is ").toString());
        }
        if (i10 <= objArr.length) {
            this.f21730b = objArr.length;
            this.f21732d = i10;
        } else {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "ring buffer filled size: ", " cannot be larger than the buffer size: ");
            sbB.append(objArr.length);
            throw new IllegalArgumentException(sbB.toString().toString());
        }
    }

    public final void b(int i10) {
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "n shouldn't be negative but it is ").toString());
        }
        if (i10 > size()) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "n shouldn't be greater than the buffer size: n = ", ", size = ");
            sbB.append(size());
            throw new IllegalArgumentException(sbB.toString().toString());
        }
        if (i10 > 0) {
            int i11 = this.f21731c;
            int i12 = this.f21730b;
            int i13 = (i11 + i10) % i12;
            Object[] objArr = this.f21729a;
            if (i11 > i13) {
                Arrays.fill(objArr, i11, i12, (Object) null);
                Arrays.fill(objArr, 0, i13, (Object) null);
            } else {
                Arrays.fill(objArr, i11, i13, (Object) null);
            }
            this.f21731c = i13;
            this.f21732d = size() - i10;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // dc.d, java.util.List
    public final T get(int i10) {
        d.a aVar = d.Companion;
        int size = size();
        aVar.getClass();
        d.a.a(i10, size);
        return this.f21729a[(this.f21731c + i10) % this.f21730b];
    }

    @Override // dc.d, dc.b
    public final int getSize() {
        return this.f21732d;
    }

    @Override // dc.d, dc.b, java.util.Collection, java.lang.Iterable
    public final Iterator<T> iterator() {
        return new a(this);
    }

    @Override // dc.b, java.util.Collection
    public final Object[] toArray() {
        return toArray(new Object[size()]);
    }

    @Override // dc.b, java.util.Collection
    public final <T> T[] toArray(T[] tArr) {
        Object[] objArr;
        if (tArr.length < size()) {
            tArr = (T[]) Arrays.copyOf(tArr, size());
        }
        int size = size();
        int i10 = this.f21731c;
        int i11 = 0;
        int i12 = 0;
        while (true) {
            objArr = this.f21729a;
            if (i12 >= size || i10 >= this.f21730b) {
                break;
            }
            tArr[i12] = objArr[i10];
            i12++;
            i10++;
        }
        while (i12 < size) {
            tArr[i12] = objArr[i11];
            i12++;
            i11++;
        }
        if (size < tArr.length) {
            tArr[size] = null;
        }
        return tArr;
    }
}
