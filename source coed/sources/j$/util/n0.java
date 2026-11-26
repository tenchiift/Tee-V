package j$.util;

import j$.util.stream.m5;
import java.util.function.Consumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class n0 implements LongConsumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24992a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Consumer f24993b;

    public /* synthetic */ n0(Consumer consumer, int i10) {
        this.f24992a = i10;
        this.f24993b = consumer;
    }

    @Override // java.util.function.LongConsumer
    public final void accept(long j) {
        switch (this.f24992a) {
            case 0:
                this.f24993b.accept(Long.valueOf(j));
                break;
            default:
                ((m5) this.f24993b).accept(j);
                break;
        }
    }

    public final /* synthetic */ LongConsumer andThen(LongConsumer longConsumer) {
        switch (this.f24992a) {
            case 0:
                break;
        }
        return j$.com.android.tools.r8.a.e(this, longConsumer);
    }
}
