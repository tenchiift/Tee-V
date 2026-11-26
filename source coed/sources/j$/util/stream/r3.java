package j$.util.stream;

import j$.util.Spliterator;

/* JADX INFO: loaded from: classes2.dex */
public final class r3 extends s3 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object[] f25267h;

    public r3(Spliterator spliterator, w3 w3Var, Object[] objArr) {
        super(spliterator, w3Var, objArr.length);
        this.f25267h = objArr;
    }

    public r3(r3 r3Var, Spliterator spliterator, long j, long j10) {
        super(r3Var, spliterator, j, j10, r3Var.f25267h.length);
        this.f25267h = r3Var.f25267h;
    }

    @Override // j$.util.stream.s3
    public final s3 a(Spliterator spliterator, long j, long j10) {
        return new r3(this, spliterator, j, j10);
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) {
        int i10 = this.f25285f;
        if (i10 >= this.f25286g) {
            throw new IndexOutOfBoundsException(Integer.toString(this.f25285f));
        }
        Object[] objArr = this.f25267h;
        this.f25285f = i10 + 1;
        objArr[i10] = obj;
    }
}
