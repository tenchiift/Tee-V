package j$.util.stream;

import j$.util.Spliterator;
import j$.util.function.IntConsumer$CC;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class p3 extends s3 implements k5 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int[] f25247h;

    public p3(Spliterator spliterator, w3 w3Var, int[] iArr) {
        super(spliterator, w3Var, iArr.length);
        this.f25247h = iArr;
    }

    public p3(p3 p3Var, Spliterator spliterator, long j, long j10) {
        super(p3Var, spliterator, j, j10, p3Var.f25247h.length);
        this.f25247h = p3Var.f25247h;
    }

    @Override // j$.util.stream.s3
    public final s3 a(Spliterator spliterator, long j, long j10) {
        return new p3(this, spliterator, j, j10);
    }

    @Override // j$.util.stream.s3, j$.util.stream.m5
    public final void accept(int i10) {
        int i11 = this.f25285f;
        if (i11 >= this.f25286g) {
            throw new IndexOutOfBoundsException(Integer.toString(this.f25285f));
        }
        int[] iArr = this.f25247h;
        this.f25285f = i11 + 1;
        iArr[i11] = i10;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final /* bridge */ /* synthetic */ void n(Object obj) {
        d((Integer) obj);
    }

    public final /* synthetic */ IntConsumer andThen(IntConsumer intConsumer) {
        return IntConsumer$CC.$default$andThen(this, intConsumer);
    }

    @Override // j$.util.stream.k5
    public final /* synthetic */ void d(Integer num) {
        w3.F(this, num);
    }
}
