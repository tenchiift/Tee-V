package j$.util.stream;

import java.util.function.BiConsumer;
import java.util.function.BinaryOperator;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public final class i4 extends w3 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ BinaryOperator f25138h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ BiConsumer f25139i;
    public final /* synthetic */ Supplier j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Collector f25140k;

    public i4(a7 a7Var, BinaryOperator binaryOperator, BiConsumer biConsumer, Supplier supplier, Collector collector) {
        this.f25138h = binaryOperator;
        this.f25139i = biConsumer;
        this.j = supplier;
        this.f25140k = collector;
    }

    @Override // j$.util.stream.w3
    public final r4 E0() {
        return new j4(this.j, this.f25139i, this.f25138h);
    }

    @Override // j$.util.stream.w3, j$.util.stream.g8
    public final int v() {
        if (this.f25140k.characteristics().contains(h.UNORDERED)) {
            return z6.f25405r;
        }
        return 0;
    }
}
