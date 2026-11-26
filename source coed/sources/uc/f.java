package uc;

/* JADX INFO: loaded from: classes3.dex */
public final class f extends d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final f f34763d = new f(1, 0, 1);

    public f() {
        super(1, 8, 1);
    }

    public final boolean a(int i10) {
        return this.f34756a <= i10 && i10 <= this.f34757b;
    }

    @Override // uc.d
    public final boolean equals(Object obj) {
        if (!(obj instanceof f)) {
            return false;
        }
        if (isEmpty() && ((f) obj).isEmpty()) {
            return true;
        }
        f fVar = (f) obj;
        return this.f34756a == fVar.f34756a && this.f34757b == fVar.f34757b;
    }

    @Override // uc.d
    public final int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        return (this.f34756a * 31) + this.f34757b;
    }

    @Override // uc.d
    public final boolean isEmpty() {
        return this.f34756a > this.f34757b;
    }

    @Override // uc.d
    public final String toString() {
        return this.f34756a + ".." + this.f34757b;
    }
}
