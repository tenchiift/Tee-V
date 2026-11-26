package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 extends r0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Consumer f25256b;

    public q0(Consumer consumer, boolean z10) {
        super(z10);
        this.f25256b = consumer;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) {
        this.f25256b.n(obj);
    }

    @Override // j$.util.stream.g8
    public final Object f(a aVar, Spliterator spliterator) {
        aVar.F0(spliterator, this);
        return null;
    }

    @Override // java.util.function.Supplier
    public final /* bridge */ /* synthetic */ Object get() {
        return null;
    }

    @Override // j$.util.stream.g8
    public final /* bridge */ /* synthetic */ Object i(w3 w3Var, Spliterator spliterator) {
        a(w3Var, spliterator);
        return null;
    }
}
