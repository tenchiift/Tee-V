package j$.util.stream;

import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class e7 extends f7 implements LongConsumer {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long[] f25095c;

    public e7(int i10) {
        this.f25095c = new long[i10];
    }

    @Override // j$.util.stream.f7
    public final void a(Object obj, long j) {
        LongConsumer longConsumer = (LongConsumer) obj;
        for (int i10 = 0; i10 < j; i10++) {
            longConsumer.accept(this.f25095c[i10]);
        }
    }

    @Override // java.util.function.LongConsumer
    public final void accept(long j) {
        int i10 = this.f25110b;
        this.f25110b = i10 + 1;
        this.f25095c[i10] = j;
    }

    public final /* synthetic */ LongConsumer andThen(LongConsumer longConsumer) {
        return j$.com.android.tools.r8.a.e(this, longConsumer);
    }
}
