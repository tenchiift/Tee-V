package qd;

import androidx.lifecycle.s;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.RejectedExecutionHandler;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes3.dex */
public final class f implements BlockingQueue, RejectedExecutionHandler {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LinkedBlockingQueue f31648b = new LinkedBlockingQueue();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicInteger f31647a = new AtomicInteger(0);

    public f(int i10) {
    }

    @Override // java.util.concurrent.BlockingQueue, java.util.Queue, java.util.Collection
    public final boolean add(Object obj) {
        return this.f31648b.add((Runnable) obj);
    }

    @Override // java.util.Collection
    public final boolean addAll(Collection<? extends Runnable> collection) {
        return this.f31648b.addAll(collection);
    }

    @Override // java.util.Collection
    public final void clear() {
        this.f31648b.clear();
    }

    @Override // java.util.concurrent.BlockingQueue, java.util.Collection
    public final boolean contains(Object obj) {
        if (obj != null ? obj instanceof Runnable : true) {
            return this.f31648b.contains((Runnable) obj);
        }
        return false;
    }

    @Override // java.util.Collection
    public final boolean containsAll(Collection<? extends Object> collection) {
        return this.f31648b.containsAll(collection);
    }

    @Override // java.util.concurrent.BlockingQueue
    public final int drainTo(Collection<? super Runnable> collection) {
        return this.f31648b.drainTo(collection);
    }

    @Override // java.util.concurrent.BlockingQueue
    public final int drainTo(Collection<? super Runnable> collection, int i10) {
        return this.f31648b.drainTo(collection, i10);
    }

    @Override // java.util.Queue
    public final Object element() {
        return (Runnable) this.f31648b.element();
    }

    @Override // java.util.Collection
    public final boolean isEmpty() {
        return this.f31648b.isEmpty();
    }

    @Override // java.util.Collection, java.lang.Iterable
    public final Iterator<Runnable> iterator() {
        return this.f31648b.iterator();
    }

    @Override // java.util.concurrent.BlockingQueue, java.util.Queue
    public final boolean offer(Object obj) {
        Runnable runnable = (Runnable) obj;
        if (this.f31647a.get() == 0) {
            return false;
        }
        return this.f31648b.offer(runnable);
    }

    @Override // java.util.concurrent.BlockingQueue
    public final boolean offer(Object obj, long j, TimeUnit timeUnit) {
        return this.f31648b.offer((Runnable) obj, j, timeUnit);
    }

    @Override // java.util.Queue
    public final Object peek() {
        return (Runnable) this.f31648b.peek();
    }

    @Override // java.util.Queue
    public final Object poll() {
        return (Runnable) this.f31648b.poll();
    }

    @Override // java.util.concurrent.BlockingQueue
    public final Object poll(long j, TimeUnit timeUnit) {
        AtomicInteger atomicInteger = this.f31647a;
        atomicInteger.incrementAndGet();
        try {
            return (Runnable) this.f31648b.poll(j, timeUnit);
        } finally {
            atomicInteger.decrementAndGet();
        }
    }

    @Override // java.util.concurrent.BlockingQueue
    public final void put(Object obj) throws InterruptedException {
        this.f31648b.put((Runnable) obj);
    }

    @Override // java.util.concurrent.RejectedExecutionHandler
    public final void rejectedExecution(Runnable runnable, ThreadPoolExecutor threadPoolExecutor) {
        if (threadPoolExecutor.isShutdown()) {
            s.o(6, "already shutdown: task " + runnable + " is rejected from " + threadPoolExecutor, Arrays.copyOf(new Object[0], 0));
            return;
        }
        if (this.f31648b.offer(runnable)) {
            return;
        }
        s.o(6, "Unexpected problem: task " + runnable + " is rejected from " + threadPoolExecutor, Arrays.copyOf(new Object[0], 0));
    }

    @Override // java.util.concurrent.BlockingQueue
    public final int remainingCapacity() {
        return this.f31648b.remainingCapacity();
    }

    @Override // java.util.Queue
    public final Object remove() {
        return (Runnable) this.f31648b.remove();
    }

    @Override // java.util.concurrent.BlockingQueue, java.util.Collection
    public final boolean remove(Object obj) {
        if (obj != null ? obj instanceof Runnable : true) {
            return this.f31648b.remove((Runnable) obj);
        }
        return false;
    }

    @Override // java.util.Collection
    public final boolean removeAll(Collection<? extends Object> collection) {
        return this.f31648b.removeAll(collection);
    }

    @Override // java.util.Collection
    public final boolean retainAll(Collection<? extends Object> collection) {
        return this.f31648b.retainAll(collection);
    }

    @Override // java.util.Collection
    public final int size() {
        return this.f31648b.size();
    }

    @Override // java.util.concurrent.BlockingQueue
    public final Object take() {
        AtomicInteger atomicInteger = this.f31647a;
        atomicInteger.incrementAndGet();
        try {
            return (Runnable) this.f31648b.take();
        } finally {
            atomicInteger.decrementAndGet();
        }
    }

    @Override // java.util.Collection
    public final Object[] toArray() {
        return kotlin.jvm.internal.f.a(this);
    }

    @Override // java.util.Collection
    public final <T> T[] toArray(T[] tArr) {
        return (T[]) kotlin.jvm.internal.f.b(this, tArr);
    }
}
