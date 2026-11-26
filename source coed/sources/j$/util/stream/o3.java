package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class o3 extends s3 implements j5 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final double[] f25235h;

    public o3(Spliterator spliterator, w3 w3Var, double[] dArr) {
        super(spliterator, w3Var, dArr.length);
        this.f25235h = dArr;
    }

    public o3(o3 o3Var, Spliterator spliterator, long j, long j10) {
        super(o3Var, spliterator, j, j10, o3Var.f25235h.length);
        this.f25235h = o3Var.f25235h;
    }

    @Override // j$.util.stream.s3
    public final s3 a(Spliterator spliterator, long j, long j10) {
        return new o3(this, spliterator, j, j10);
    }

    @Override // j$.util.stream.s3, j$.util.stream.m5, j$.util.stream.j5, java.util.function.DoubleConsumer
    public final void accept(double d10) {
        int i10 = this.f25285f;
        if (i10 >= this.f25286g) {
            throw new IndexOutOfBoundsException(Integer.toString(this.f25285f));
        }
        double[] dArr = this.f25235h;
        this.f25285f = i10 + 1;
        dArr[i10] = d10;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final /* bridge */ /* synthetic */ void n(Object obj) {
        n((Double) obj);
    }

    public final /* synthetic */ DoubleConsumer andThen(DoubleConsumer doubleConsumer) {
        return j$.com.android.tools.r8.a.d(this, doubleConsumer);
    }

    @Override // j$.util.stream.j5
    public final /* synthetic */ void n(Double d10) {
        w3.D(this, d10);
    }
}
