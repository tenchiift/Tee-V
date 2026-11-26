package j$.util.stream;

import j$.util.Spliterator;
import java.util.Deque;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class j3 extends k3 {
    @Override // j$.util.Spliterator
    public final void forEachRemaining(Consumer consumer) {
        if (this.f25170a == null) {
            return;
        }
        if (this.f25173d != null) {
            while (tryAdvance(consumer)) {
            }
            return;
        }
        Spliterator spliterator = this.f25172c;
        if (spliterator != null) {
            spliterator.forEachRemaining(consumer);
            return;
        }
        Deque dequeB = b();
        while (true) {
            h2 h2VarA = k3.a(dequeB);
            if (h2VarA == null) {
                this.f25170a = null;
                return;
            }
            h2VarA.forEach(consumer);
        }
    }

    @Override // j$.util.Spliterator
    public final boolean tryAdvance(Consumer consumer) {
        h2 h2VarA;
        if (!c()) {
            return false;
        }
        boolean zTryAdvance = this.f25173d.tryAdvance(consumer);
        if (!zTryAdvance) {
            if (this.f25172c == null && (h2VarA = k3.a(this.f25174e)) != null) {
                Spliterator spliterator = h2VarA.spliterator();
                this.f25173d = spliterator;
                return spliterator.tryAdvance(consumer);
            }
            this.f25170a = null;
        }
        return zTryAdvance;
    }
}
