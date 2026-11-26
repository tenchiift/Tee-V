package j$.util.stream;

import j$.util.Spliterator;
import java.util.Deque;
import java.util.function.DoubleConsumer;
import java.util.function.IntConsumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i3 extends k3 implements j$.util.e1 {
    @Override // j$.util.e1
    public final void forEachRemaining(Object obj) {
        if (this.f25170a == null) {
            return;
        }
        if (this.f25173d != null) {
            while (tryAdvance(obj)) {
            }
            return;
        }
        Spliterator spliterator = this.f25172c;
        if (spliterator != null) {
            ((j$.util.e1) spliterator).forEachRemaining(obj);
            return;
        }
        Deque dequeB = b();
        while (true) {
            g2 g2Var = (g2) k3.a(dequeB);
            if (g2Var == null) {
                this.f25170a = null;
                return;
            }
            g2Var.g(obj);
        }
    }

    public /* bridge */ /* synthetic */ void forEachRemaining(DoubleConsumer doubleConsumer) {
        forEachRemaining((Object) doubleConsumer);
    }

    public /* bridge */ /* synthetic */ void forEachRemaining(IntConsumer intConsumer) {
        forEachRemaining((Object) intConsumer);
    }

    public /* bridge */ /* synthetic */ void forEachRemaining(LongConsumer longConsumer) {
        forEachRemaining((Object) longConsumer);
    }

    @Override // j$.util.e1
    public final boolean tryAdvance(Object obj) {
        g2 g2Var;
        if (!c()) {
            return false;
        }
        boolean zTryAdvance = ((j$.util.e1) this.f25173d).tryAdvance(obj);
        if (!zTryAdvance) {
            if (this.f25172c == null && (g2Var = (g2) k3.a(this.f25174e)) != null) {
                j$.util.e1 e1VarSpliterator = g2Var.spliterator();
                this.f25173d = e1VarSpliterator;
                return e1VarSpliterator.tryAdvance(obj);
            }
            this.f25170a = null;
        }
        return zTryAdvance;
    }

    public /* bridge */ /* synthetic */ boolean tryAdvance(DoubleConsumer doubleConsumer) {
        return tryAdvance((Object) doubleConsumer);
    }

    public /* bridge */ /* synthetic */ boolean tryAdvance(IntConsumer intConsumer) {
        return tryAdvance((Object) intConsumer);
    }

    public /* bridge */ /* synthetic */ boolean tryAdvance(LongConsumer longConsumer) {
        return tryAdvance((Object) longConsumer);
    }
}
