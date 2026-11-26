package j$.util;

import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class g1 implements Iterator, Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f24956a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f24957b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Spliterator f24958c;

    public g1(Spliterator spliterator) {
        this.f24958c = spliterator;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) {
        this.f24956a = true;
        this.f24957b = obj;
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        if (!this.f24956a) {
            this.f24958c.tryAdvance(this);
        }
        return this.f24956a;
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (!this.f24956a && !hasNext()) {
            throw new NoSuchElementException();
        }
        this.f24956a = false;
        return this.f24957b;
    }
}
