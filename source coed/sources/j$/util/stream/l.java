package j$.util.stream;

import java.util.Set;
import java.util.function.BiConsumer;
import java.util.function.BinaryOperator;
import java.util.function.Function;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public final class l implements Collector {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Supplier f25184a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final BiConsumer f25185b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final BinaryOperator f25186c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j$.time.format.b f25187d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Set f25188e;

    public l(Supplier supplier, BiConsumer biConsumer, BinaryOperator binaryOperator, Set set) {
        Set set2 = Collectors.f25016a;
        j$.time.format.b bVar = new j$.time.format.b(15);
        this.f25184a = supplier;
        this.f25185b = biConsumer;
        this.f25186c = binaryOperator;
        this.f25187d = bVar;
        this.f25188e = set;
    }

    @Override // j$.util.stream.Collector
    public final BiConsumer accumulator() {
        return this.f25185b;
    }

    @Override // j$.util.stream.Collector
    public final Set characteristics() {
        return this.f25188e;
    }

    @Override // j$.util.stream.Collector
    public final BinaryOperator combiner() {
        return this.f25186c;
    }

    @Override // j$.util.stream.Collector
    public final Function finisher() {
        return this.f25187d;
    }

    @Override // j$.util.stream.Collector
    public final Supplier supplier() {
        return this.f25184a;
    }
}
