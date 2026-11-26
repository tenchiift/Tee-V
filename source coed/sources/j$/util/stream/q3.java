package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class q3 extends s3 implements l5 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long[] f25257h;

    public q3(Spliterator spliterator, w3 w3Var, long[] jArr) {
        super(spliterator, w3Var, jArr.length);
        this.f25257h = jArr;
    }

    public q3(q3 q3Var, Spliterator spliterator, long j, long j10) {
        super(q3Var, spliterator, j, j10, q3Var.f25257h.length);
        this.f25257h = q3Var.f25257h;
    }

    @Override // j$.util.stream.s3
    public final s3 a(Spliterator spliterator, long j, long j10) {
        return new q3(this, spliterator, j, j10);
    }

    @Override // j$.util.stream.s3, j$.util.stream.m5
    public final void accept(long j) {
        int i10 = this.f25285f;
        if (i10 >= this.f25286g) {
            throw new IndexOutOfBoundsException(Integer.toString(this.f25285f));
        }
        long[] jArr = this.f25257h;
        this.f25285f = i10 + 1;
        jArr[i10] = j;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final /* bridge */ /* synthetic */ void n(Object obj) {
        l((Long) obj);
    }

    public final /* synthetic */ LongConsumer andThen(LongConsumer longConsumer) {
        return j$.com.android.tools.r8.a.e(this, longConsumer);
    }

    @Override // j$.util.stream.l5
    public final /* synthetic */ void l(Long l10) {
        w3.H(this, l10);
    }
}
