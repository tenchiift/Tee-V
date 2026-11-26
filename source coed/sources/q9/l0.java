package q9;

/* JADX INFO: loaded from: classes.dex */
public final class l0 extends r {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final l0 f31543e = new l0(0, new Object[0]);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient Object[] f31544c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final transient int f31545d;

    public l0(int i10, Object[] objArr) {
        this.f31544c = objArr;
        this.f31545d = i10;
    }

    @Override // q9.p
    public final int A() {
        return this.f31545d;
    }

    @Override // q9.p
    public final int C() {
        return 0;
    }

    @Override // q9.p
    public final boolean E() {
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.List
    public final E get(int i10) {
        p9.g.b(i10, this.f31545d);
        return this.f31544c[i10];
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f31545d;
    }

    @Override // q9.r, q9.p
    public final int v(int i10, Object[] objArr) {
        Object[] objArr2 = this.f31544c;
        int i11 = this.f31545d;
        System.arraycopy(objArr2, 0, objArr, i10, i11);
        return i10 + i11;
    }

    @Override // q9.p
    public final Object[] x() {
        return this.f31544c;
    }
}
